#define REG_SCREEN_CTRL 0x3D4
#define REG_SCREEN_DATA 0x3D5

#define SCREEN_ADDRESS (unsigned char*)0x000B8000

#define MAX_COLUMNS 80
#define MAX_ROWS 25

#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/boot/drivers/vga_text/vga_text.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/cpuio.h>

bool blockedTTYSwitch = false;
short globalCursorPos = -1;
bool sc_request_show_tty(void* hnd) {
    b_sc_kprintf("[VGA] TTY Requested!");
    tty_handle_t* handle = (tty_handle_t*)hnd;
    if(handle == 0x00 || tty_get_current_handle() == handle || blockedTTYSwitch) {
        b_sc_kprintf("[VGA] Didnt switch!");
        return false;
    }
    b_hand_to_tty();
    blockedTTYSwitch = true;
    uint8_t *screenPtr = (uint8_t*)SCREEN_ADDRESS;
    b_sc_kprintf("[VGA] switching, writing buffer to screen");

    for(uint32_t i = 0; i < 80*25; i+=2) {


        screenPtr[i+1] = handle->buf[i]>>8;
        screenPtr[i] = handle->buf[i] & 0x00FF;

    }
    b_sc_kprintf("[VGA] wrote buffer to screen");

    sc_set_cursor_pos(handle->cursorX, handle->cursorY);
    tty_set_current_handle(handle);
    blockedTTYSwitch = false;
    b_sc_kprintf("[VGA] switched!");
    return true;
}
void sc_poll_tty_buf() {
    tty_handle_t* handle = tty_get_current_handle();
    if(handle == 0x00)
        return;
    
    uint8_t *screenPtr = (uint8_t*)SCREEN_ADDRESS;

    for(int i = 0; i < MAX_COLUMNS*MAX_ROWS*2; i+=2) {
        screenPtr[i] = handle->buf[i];
        screenPtr[i+1] = handle->buf[i+1];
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
