// Even me, dont know what the fuck is going on, but it works
// It looks pretty bad but at least i made some defines to make it prettier lol


#define REG_SCREEN_CTRL 0x3D4
#define REG_SCREEN_DATA 0x3D5

#define SCREEN_ADDRESS (unsigned char*)0x000B8000

#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/cpuio.h>

uint16_t CURSOR_POSITION = 0;
char* table = "0123456789ABCDEF";

uint16_t* sc_get_cursor_position() {
    return &CURSOR_POSITION;
}

void sc_print_char(char toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
    uint32_t position = positionY * MAX_COLUMNS + positionX;
    
    uint8_t attribute = bgColor | fgColor;
    uint16_t* scPointer = (uint16_t*)SCREEN_ADDRESS;

    uint16_t dat = attribute << 8 | toPrint;

    scPointer[position] = dat;
}

void sc_print_char_at_cursor(char toPrint, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
    uint32_t position = CURSOR_POSITION;
    
    uint8_t attribute = bgColor | fgColor;
    uint16_t* scPointer = (uint16_t*)SCREEN_ADDRESS;

    unsigned short dat = attribute << 8 | toPrint;
    switch (toPrint)
    {
        case '\n':
            position = position+(MAX_COLUMNS - position%MAX_COLUMNS) - 1;
        break;

        case '\b':
            scPointer[position-1] = 0x0F20;
            position-=2;
        break;
        case '\t': 
            scPointer[position] = 0x0F20;
            scPointer[position+1] = 0x0F20;
            position++;
        break;
        default:
            scPointer[position] = dat;
        break;
    }

    // Set cursor position without calling sc_set_cursor_pos (Too Slow)
    CURSOR_POSITION = ++position;
    if(position >= MAX_ROWS * MAX_COLUMNS) {
        sc_scroll_down();
        position = (MAX_ROWS - 1) * MAX_COLUMNS;
    }
    outb(REG_SCREEN_CTRL, 14);
    outb(REG_SCREEN_DATA, ((position>>8) & 0x00FF));
    outb(REG_SCREEN_CTRL, 15);
    outb(REG_SCREEN_DATA, (position & 0x00FF));

}

void sc_print_string(char* string, uint32_t positionX, uint32_t positionY, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
    uint32_t position = (positionY * MAX_COLUMNS + positionX);
    uint8_t attribute = bgColor | fgColor;
    uint16_t* scPointer = (unsigned short*)SCREEN_ADDRESS;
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
}

void sc_print_string_length(char* string, uint32_t len, uint32_t positionX, uint32_t positionY, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
    uint32_t position = (positionY * MAX_COLUMNS + positionX);
    
    uint8_t attribute = bgColor | fgColor;
    uint16_t* scPointer = (uint16_t*)SCREEN_ADDRESS;
    int i = 0;

    while(string[i] != 0x0) {
        if(i == len)
            break;
        uint16_t dat = attribute << 8 | string[i];
    
        if(string[i] != '\n') {
            scPointer[position+i] = dat;
            i++;
        }
        else {
            position = (positionY+1)*MAX_COLUMNS - i-1;
            i++;
        }
    }
}

void sc_print_hex(uint32_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
    uint8_t* a,*b,*c,*d,*e,*f,*g,*h;
    a = ((toPrint >> 28) & 0x0F) + table;     
    b = ((toPrint >> 24) & 0x0F) + table;     
    c = ((toPrint >> 20) & 0x0F) + table;     
    d = ((toPrint >> 16) & 0x0F) + table;     
    e = ((toPrint >> 12) & 0x0F) + table;     
    f = ((toPrint >> 8) & 0x0F) + table;     
    g = ((toPrint >> 4) & 0x0F) + table;     
    h = (toPrint & 0x0F) + table;     
    sc_print_char(*a,positionX,positionY,bgColor,fgColor);
    sc_print_char(*b,positionX+1,positionY,bgColor,fgColor);
    sc_print_char(*c,positionX+2,positionY,bgColor,fgColor);
    sc_print_char(*d,positionX+3,positionY,bgColor,fgColor);
    sc_print_char(*e,positionX+4,positionY,bgColor,fgColor);
    sc_print_char(*f,positionX+5,positionY,bgColor,fgColor);
    sc_print_char(*g,positionX+6,positionY,bgColor,fgColor);
    sc_print_char(*h,positionX+7,positionY,bgColor,fgColor);
    
}

void sc_print_hex_at_cursor(uint32_t toPrint, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
    char* table = "0123456789ABCDEF";
    uint8_t *a,*b,*c,*d,*e,*f,*g,*h;
    a = ((toPrint >> 28) & 0x0F) + table;     
    b = ((toPrint >> 24) & 0x0F) + table;     
    c = ((toPrint >> 20) & 0x0F) + table;     
    d = ((toPrint >> 16) & 0x0F) + table;     
    e = ((toPrint >> 12) & 0x0F) + table;     
    f = ((toPrint >> 8) & 0x0F) + table;     
    g = ((toPrint >> 4) & 0x0F) + table;     
    h = (toPrint & 0x0F) + table;     
    sc_print_char_at_cursor(*a,bgColor,fgColor);
    sc_print_char_at_cursor(*b,bgColor,fgColor);
    sc_print_char_at_cursor(*c,bgColor,fgColor);
    sc_print_char_at_cursor(*d,bgColor,fgColor);
    sc_print_char_at_cursor(*e,bgColor,fgColor);
    sc_print_char_at_cursor(*f,bgColor,fgColor);
    sc_print_char_at_cursor(*g,bgColor,fgColor);
    sc_print_char_at_cursor(*h,bgColor,fgColor);
    
}

void sc_print_bin(uint8_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
    for(int i = 0; i < 8; i++) {
        uint8_t c = 0;
        if((toPrint >> i) & 0b00000001) {
            sc_print_char('1',positionX+7-i,positionY,bgColor,fgColor);
        }
        else
            sc_print_char('0',positionX+7-i,positionY,bgColor,fgColor);
    }
}

void sc_print_int_bin(uint32_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
    for(int i = 0; i < 32; i++) {
        uint8_t c = 0;
        if((toPrint >> i) & 0b00000001) {
            sc_print_char('1',positionX+31-i,positionY,bgColor,fgColor);
        }
        else
            sc_print_char('0',positionX+31-i,positionY,bgColor,fgColor);
    }
}
void sc_print_int(uint32_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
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
    sc_print_string(buffer, positionX, positionY, bgColor, fgColor);
}
void sc_print_int_at_cursor(uint32_t toPrint, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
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
    sc_print_string_at_cursor(buffer, bgColor, fgColor);
}

void sc_print_string_at_cursor(char* string, SCREEN_COLOR_BACKGROUND bgColor, SCREEN_COLOR_FOREGROUND fgColor) {
    uint32_t position = CURSOR_POSITION;
    
    uint8_t attribute = bgColor | fgColor;
    uint16_t* scPointer = (uint16_t*)SCREEN_ADDRESS;
    int i = 0;

    while(string[i] != 0x0) {
        uint16_t dat = attribute << 8 | string[i];
    
        if(string[i] != '\n') {
            scPointer[position+i] = dat;
            i++;
        }
        else {
            position = position+(MAX_COLUMNS - position%MAX_COLUMNS);
            i++;
        }
    }
    position = position+i;

    // Set cursor position without calling sc_set_cursor_pos
    CURSOR_POSITION = position;
    outb(REG_SCREEN_CTRL, 14);
    outb(REG_SCREEN_DATA, ((position>>8) & 0x00FF));
    outb(REG_SCREEN_CTRL, 15);
    outb(REG_SCREEN_DATA, (position & 0x00FF));
}

void sc_set_cursor_pos(int x, int y) {

    short newPos = y*MAX_COLUMNS+x;

    CURSOR_POSITION = newPos;
    outb(REG_SCREEN_CTRL, 14);
    outb(REG_SCREEN_DATA, ((newPos>>8) & 0x00FF));
    outb(REG_SCREEN_CTRL, 15);
    outb(REG_SCREEN_DATA, (newPos & 0x00FF));
}
void sc_set_cursor_pos_pre(int newPos) {

    CURSOR_POSITION = newPos;
    outb(REG_SCREEN_CTRL, 14);
    outb(REG_SCREEN_DATA, ((newPos>>8) & 0x00FF));
    outb(REG_SCREEN_CTRL, 15);
    outb(REG_SCREEN_DATA, (newPos & 0x00FF));
}

void sc_scroll_down() {
    for (int y = 0; y < MAX_ROWS-1; y++) {
        for (int x = 0; x < MAX_COLUMNS; x++) {
            ((uint16_t*)SCREEN_ADDRESS)[y*MAX_COLUMNS + x] = ((uint16_t*)SCREEN_ADDRESS)[(y+1)*MAX_COLUMNS + x];

        }
    }

    for(int j = 0; j < MAX_COLUMNS-1; j++) {
        ((uint16_t*)SCREEN_ADDRESS)[MAX_COLUMNS * (MAX_ROWS-1) + j] = 0x0720;
    }
    CURSOR_POSITION = MAX_COLUMNS * (MAX_ROWS-1);
    outb(REG_SCREEN_CTRL, 14);
    outb(REG_SCREEN_DATA, ((CURSOR_POSITION >>8) & 0x00FF));
    outb(REG_SCREEN_CTRL, 15);
    outb(REG_SCREEN_DATA, (CURSOR_POSITION  & 0x00FF));

}

void sc_clear(void) {
    uint16_t* scPointer = (uint16_t*)SCREEN_ADDRESS;
    uint16_t dat = 0x0F20;

    for(int i = 0; i < MAX_COLUMNS * MAX_ROWS; i++) {
        scPointer[i] = dat;
    }

    CURSOR_POSITION = 0;
    outb(REG_SCREEN_CTRL, 14);
    outb(REG_SCREEN_DATA, ((CURSOR_POSITION >>8) & 0x00FF));
    outb(REG_SCREEN_CTRL, 15);
    outb(REG_SCREEN_DATA, (CURSOR_POSITION  & 0x00FF));
}
void sc_clear_color(unsigned char bgColor, unsigned char fgColor) {
    uint16_t* scPointer = (uint16_t*)SCREEN_ADDRESS;
    uint8_t color = bgColor | fgColor;
    uint16_t dat = color << 8| 0x20;
    for(int i = 0; i < MAX_COLUMNS * MAX_ROWS; i++) {
        scPointer[i] = dat;
    }
}

void sc_kprintf(const char* buffer, ...) {
    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    sc_print_string_at_cursor("[KERNEL] ", SCR_CB_BLACK, SCR_CF_BWHITE);
    
    if(buffer == 0x00) {
        return;
    }
    for(int i = 0; buffer[i] != 0x0; i++) {
        void* value = 0x00;
        if(buffer[i] != '%') {
            sc_print_char_at_cursor(buffer[i], SCR_CB_BLACK, SCR_CF_BWHITE);
        }
        else {
            i++;
            switch (buffer[i])
            {
                case '%': 
                    sc_print_char_at_cursor('%', SCR_CB_BLACK, SCR_CF_BWHITE);
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    sc_print_char_at_cursor((char)value, SCR_CB_BLACK, SCR_CF_BWHITE);
                    break;
                
                case 'i':
                case 'd': 
                case 'u':
                    value = (void*)__builtin_va_arg(args, unsigned int);
                    sc_print_int_at_cursor((unsigned int)value, SCR_CB_BLACK, SCR_CF_BWHITE);
                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, unsigned int);
                    sc_print_hex_at_cursor((unsigned int)value, SCR_CB_BLACK, SCR_CF_BWHITE);

                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    sc_print_string_at_cursor(str, SCR_CB_BLACK, SCR_CF_BWHITE);
                    break;

                default:
                    sc_print_char_at_cursor(buffer[i], SCR_CB_BLACK, SCR_CF_BWHITE);
                    break;
            }
        }
    }

    sc_print_char_at_cursor('\n', SCR_CB_BLACK, SCR_CF_BWHITE);
    uint32_t position = CURSOR_POSITION;
    if(position+1 >= MAX_ROWS * MAX_COLUMNS) {
        sc_scroll_down();
        position = MAX_COLUMNS * (MAX_ROWS-1);
    }

}