#define REG_SCREEN_CTRL 0x3D4
#define REG_SCREEN_DATA 0x3D5


#define MAX_COLUMNS 80
#define MAX_ROWS 25

#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/cpuio.h>

bool blockedTTYSwitch = false;
short globalCursorPos = -1;
bool sc_request_show_tty(void* hnd) {
    kLog("[VGA] TTY Requested!");
    tty_handle_t* handle = (tty_handle_t*)hnd;
    if(handle == 0x00 || tty_get_current_handle() == handle || blockedTTYSwitch) {
        kLog("[VGA] Didnt switch!");
        return false;
    }
    blockedTTYSwitch = true;
    uint16_t *screenPtr = (uint16_t*)SCREEN_ADDRESS;
    kLog("[VGA] switching, writing buffer to screen");

    for(uint32_t i = 0; i < MAX_COLUMNS*MAX_ROWS; i++) {
        screenPtr[i] = handle->buf[i];
    }
    kLog("[VGA] wrote buffer to screen");

    sc_set_cursor_pos(handle->cursorX, handle->cursorY);
    tty_set_current_handle(handle);
    blockedTTYSwitch = false;
    kLog("[VGA] switched!");
    return true;
}
void sc_poll_tty_buf() {
    tty_handle_t* handle = tty_get_current_handle();
    if(handle == 0x00)
        return;
    
    uint16_t *screenPtr = (uint16_t*)SCREEN_ADDRESS;

    for(int i = 0; i < MAX_COLUMNS*MAX_ROWS; i++) {
        screenPtr[i] = handle->buf[i];
    }
    sc_set_cursor_pos(handle->cursorX, handle->cursorY);
}

void sc_set_cursor_pos(int x, int y) {
    short newPos = y*MAX_COLUMNS+x;
    if(globalCursorPos != newPos) {
        globalCursorPos = newPos;
        outb(REG_SCREEN_CTRL, 14);
        outb(REG_SCREEN_DATA, ((newPos>>8) & 0x00FF));
        outb(REG_SCREEN_CTRL, 15);
        outb(REG_SCREEN_DATA, (newPos & 0x00FF));
    }
}
