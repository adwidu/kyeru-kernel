#ifndef TTY_H
#define TTY_H

typedef enum SCREEN_COLOR {
    SCR_C_BLACK = 0x00,
    SCR_C_BLUE = 0x01,
    SCR_C_GREEN = 0x02,
    SCR_C_CYAN = 0x03,
    SCR_C_RED = 0x04,
    SCR_C_MAGENTA = 0x05,
    SCR_C_BROWN = 0x06,
    SCR_C_WHITE = 0x07,
    SCR_C_GRAY = 0x08,
    SCR_C_LBLUE = 0x09,
    SCR_C_LGREEN = 0x0A,
    SCR_C_LCYAN = 0x0B,
    SCR_C_LRED = 0x0C,
    SCR_C_LMAGENTA = 0x0D,
    SCR_C_YELLOW = 0x0E,
    SCR_C_BWHITE = 0x0F
}SCREEN_COLOR;


typedef struct tty_handle {
    struct tty_handle* prev;
    struct tty_handle* next;
    bool buf_blocked;
    SCREEN_COLOR current_screen_color;
    uint8_t cursor_x;
    uint8_t cursor_y;
    uint32_t scroll_offset;
    uint16_t buf[80*25*2]; // 2 pages of buffer
} tty_handle_t;

void* tty_get_new_handle();
void tty_set_current_handle(void* handle);
void* tty_get_current_handle();

void tty_release_handle(void* handle);
void tty_print_char(tty_handle_t* ttyHandle, char toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor);
void tty_print_string(tty_handle_t* ttyHandle, char* string, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor);
void tty_print_int(tty_handle_t* tty_current_handle, uint32_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor);
void tty_print_hex(tty_handle_t* ttyHandle, uint32_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor);
void tty_print_bin(tty_handle_t* ttyHandle, uint8_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor);
void tty_print_int_bin(tty_handle_t* ttyHandle, uint32_t toPrint, uint32_t positionX, uint32_t positionY, SCREEN_COLOR bgColor, SCREEN_COLOR fgColor);
void tty_clear(tty_handle_t* ttyHandle);
void tty_clear_color(tty_handle_t* ttyHandle, unsigned char bgColor, unsigned char fgColor);
void tty_kprintf(tty_handle_t* handle, char* buffer, ...);
void kprintf(const char* buffer, ...);
#endif
