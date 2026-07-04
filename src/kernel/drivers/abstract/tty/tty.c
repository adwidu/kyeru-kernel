#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/core/mem/kstdmem.h>
#include <kernel/boot/drivers/vga_text/vga_text.h>
#include <kernel/cpuio.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#define MAX_COLUMNS 80
#define MAX_ROWS 25

tty_handle_t* globalTTYHandles = 0x00000000;
tty_handle_t* ttyCurrentHnd = 0x00000000;
void* tty_get_current_handle() {
    return ttyCurrentHnd;
}
void tty_set_current_handle(void* hnd) {
    ttyCurrentHnd = (tty_handle_t*)hnd;
}

void* tty_get_new_handle() {
    b_sc_kprintf("[TTY] Creating new TTY, current tty head: 0x%x", globalTTYHandles);
    if(globalTTYHandles == 0x00) {
        
        globalTTYHandles = kmalloc(sizeof(tty_handle_t));
        b_sc_kprintf("[TTY] First TTY created at 0x%x, setting up", globalTTYHandles);
        
        globalTTYHandles->prev = 0x00;
        globalTTYHandles->cursorX = 0;
        globalTTYHandles->cursorY = 0;
        //globalTTYHandles->scrollOffset = 0;
        globalTTYHandles->currentScreenColor = 0x0F; // White on black
        globalTTYHandles->next = 0x00;
        for(int i = 0; i < 80*25*2; i++) {
            globalTTYHandles->buf[i] = 0x0F20;
        }
        b_sc_kprintf("[TTY] First TTY fully set up at 0x%x", globalTTYHandles);
        sc_request_show_tty(globalTTYHandles);
        b_sc_kprintf("[TTY] Returning to caller!");

        return globalTTYHandles;
    }

    tty_handle_t* iter = globalTTYHandles;

    while(iter != 0x00) {
        if(iter->next == 0x00) {
            tty_handle_t* newHandle = kmalloc(sizeof(tty_handle_t));
            b_sc_kprintf("[TTY] New tty Address: 0x%x", newHandle);
            newHandle->prev = iter;
            newHandle->next = 0x00;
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
void tty_release_handle(void* handle) {
    tty_handle_t* ttyCurrentHnd = (tty_handle_t*)handle;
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
        kfree((size_t)ttyCurrentHnd,1);

    }

}


void tty_print_char(tty_handle_t* _ttyCurrentHnd, char toPrint, uint32_t positionX, uint32_t positionY) {
    size_t position = (positionY/*+ttyCurrentHnd->scrollOffset*/)* MAX_COLUMNS + positionX;
    uint16_t* scPointer = (uint16_t*)_ttyCurrentHnd->buf;
    scPointer[position] = _ttyCurrentHnd->currentScreenColor << 8 | toPrint;
}

void tty_print_string(tty_handle_t* _ttyCurrentHnd, char* string, uint32_t positionX, uint32_t positionY) {
    uint32_t position = (positionY * MAX_COLUMNS + positionX);
    uint16_t* scPointer = (uint16_t*)_ttyCurrentHnd->buf;
    int i = 0;

    while(string[i] != 0x0) {
    
        if(string[i] != '\n') {
            scPointer[position+i] = _ttyCurrentHnd->currentScreenColor << 8 | string[i];
            i++;
        }
        else {
            position = (++positionY)*MAX_COLUMNS - i-1;
            i++;
        }
    }
    _ttyCurrentHnd->cursorX = (position+i) % MAX_COLUMNS;
    _ttyCurrentHnd->cursorY = (positionY + (i / MAX_COLUMNS));
    while(_ttyCurrentHnd->cursorY >= MAX_ROWS) {
        _ttyCurrentHnd->cursorY--;
//        _ttyCurrentHnd->scrollOffset++;
    }
}

void tty_print_hex(tty_handle_t* _ttyCurrentHnd, uint32_t toPrint, uint32_t positionX, uint32_t positionY) {
    char* hexTable = "0123456789ABCDEF";
    
    char string[9];
    string[0] = *(char*)(((toPrint >> 28) & 0x0F) + hexTable);     
    string[1] = *(char*)(((toPrint >> 24) & 0x0F) + hexTable);     
    string[2] = *(char*)(((toPrint >> 20) & 0x0F) + hexTable);     
    string[3] = *(char*)(((toPrint >> 16) & 0x0F) + hexTable);     
    string[4] = *(char*)(((toPrint >> 12) & 0x0F) + hexTable);     
    string[5] = *(char*)(((toPrint >> 8) & 0x0F) + hexTable);     
    string[6] = *(char*)(((toPrint >> 4) & 0x0F) + hexTable);     
    string[7] = *(char*)((toPrint & 0x0F) + hexTable);     
    string[8] = 0x00;     

    size_t position = (positionY/*+_ttyCurrentHnd->scrollOffset*/)* MAX_COLUMNS + positionX;

    for(uint8_t i = 0; i < 8; i++) {
        uint16_t dat = _ttyCurrentHnd->currentScreenColor << 8 | string[i];
        ((uint16_t*)_ttyCurrentHnd->buf)[position+i] = dat;
    }
    
}

void tty_print_int(tty_handle_t* _ttyCurrentHnd, uint32_t toPrint, uint32_t positionX, uint32_t positionY) {
    char buffer[12] = {0};
    int index =0;
    do {
        buffer[index++] = (toPrint % 10) + '0';
        toPrint /= 10;
    } while (toPrint > 0);

    for (int i = 0; i < index / 2; i++) {
        char temp = buffer[i];
        buffer[i] = buffer[index - 1 - i];
        buffer[index - 1 - i] = temp;
    }
    tty_print_string(_ttyCurrentHnd, buffer, positionX, positionY);

}


void tty_clear(tty_handle_t* _ttyCurrentHnd) {
    uint16_t* scPointer = (uint16_t*)_ttyCurrentHnd->buf;
    uint16_t dat = 0x0F20;

    for(int i = 0; i < MAX_COLUMNS * MAX_ROWS; i++) {
        scPointer[i] = dat;
    }

}
void tty_clear_color(tty_handle_t* _ttyCurrentHnd, unsigned char bgColor, unsigned char fgColor) {
    uint16_t* scPointer = (uint16_t*)_ttyCurrentHnd->buf;
    uint8_t color = (bgColor << 4) | fgColor;
    uint16_t dat = color << 8| 0x20;
    for(int i = 0; i < MAX_COLUMNS * MAX_ROWS * 5; i++) {
        scPointer[i] = dat;
    }
}

void kprintf(const char* buffer, ...) 
{
    if(ttyCurrentHnd->bufBlocked) {
        return;
    }
    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    
    if(buffer == 0x00) {
        return;
    }
    ttyCurrentHnd->bufBlocked = true;

    for(int i = 0; buffer[i] != 0x00; i++) {
        void* value = 0x00;
        if(buffer[i] != '%') {
            switch (buffer[i])
            {
                case '\n':
                    ttyCurrentHnd->cursorY++;
                    ttyCurrentHnd->cursorX = 0;
                    continue;
                break;

                case '\b':
                    ttyCurrentHnd->buf[ttyCurrentHnd->cursorX+((/*ttyCurrentHnd->scrollOffset*/ + ttyCurrentHnd->cursorY) * MAX_COLUMNS)] = 0x0F20;
                    ttyCurrentHnd->cursorX-=2;
                    continue;
                break;
                case '\t': 
                    ttyCurrentHnd->buf[ttyCurrentHnd->cursorX+((/*ttyCurrentHnd->scrollOffset*/ + ttyCurrentHnd->cursorY) * MAX_COLUMNS)] = 0x0F20;
                    ttyCurrentHnd->buf[ttyCurrentHnd->cursorX+((/*ttyCurrentHnd->scrollOffset*/ + ttyCurrentHnd->cursorY) * MAX_COLUMNS)] = 0x0F20;
                    ttyCurrentHnd->cursorX+=2;
                    continue;
                break;
                default:
                    tty_print_char(ttyCurrentHnd, buffer[i], ttyCurrentHnd->cursorX, ttyCurrentHnd->cursorY);
                    ttyCurrentHnd->cursorX++;
                    if(ttyCurrentHnd->cursorX >= MAX_COLUMNS) {
                        ttyCurrentHnd->cursorX = 0;
                        ttyCurrentHnd->cursorY++;
                    }
                break;
            }
        }
        else {
            i++;

            switch (buffer[i])
            {
                case '%': 
                    tty_print_char(ttyCurrentHnd, '%', ttyCurrentHnd->cursorX, ttyCurrentHnd->cursorY);
                    ttyCurrentHnd->cursorX++;
                    if(ttyCurrentHnd->cursorX >= MAX_COLUMNS) {
                        ttyCurrentHnd->cursorX = 0;
                        ttyCurrentHnd->cursorY++;
                    }
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    tty_print_char(ttyCurrentHnd, (char)value, ttyCurrentHnd->cursorX, ttyCurrentHnd->cursorY);
                    ttyCurrentHnd->cursorX++;
                    if(ttyCurrentHnd->cursorX >= MAX_COLUMNS) {
                        ttyCurrentHnd->cursorX = 0;
                        ttyCurrentHnd->cursorY++;
                    }
                    break;
                
                case 'i':
                case 'd': 
                case 'u':
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    tty_print_int(ttyCurrentHnd, (uint32_t)value, ttyCurrentHnd->cursorX ,ttyCurrentHnd->cursorY);
                    if(ttyCurrentHnd->cursorX >= MAX_COLUMNS) {
                        ttyCurrentHnd->cursorX -= MAX_COLUMNS;
                        ttyCurrentHnd->cursorY++;
                    }
                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    tty_print_hex(ttyCurrentHnd, (uint32_t)value, ttyCurrentHnd->cursorX, ttyCurrentHnd->cursorY);
                    ttyCurrentHnd->cursorX+=8;
                    if(ttyCurrentHnd->cursorX >= MAX_COLUMNS) {
                        ttyCurrentHnd->cursorX = 0;
                        ttyCurrentHnd->cursorY++;
                    }
                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    tty_print_string(ttyCurrentHnd, str, ttyCurrentHnd->cursorX, ttyCurrentHnd->cursorY);
                    
                    break;

                default:
                    tty_print_char(ttyCurrentHnd, buffer[i], ttyCurrentHnd->cursorX, ttyCurrentHnd->cursorY);
                    break;
            }
        }
    }

    ttyCurrentHnd->bufBlocked = false;
    while(ttyCurrentHnd->cursorY >= MAX_ROWS) {

        //ttyCurrentHnd->scrollOffset++;
        ttyCurrentHnd->cursorY--;
        ttyCurrentHnd->cursorX=0;
/*        if(ttyCurrentHnd->scrollOffset >= MAX_ROWS) {
            ttyCurrentHnd->scrollOffset = 0;
            ttyCurrentHnd->cursorY = 0;
            tty_clear(ttyCurrentHnd);
        }*/
    }

}
void tty_kprintf(tty_handle_t* handle, char* buffer, ...) {
    if(handle->bufBlocked) {
        return;
    }
    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    
    if(buffer == 0x00) {
        return;
    }
    handle->bufBlocked = true;
    for(int i = 0; buffer[i] != 0x00; i++) {
        void* value = 0x00;
        if(buffer[i] != '%') {
            switch (buffer[i])
            {
                case '\n':
                    handle->cursorY++;
                    handle->cursorX = 0;
                    continue;
                break;

                case '\b':
                    handle->buf[handle->cursorX+((/*handle->scrollOffset*/ + handle->cursorY) * MAX_COLUMNS)] = 0x0F20;
                    handle->cursorX-=2;
                    continue;
                break;
                case '\t': 
                    handle->buf[handle->cursorX+((/*handle->scrollOffset*/ + handle->cursorY) * MAX_COLUMNS)] = 0x0F20;
                    handle->buf[handle->cursorX+((/*handle->scrollOffset*/ + handle->cursorY) * MAX_COLUMNS)] = 0x0F20;
                    
                    handle->cursorX+=2;
                    continue;
                break;
                default:
                    tty_print_char(handle, buffer[i], handle->cursorX, handle->cursorY);
                    handle->cursorX++;
                    if(handle->cursorX >= MAX_COLUMNS) {
                        handle->cursorX = 0;
                        handle->cursorY++;
                    }
                break;
            }
        }
        else {
            i++;

            switch (buffer[i])
            {
                case '%': 
                    tty_print_char(handle, '%', handle->cursorX, handle->cursorY);
                    handle->cursorX++;
                    if(handle->cursorX >= MAX_COLUMNS) {
                        handle->cursorX = 0;
                        handle->cursorY++;
                    }
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    tty_print_char(handle, (char)value, handle->cursorX, handle->cursorX);
                    handle->cursorX++;
                    if(handle->cursorX >= MAX_COLUMNS) {
                        handle->cursorX = 0;
                        handle->cursorY++;
                    }
                    break;
                
                case 'i':
                case 'd': 
                case 'u':
                    value = (void*)__builtin_va_arg(args, unsigned int);
                    tty_print_int(handle, (unsigned int)value, handle->cursorX, handle->cursorX);
                    handle->cursorX+=12;
                    if(handle->cursorX >= MAX_COLUMNS) {
                        handle->cursorX = 0;
                        handle->cursorY++;
                    }
                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, unsigned int);
                    tty_print_hex(handle, (unsigned int)value, handle->cursorX, handle->cursorY);
                    handle->cursorX+=8;
                    if(handle->cursorX >= MAX_COLUMNS) {
                        handle->cursorX = 0;
                        handle->cursorY++;
                    }
                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    tty_print_string(handle, str, handle->cursorX, handle->cursorY);
                    
                    break;

                default:
                    tty_print_char(handle, buffer[i], handle->cursorX, handle->cursorY);
                    break;
            }
        }
    }
    handle->bufBlocked = true;

    uint32_t position = handle->cursorY * MAX_ROWS + handle->cursorX;
    if(position >= MAX_ROWS * MAX_COLUMNS / 2) {/*
        handle->scrollOffset++;
        if(handle->scrollOffset >= MAX_ROWS-1) {
            handle->scrollOffset = 0;
            tty_clear(handle);
        }*/
        handle->cursorY--;

    }

}