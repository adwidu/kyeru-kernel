#define REG_SCREEN_CTRL 0x3D4
#define REG_SCREEN_DATA 0x3D5


#define MAX_COLUMNS 80
#define MAX_ROWS 25

#include <kernel/drivers/abstract/kDevice/kDevice.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/cpuio.h>

bool vga_init(void* device) {
    kLog("Initializing VGA");
    kDevice_t* dev = device;
    terminalState_t* vgaState = kmalloc(sizeof(terminalState_t));
    dev->private = vgaState;
    vgaState->width = MAX_COLUMNS;
    vgaState->height = MAX_ROWS;
    uint16_t *screenPtr = (uint16_t*)SCREEN_ADDRESS;

    for(uint32_t i = 0; i < MAX_COLUMNS*MAX_ROWS; i++) {
        screenPtr[i] = 0x0720;
    }

}
size_t vga_read(void* device, void* buf, size_t size) {
    terminalState_t* ttyState = buf;
    kDevice_t* dev = device;
    terminalState_t* vgaState = buf;

    ttyState->width = MAX_COLUMNS;
    ttyState->height = MAX_ROWS;
}
size_t vga_write(void* device, const void* buf, size_t size) {

    kDevice_t* dev = device;
    terminalState_t* vgaState = dev->private;

    const uint8_t* buffer = buf;
    uint16_t *screenPtr = (uint16_t*)SCREEN_ADDRESS;
    size_t curX = vgaState->x;
    for(uint32_t i = 0; i < size; i++) {
        switch(buffer[i])
        {
            case '\n':
                vgaState->x=0;
                vgaState->y++;
            break;
            case '\0':
                i= size;
                continue;
            break;
            default:
                screenPtr[i+(vgaState->y*MAX_COLUMNS+curX)] = 0x0F00 | buffer[i];
                vgaState->x++;
                if(vgaState->x > vgaState->width) {
                    vgaState->y += vgaState->x / vgaState->width;
                    vgaState->x %= vgaState->width;
                }
            break;
        }
    }
}
size_t vga_control(void* kDevice, size_t ops, void* args) {
    kDevice_t* device = kDevice;
    terminalState_t* state = args;
    
    switch (ops) {
        case 0:
            vga_set_cursor(kDevice, state->x, state->y);
            return 0;
            break;
        case 1: 
            vga_sync_terminal(kDevice,state);
        default:
            return 0xFFFFFFFF;
        break;
    }
}

void vga_set_cursor(void* dev, size_t x, size_t y) {
    kDevice_t* device = dev;
    terminalState_t* vgaState = device->private;
    vgaState->x = x;
    vgaState->y = y;

    short newPos = y*MAX_COLUMNS+x;
    outb(REG_SCREEN_CTRL, 14);
    outb(REG_SCREEN_DATA, ((newPos>>8) & 0x00FF));
    outb(REG_SCREEN_CTRL, 15);
    outb(REG_SCREEN_DATA, (newPos & 0x00FF));
}

void vga_sync_terminal(void* kDevice, void* termState) {
    kDevice_t* device = kDevice;
    terminalState_t* vgaState = device->private;
    terminalState_t* ttyState = termState;
    ttyState->x = vgaState->x;
    ttyState->y = vgaState->y;
}

/*

bool blockedTTYSwitch = false;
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
}*/