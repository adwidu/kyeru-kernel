#ifndef TTY_H
#define TTY_H

typedef struct terminalState {
    size_t x;
    size_t y;
    size_t width;
    size_t height;
    uint8_t color;
    void* OutputBackend;
    void* InputBackend;

} terminalState_t;

void tty_hook_stdio(void*, void*);

bool tty_init (void*);
int tty_read(void*, size_t, uint8_t*);
int tty_write(void*, size_t, uint8_t*);
void tty_set_backend(void*, void*);
bool tty_has_input(void* file);
#endif