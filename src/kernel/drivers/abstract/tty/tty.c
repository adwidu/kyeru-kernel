#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/mem/kstdmem.h>
#include <kernel/mem/kstring.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#define MAX_COLUMNS 80
#define MAX_ROWS 25

tty_handle_t* global_tty_handles;
tty_handle_t* tty_current_handle;

char* hextable = "0123456789ABCDEF";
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
    if(tty_current_handle->prev != 0x00) {
        tty_current_handle->prev->next = tty_current_handle->next;
    }
    if(tty_current_handle->next != 0x00) {
        tty_current_handle->next->prev = tty_current_handle->prev;
    }
    if(global_tty_handles == tty_current_handle) {
        global_tty_handles = tty_current_handle->next;
    }
    for(int i = 0; i < 80*25*2; i++) {
        tty_current_handle->buf[i] = 0x0000;
    }
    for(uint32_t i = (uint32_t)tty_current_handle & 0xFFFFF000; i < ((uint32_t)tty_current_handle + 0x1000) & 0xFFFFF000; i++) {
        if(((uint8_t*)tty_current_handle)[i] != 0x00) return;
        kfree((uint32_t)tty_current_handle,1);

    }

}


void tty_print_char(tty_handle_t* tty_current_handle, char toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor) {
    uint32_t position = (positionY+tty_current_handle->scroll_offset)* MAX_COLUMNS + positionX;
    
    uint8_t attribute = (bgColor & 0xF0) | fgColor;
    uint16_t* scPointer = (uint16_t*)tty_current_handle->buf;

    uint16_t dat = attribute << 8 | toPrint;

    scPointer[position] = dat;
}

void tty_print_string(tty_handle_t* tty_current_handle, char* string, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor) {
    uint32_t position = (positionY * MAX_COLUMNS + positionX);
    uint8_t attribute = (bgColor & 0xF0) | fgColor;
    uint16_t* scPointer = (uint16_t*)tty_current_handle->buf;
    int i = 0;

    while(string[i] != 0x0) {
        uint16_t dat = attribute << 8 | string[i];
    
        if(string[i] != '\n') {
            scPointer[position+i] = dat;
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

void tty_print_hex(tty_handle_t* tty_current_handle, uint32_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor) {
    uint8_t* a,*b,*c,*d,*e,*f,*g,*h;
    a = ((toPrint >> 28) & 0x0F) + hextable;     
    b = ((toPrint >> 24) & 0x0F) + hextable;     
    c = ((toPrint >> 20) & 0x0F) + hextable;     
    d = ((toPrint >> 16) & 0x0F) + hextable;     
    e = ((toPrint >> 12) & 0x0F) + hextable;     
    f = ((toPrint >> 8) & 0x0F) + hextable;     
    g = ((toPrint >> 4) & 0x0F) + hextable;     
    h = (toPrint & 0x0F) + hextable;     
    tty_print_char(tty_current_handle,*a,positionX,positionY,bgColor,fgColor);
    tty_print_char(tty_current_handle,*b,positionX+1,positionY,bgColor,fgColor);
    tty_print_char(tty_current_handle,*c,positionX+2,positionY,bgColor,fgColor);
    tty_print_char(tty_current_handle,*d,positionX+3,positionY,bgColor,fgColor);
    tty_print_char(tty_current_handle,*e,positionX+4,positionY,bgColor,fgColor);
    tty_print_char(tty_current_handle,*f,positionX+5,positionY,bgColor,fgColor);
    tty_print_char(tty_current_handle,*g,positionX+6,positionY,bgColor,fgColor);
    tty_print_char(tty_current_handle,*h,positionX+7,positionY,bgColor,fgColor);
    
}

void tty_print_bin(tty_handle_t* tty_current_handle, uint8_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor) {
    for(int i = 0; i < 8; i++) {
        uint8_t c = 0;
        if((toPrint >> i) & 0b00000001) {
            tty_print_char(tty_current_handle,'1',positionX+7-i,positionY,bgColor,fgColor);
        }
        else
            tty_print_char(tty_current_handle,'0',positionX+7-i,positionY,bgColor,fgColor);
    }
}

void tty_print_int_bin(tty_handle_t* tty_current_handle, uint32_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor) {
    for(int i = 0; i < 32; i++) {
        uint8_t c = 0;
        if((toPrint >> i) & 0b00000001) {
            tty_print_char(tty_current_handle,'1',positionX+31-i,positionY,bgColor,fgColor);
        }
        else
            tty_print_char(tty_current_handle,'0',positionX+31-i,positionY,bgColor,fgColor);
    }
}

void tty_print_int(tty_handle_t* tty_current_handle, uint32_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor) {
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
    tty_print_string(tty_current_handle, buffer, positionX, positionY, bgColor, fgColor);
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
                    tty_print_char(tty_current_handle, buffer[i], tty_current_handle->cursor_x, tty_current_handle->cursor_y, tty_current_handle->current_screen_color, tty_current_handle->current_screen_color);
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
                    tty_print_char(tty_current_handle, '%', tty_current_handle->cursor_x, tty_current_handle->cursor_y, tty_current_handle->current_screen_color, tty_current_handle->current_screen_color);
                    tty_current_handle->cursor_x++;
                    if(tty_current_handle->cursor_x >= MAX_COLUMNS) {
                        tty_current_handle->cursor_x = 0;
                        tty_current_handle->cursor_y++;
                    }
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    tty_print_char(tty_current_handle, (char)value, tty_current_handle->cursor_x, tty_current_handle->cursor_y, tty_current_handle->current_screen_color, tty_current_handle->current_screen_color >> 8);
                    tty_current_handle->cursor_x++;
                    if(tty_current_handle->cursor_x >= MAX_COLUMNS) {
                        tty_current_handle->cursor_x = 0;
                        tty_current_handle->cursor_y++;
                    }
                    break;
                
                case 'i':
                case 'd': 
                case 'u':
                    value = (void*)__builtin_va_arg(args, unsigned int);
                    tty_print_int(tty_current_handle, (unsigned int)value, tty_current_handle->cursor_x, tty_current_handle->cursor_y, tty_current_handle->current_screen_color, tty_current_handle->current_screen_color);
                    tty_current_handle->cursor_x+=12;
                    if(tty_current_handle->cursor_x >= MAX_COLUMNS) {
                        tty_current_handle->cursor_x = 0;
                        tty_current_handle->cursor_y++;
                    }
                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, unsigned int);
                    tty_print_hex(tty_current_handle, (unsigned int)value, tty_current_handle->cursor_x, tty_current_handle->cursor_y, tty_current_handle->current_screen_color, tty_current_handle->current_screen_color);
                    tty_current_handle->cursor_x+=8;
                    if(tty_current_handle->cursor_x >= MAX_COLUMNS) {
                        tty_current_handle->cursor_x = 0;
                        tty_current_handle->cursor_y++;
                    }
                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    tty_print_string(tty_current_handle, str, tty_current_handle->cursor_x, tty_current_handle->cursor_y, tty_current_handle->current_screen_color, tty_current_handle->current_screen_color);
                    
                    break;

                default:
                    tty_print_char(tty_current_handle, buffer[i], tty_current_handle->cursor_x, tty_current_handle->cursor_y, tty_current_handle->current_screen_color, tty_current_handle->current_screen_color);
                    break;
            }
        }
    }

    tty_current_handle->buf_blocked = false;
    uint32_t position = (tty_current_handle->cursor_y * MAX_ROWS) + tty_current_handle->cursor_x ;
    while(position >= MAX_ROWS * MAX_COLUMNS / 2) {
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
                    tty_print_char(handle, buffer[i], handle->cursor_x, handle->cursor_y, handle->current_screen_color, handle->current_screen_color);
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
                    tty_print_char(handle, '%', handle->cursor_x, handle->cursor_y, handle->current_screen_color, handle->current_screen_color);
                    handle->cursor_x++;
                    if(handle->cursor_x >= MAX_COLUMNS) {
                        handle->cursor_x = 0;
                        handle->cursor_y++;
                    }
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    tty_print_char(handle, (char)value, handle->cursor_x, handle->cursor_y, handle->current_screen_color, handle->current_screen_color >> 8);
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
                    tty_print_int(handle, (unsigned int)value, handle->cursor_x, handle->cursor_y, handle->current_screen_color, handle->current_screen_color);
                    handle->cursor_x+=12;
                    if(handle->cursor_x >= MAX_COLUMNS) {
                        handle->cursor_x = 0;
                        handle->cursor_y++;
                    }
                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, unsigned int);
                    tty_print_hex(handle, (unsigned int)value, handle->cursor_x, handle->cursor_y, handle->current_screen_color, handle->current_screen_color);
                    handle->cursor_x+=8;
                    if(handle->cursor_x >= MAX_COLUMNS) {
                        handle->cursor_x = 0;
                        handle->cursor_y++;
                    }
                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    tty_print_string(handle, str, handle->cursor_x, handle->cursor_y, handle->current_screen_color, handle->current_screen_color);
                    
                    break;

                default:
                    tty_print_char(handle, buffer[i], handle->cursor_x, handle->cursor_y, handle->current_screen_color, handle->current_screen_color);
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