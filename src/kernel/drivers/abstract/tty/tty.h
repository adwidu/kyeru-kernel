#ifndef TTY_H
#define TTY_H

#define TTY_BUFFER_SIZE 1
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
    size_t cursorX; 
    size_t cursorY; 
    bool bufBlocked; 
    SCREEN_COLOR currentScreenColor; 

    struct tty_handle* prev;
    struct tty_handle* next;

    uint16_t buf[2000*TTY_BUFFER_SIZE]; 
} tty_handle_t;

void* tty_get_new_handle();
void tty_set_current_handle(tty_handle_t*);
void* tty_get_current_handle();

void tty_release_handle(tty_handle_t*);

void tty_log_kprintf(bool);

void tty_print_char(tty_handle_t*, char);
void tty_print_string(tty_handle_t*, char*);
void tty_clear(tty_handle_t*);
void tty_kprintf(tty_handle_t*, char*, ...);
void tty_vkprintf(tty_handle_t*, char*, __builtin_va_list);
void kprintf(char* buffer, ...);


#endif