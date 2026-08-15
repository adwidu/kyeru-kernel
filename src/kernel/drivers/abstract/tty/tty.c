#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/drivers/abstract/tty/tty.h>

#include <kernel/boot/drivers/vga_text/vga_text.h>

#include <kernel/drivers/direct/vga_text/vga_text.h>

#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/core/mm/memUtils/memUtils.h>
#include <kernel/cpuio.h>

#define MAX_COLUMNS 80
#define MAX_ROWS 25

bool kLogTTY = false;

tty_handle_t* globalTTYHandles = 0x00000000;
tty_handle_t* ttyCurrentHnd = 0x00000000;
void* tty_get_current_handle() {
    return ttyCurrentHnd;
}
void tty_set_current_handle(tty_handle_t* hnd) {
    ttyCurrentHnd = (tty_handle_t*)hnd;
}
void tty_log_kprintf(bool enabled) {
    kLogTTY = enabled;
}


void* tty_get_new_handle() {
    if(globalTTYHandles == 0x00) {
        
        globalTTYHandles = kmalloc(sizeof(tty_handle_t));
        kLog("[TTY] First TTY created at 0x%x, setting up", globalTTYHandles);
        
        globalTTYHandles->prev = 0x00;
        globalTTYHandles->bufBlocked = false;
        globalTTYHandles->cursorX = 0;
        globalTTYHandles->cursorY = 0;
        //globalTTYHandles->scrollOffset = 0;
        globalTTYHandles->currentScreenColor = 0x0F; // White on black
        globalTTYHandles->next = 0x00;
        for(int i = 0; i < 80*25; i++) {
            globalTTYHandles->buf[i] = 0x0F20;
        }
        sc_request_show_tty(globalTTYHandles);

        return globalTTYHandles;
    }

    tty_handle_t* iter = globalTTYHandles;

    while(iter != 0x00) {
        if(iter->next == 0x00) {
            tty_handle_t* newHandle = kmalloc(sizeof(tty_handle_t));
            newHandle->prev = iter;
            newHandle->next = 0x00;
            newHandle->bufBlocked = false;
            iter->next = newHandle;
            newHandle->cursorX = 0;
            newHandle->cursorY = 0;
            newHandle->currentScreenColor = 0x0F; // White on black
            //newHandle->scrollOffset = 0;
            for(int i = 0; i < 80*25*2; i++)
                newHandle->buf[i] = 0x0F20;
            return newHandle;

        }
        iter = iter->next;
    }

}
void tty_release_handle(tty_handle_t* ttyCurrentHnd) {
    if(ttyCurrentHnd->prev != 0x00)
        ttyCurrentHnd->prev->next = ttyCurrentHnd->next;
    
    if(ttyCurrentHnd->next != 0x00)
        ttyCurrentHnd->next->prev = ttyCurrentHnd->prev;
    
    if(globalTTYHandles == ttyCurrentHnd) 
        globalTTYHandles = ttyCurrentHnd->next;
    
    for(int i = 0; i < 80*25*2; i++) {
        ttyCurrentHnd->buf[i] = 0x0000;
    }
    for(size_t i = (size_t)ttyCurrentHnd & 0xFFFFF000; i < ((size_t)ttyCurrentHnd + 0x1000) & 0xFFFFF000; i++) {
        if(((uint8_t*)ttyCurrentHnd)[i] != 0x00) return;
        kfree((size_t)ttyCurrentHnd);

    }

}
void tty_print_char(tty_handle_t* handle, char c) {
    switch (c) {
        case '\n':
            handle->cursorX=0;
            handle->cursorY++;
        break;
        case '\b':
            handle->cursorX--;
        break;
        
        case '\t':
            handle->cursorX+=2;
        break;

        default:
            handle->buf[(handle->cursorY*MAX_COLUMNS)+handle->cursorX] = handle->currentScreenColor<<8 | c;
            handle->cursorX++;
        break;
    }
    if(kLogTTY)
        kLogger_put_char(c);
    if((handle->cursorX >= MAX_COLUMNS)) {
        handle->cursorY++;
        handle->cursorX=0;

    }
}

void tty_print_string(tty_handle_t* handle, char* string) {
    while(*string != 0x00) {
        tty_print_char(handle,*string);
        string++;
    }
}


void tty_clear(tty_handle_t* _ttyCurrentHnd) {
    uint16_t* scPointer = (uint16_t*)_ttyCurrentHnd->buf;
    uint16_t dat = 0x0F20;

    for(int i = 0; i < MAX_COLUMNS * MAX_ROWS; i++) {
        scPointer[i] = dat;
    }
    _ttyCurrentHnd->cursorX = 0;
    _ttyCurrentHnd->cursorY = 0;

}

void tty_kprintf(tty_handle_t* handle, char* buffer, ...) {
    if(handle->bufBlocked) {
        return;
    }
    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    tty_vkprintf(handle, buffer, args);
    __builtin_va_end(args);
}

void tty_vkprintf(tty_handle_t* handle, char* buffer, __builtin_va_list args) {
    if(handle->bufBlocked) {
        return;
    }
    if(kLogTTY)
        kLog_head();
    

    if(buffer == 0x00) {
        return;
    }
    handle->bufBlocked = true;
    int i = 0;
    for(; buffer[i] != 0x00; i++) {

        void* value = 0x00;
        if(buffer[i] != '%') {

            switch (buffer[i])
            {
                case '\n':
                    handle->cursorY++;
                    handle->cursorX = 0;
                    if(kLogTTY && buffer[i+1] != 0x00) {
                        kLogger_put_char(0x0A);
                        kLogger_put_char('\t');
                    }
                    continue;
                break;

                case '\b':
                    handle->buf[handle->cursorX+(handle->cursorY * MAX_COLUMNS)] = 0x0F20;
                    handle->cursorX-=2;
                    if(kLogTTY)
                        kLogger_put_char('\b');
                    continue;
                break;
                case '\t': 
                    handle->buf[handle->cursorX+(handle->cursorY * MAX_COLUMNS)] = 0x0F20;
                    handle->buf[handle->cursorX+(handle->cursorY * MAX_COLUMNS)] = 0x0F20;
                    handle->cursorX+=2;
                    if(kLogTTY)
                        kLogger_put_char('\t');
                    continue;
                break;
                default:

                    tty_print_char(handle, buffer[i]);
                break;
            }

        }
        else {
            i++;

            switch (buffer[i])
            {
                case '%': 
                    tty_print_char(handle, '%');
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    tty_print_char(handle, (char)value);
                    break;
                
                case 'i':
                case 'd': 
                case 'u':
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    uint32_t val = (uint32_t)value;
                    char buf[12] = {0};
                    int index =0;
                    do {
                        buf[index++] = (val % 10) + '0';
                        val /= 10;
                    } while (val > 0);

                    for (int i = 0; i < index / 2; i++) {
                        char temp = buf[i];
                        buf[i] = buf[index - 1 - i];
                        buf[index - 1 - i] = temp;
                    }
                    tty_print_string(handle, buf);

                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    char* hexTable = "0123456789ABCDEF";
    
                    char string[9];
                    string[0] = *(char*)((((uint32_t)value >> 28) & 0x0F) + hexTable);     
                    string[1] = *(char*)((((uint32_t)value >> 24) & 0x0F) + hexTable);     
                    string[2] = *(char*)((((uint32_t)value >> 20) & 0x0F) + hexTable);     
                    string[3] = *(char*)((((uint32_t)value >> 16) & 0x0F) + hexTable);     
                    string[4] = *(char*)((((uint32_t)value >> 12) & 0x0F) + hexTable);     
                    string[5] = *(char*)((((uint32_t)value >> 8) & 0x0F) + hexTable);     
                    string[6] = *(char*)((((uint32_t)value >> 4) & 0x0F) + hexTable);     
                    string[7] = *(char*)(((uint32_t)value & 0x0F) + hexTable);     
                    string[8] = 0;     
                    tty_print_string(handle, string);
                    
                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    tty_print_string(handle, str);
                    
                    break;

                default:
                    tty_print_char(handle, buffer[i]);
                    break;
            }
        }
    }

    

    if(kLogTTY)
        kLogger_put_char('\n');

    handle->bufBlocked = false;
    

    while(handle->cursorY >= MAX_ROWS) {

        handle->cursorY=0;
        handle->cursorX=0;
        tty_clear(handle);
    }
}


void kprintf(char* buffer, ...) {

    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    
    tty_vkprintf(ttyCurrentHnd, buffer, args);
    
    __builtin_va_end(args);
    sc_poll_tty_buf();

}