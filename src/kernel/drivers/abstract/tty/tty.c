#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/core/mem/kstdmem.h>
#include <kernel/cpuio.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#define MAX_COLUMNS 80
#define MAX_ROWS 25

tty_handle_t* global_tty_handles;
tty_handle_t* tty_current_handle;
void* tty_get_current_handle() {
    return tty_current_handle;
}
void tty_set_current_handle(void* handle) {
    tty_current_handle = (tty_handle_t*)handle;
}

void* tty_get_new_handle() {
    if(global_tty_handles == 0x00) {
        global_tty_handles = kmalloc(sizeof(tty_handle_t));
        global_tty_handles->prev = 0x00;
        global_tty_handles->cursor_x = 0;
        global_tty_handles->cursor_y = 0;
        global_tty_handles->scroll_offset = 0;
        global_tty_handles->current_screen_color = 0x0F; // White on black
        global_tty_handles->next = 0x00;
        for(int i = 0; i < 80*25*2; i++) {
            global_tty_handles->buf[i] = 0x0F20;
        }
        sc_request_show_tty(global_tty_handles);
        return global_tty_handles;
    }

    tty_handle_t* iter = global_tty_handles;

    while(iter != 0x00) {
        if(iter->next == 0x00) {
            tty_handle_t* newHandle = kmalloc(sizeof(tty_handle_t));
            newHandle->prev = iter;
            newHandle->next = 0x00;
            iter->next = newHandle;
            newHandle->cursor_x = 0;
            newHandle->cursor_y = 0;
            newHandle->current_screen_color = 0x0F; // White on black
            newHandle->scroll_offset = 0;
            for(int i = 0; i < 80*25*2; i++)
                newHandle->buf[i] = 0x0F20;
            return newHandle;

        }
        iter = iter->next;
    }

}
void tty_release_handle(void* handle) {
    tty_handle_t* tty_current_handle = (tty_handle_t*)handle;
    if(tty_current_handle->prev != 0x00)
        tty_current_handle->prev->next = tty_current_handle->next;
    
    if(tty_current_handle->next != 0x00)
        tty_current_handle->next->prev = tty_current_handle->prev;
    
    if(global_tty_handles == tty_current_handle) 
        global_tty_handles = tty_current_handle->next;
    
    for(int i = 0; i < 80*25*2; i++) {
        tty_current_handle->buf[i] = 0x0000;
    }
    for(size_t i = (size_t)tty_current_handle & 0xFFFFF000; i < ((size_t)tty_current_handle + 0x1000) & 0xFFFFF000; i++) {
        if(((uint8_t*)tty_current_handle)[i] != 0x00) return;
        kfree((size_t)tty_current_handle,1);

    }

}


void tty_print_char(tty_handle_t* tty_current_handle, char toPrint, uint32_t positionX, uint32_t positionY) {
    size_t position = (positionY+tty_current_handle->scroll_offset)* MAX_COLUMNS + positionX;
    uint16_t* scPointer = (uint16_t*)tty_current_handle->buf;
    scPointer[position] = tty_current_handle->current_screen_color << 8 | toPrint;
}

void tty_print_string(tty_handle_t* tty_current_handle, char* string, uint32_t positionX, uint32_t positionY) {
    uint32_t position = (positionY * MAX_COLUMNS + positionX);
    uint16_t* scPointer = (uint16_t*)tty_current_handle->buf;
    int i = 0;

    while(string[i] != 0x0) {
    
        if(string[i] != '\n') {
            scPointer[position+i] = tty_current_handle->current_screen_color << 8 | string[i];
            i++;
        }
        else {
            position = (++positionY)*MAX_COLUMNS - i-1;
            i++;
        }
    }
    tty_current_handle->cursor_x = (position+i) % MAX_COLUMNS;
    tty_current_handle->cursor_y = (positionY + (i / MAX_COLUMNS));
    while(tty_current_handle->cursor_y >= MAX_ROWS) {
        tty_current_handle->cursor_y--;
        tty_current_handle->scroll_offset++;
    }
}

void tty_print_hex(tty_handle_t* tty_current_handle, uint32_t toPrint, uint32_t positionX, uint32_t positionY) {
    char* hextable = "0123456789ABCDEF";
    
    char string[9];
    string[0] = *(char*)(((toPrint >> 28) & 0x0F) + hextable);     
    string[1] = *(char*)(((toPrint >> 24) & 0x0F) + hextable);     
    string[2] = *(char*)(((toPrint >> 20) & 0x0F) + hextable);     
    string[3] = *(char*)(((toPrint >> 16) & 0x0F) + hextable);     
    string[4] = *(char*)(((toPrint >> 12) & 0x0F) + hextable);     
    string[5] = *(char*)(((toPrint >> 8) & 0x0F) + hextable);     
    string[6] = *(char*)(((toPrint >> 4) & 0x0F) + hextable);     
    string[7] = *(char*)((toPrint & 0x0F) + hextable);     
    string[8] = 0x00;     

    size_t position = (positionY+tty_current_handle->scroll_offset)* MAX_COLUMNS + positionX;

    for(uint8_t i = 0; i < 8; i++) {
        uint16_t dat = tty_current_handle->current_screen_color << 8 | string[i];
        ((uint16_t*)tty_current_handle->buf)[position+i] = dat;
    }
    
}

void tty_print_int(tty_handle_t* tty_current_handle, uint32_t toPrint, uint32_t positionX, uint32_t positionY) {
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
    tty_print_string(tty_current_handle, buffer, positionX, positionY);

}


void tty_clear(tty_handle_t* tty_current_handle) {
    uint16_t* scPointer = (uint16_t*)tty_current_handle->buf;
    uint16_t dat = 0x0F20;

    for(int i = 0; i < MAX_COLUMNS * MAX_ROWS; i++) {
        scPointer[i] = dat;
    }

}
void tty_clear_color(tty_handle_t* tty_current_handle, unsigned char bgColor, unsigned char fgColor) {
    uint16_t* scPointer = (uint16_t*)tty_current_handle->buf;
    uint8_t color = (bgColor << 4) | fgColor;
    uint16_t dat = color << 8| 0x20;
    for(int i = 0; i < MAX_COLUMNS * MAX_ROWS * 5; i++) {
        scPointer[i] = dat;
    }
}

void kprintf(const char* buffer, ...) 
{
    tty_handle_t* tty_current_handle = tty_get_current_handle();
    if(tty_current_handle->buf_blocked) {
        return;
    }
    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    
    if(buffer == 0x00) {
        return;
    }
    tty_current_handle->buf_blocked = true;

    for(int i = 0; buffer[i] != 0x00; i++) {
        void* value = 0x00;
        if(buffer[i] != '%') {
            switch (buffer[i])
            {
                case '\n':
                    tty_current_handle->cursor_y++;
                    tty_current_handle->cursor_x = 0;
                    continue;
                break;

                case '\b':
                    tty_current_handle->buf[tty_current_handle->cursor_x+((tty_current_handle->scroll_offset + tty_current_handle->cursor_y) * MAX_COLUMNS)] = 0x0F20;
                    tty_current_handle->cursor_x-=2;
                    continue;
                break;
                case '\t': 
                    tty_current_handle->buf[tty_current_handle->cursor_x+((tty_current_handle->scroll_offset + tty_current_handle->cursor_y) * MAX_COLUMNS)] = 0x0F20;
                    tty_current_handle->buf[tty_current_handle->cursor_x+((tty_current_handle->scroll_offset + tty_current_handle->cursor_y) * MAX_COLUMNS)] = 0x0F20;
                    tty_current_handle->cursor_x+=2;
                    continue;
                break;
                default:
                    tty_print_char(tty_current_handle, buffer[i], tty_current_handle->cursor_x, tty_current_handle->cursor_y);
                    tty_current_handle->cursor_x++;
                    if(tty_current_handle->cursor_x >= MAX_COLUMNS) {
                        tty_current_handle->cursor_x = 0;
                        tty_current_handle->cursor_y++;
                    }
                break;
            }
        }
        else {
            i++;

            switch (buffer[i])
            {
                case '%': 
                    tty_print_char(tty_current_handle, '%', tty_current_handle->cursor_x, tty_current_handle->cursor_y);
                    tty_current_handle->cursor_x++;
                    if(tty_current_handle->cursor_x >= MAX_COLUMNS) {
                        tty_current_handle->cursor_x = 0;
                        tty_current_handle->cursor_y++;
                    }
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    tty_print_char(tty_current_handle, (char)value, tty_current_handle->cursor_x, tty_current_handle->cursor_y);
                    tty_current_handle->cursor_x++;
                    if(tty_current_handle->cursor_x >= MAX_COLUMNS) {
                        tty_current_handle->cursor_x = 0;
                        tty_current_handle->cursor_y++;
                    }
                    break;
                
                case 'i':
                case 'd': 
                case 'u':
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    tty_print_int(tty_current_handle, (uint32_t)value, tty_current_handle->cursor_x ,tty_current_handle->cursor_y);
                    if(tty_current_handle->cursor_x >= MAX_COLUMNS) {
                        tty_current_handle->cursor_x -= MAX_COLUMNS;
                        tty_current_handle->cursor_y++;
                    }
                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    tty_print_hex(tty_current_handle, (uint32_t)value, tty_current_handle->cursor_x, tty_current_handle->cursor_y);
                    tty_current_handle->cursor_x+=8;
                    if(tty_current_handle->cursor_x >= MAX_COLUMNS) {
                        tty_current_handle->cursor_x = 0;
                        tty_current_handle->cursor_y++;
                    }
                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    tty_print_string(tty_current_handle, str, tty_current_handle->cursor_x, tty_current_handle->cursor_y);
                    
                    break;

                default:
                    tty_print_char(tty_current_handle, buffer[i], tty_current_handle->cursor_x, tty_current_handle->cursor_y);
                    break;
            }
        }
    }

    tty_current_handle->buf_blocked = false;
    while(tty_current_handle->cursor_y >= MAX_ROWS) {

        tty_current_handle->scroll_offset++;
        tty_current_handle->cursor_y--;
        tty_current_handle->cursor_x=0;
        if(tty_current_handle->scroll_offset >= MAX_ROWS) {
            tty_current_handle->scroll_offset = 0;
            tty_current_handle->cursor_y = 0;
            tty_clear(tty_current_handle);
        }
    }

}
void tty_kprintf(tty_handle_t* handle, char* buffer, ...) {
    if(handle->buf_blocked) {
        return;
    }
    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    
    if(buffer == 0x00) {
        return;
    }
    handle->buf_blocked = true;
    for(int i = 0; buffer[i] != 0x00; i++) {
        void* value = 0x00;
        if(buffer[i] != '%') {
            switch (buffer[i])
            {
                case '\n':
                    handle->cursor_y++;
                    handle->cursor_x = 0;
                    continue;
                break;

                case '\b':
                    handle->buf[handle->cursor_x+((handle->scroll_offset + handle->cursor_y) * MAX_COLUMNS)] = 0x0F20;
                    handle->cursor_x-=2;
                    continue;
                break;
                case '\t': 
                    handle->buf[handle->cursor_x+((handle->scroll_offset + handle->cursor_y) * MAX_COLUMNS)] = 0x0F20;
                    handle->buf[handle->cursor_x+((handle->scroll_offset + handle->cursor_y) * MAX_COLUMNS)] = 0x0F20;
                    
                    handle->cursor_x+=2;
                    continue;
                break;
                default:
                    tty_print_char(handle, buffer[i], handle->cursor_x, handle->cursor_y);
                    handle->cursor_x++;
                    if(handle->cursor_x >= MAX_COLUMNS) {
                        handle->cursor_x = 0;
                        handle->cursor_y++;
                    }
                break;
            }
        }
        else {
            i++;

            switch (buffer[i])
            {
                case '%': 
                    tty_print_char(handle, '%', handle->cursor_x, handle->cursor_y);
                    handle->cursor_x++;
                    if(handle->cursor_x >= MAX_COLUMNS) {
                        handle->cursor_x = 0;
                        handle->cursor_y++;
                    }
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    tty_print_char(handle, (char)value, handle->cursor_x, handle->cursor_y);
                    handle->cursor_x++;
                    if(handle->cursor_x >= MAX_COLUMNS) {
                        handle->cursor_x = 0;
                        handle->cursor_y++;
                    }
                    break;
                
                case 'i':
                case 'd': 
                case 'u':
                    value = (void*)__builtin_va_arg(args, unsigned int);
                    tty_print_int(handle, (unsigned int)value, handle->cursor_x, handle->cursor_y);
                    handle->cursor_x+=12;
                    if(handle->cursor_x >= MAX_COLUMNS) {
                        handle->cursor_x = 0;
                        handle->cursor_y++;
                    }
                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, unsigned int);
                    tty_print_hex(handle, (unsigned int)value, handle->cursor_x, handle->cursor_y);
                    handle->cursor_x+=8;
                    if(handle->cursor_x >= MAX_COLUMNS) {
                        handle->cursor_x = 0;
                        handle->cursor_y++;
                    }
                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    tty_print_string(handle, str, handle->cursor_x, handle->cursor_y);
                    
                    break;

                default:
                    tty_print_char(handle, buffer[i], handle->cursor_x, handle->cursor_y);
                    break;
            }
        }
    }
    handle->buf_blocked = true;

    uint32_t position = handle->cursor_y * MAX_ROWS + handle->cursor_x ;
    if(position >= MAX_ROWS * MAX_COLUMNS / 2) {
        handle->scroll_offset++;
        if(handle->scroll_offset >= MAX_ROWS-1) {
            handle->scroll_offset = 0;
            tty_clear(handle);
        }
        handle->cursor_y--;

    }

}