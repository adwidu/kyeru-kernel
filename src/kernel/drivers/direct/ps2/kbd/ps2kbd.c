
#include <lib/string.h>

#include <kernel/core/int_handle/int_handle.h>

#include <kernel/drivers/direct/ps2/kbd/ps2kbd.h>
#include <kernel/drivers/direct/ps2/ps2.h>

#include <kernel/drivers/abstract/kDevice/kDevice.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>


#define PS2_RESET_DEVICE 0xFF

uint8_t keyBuf[256];
uint8_t keyBufIndex = 0x00, keyBufTop = 0x00;
bool ps2kbd_init(void*) {

    ps2_dat_write(PS2_RESET_DEVICE);
    uint16_t response = ps2_dat_read();
    response += ps2_dat_read();
    if(response != 0x1A4) {
        kLog("[PS/2] Keyboard Reset fail");
        return 0;
    }
    else
        kLog("[PS/2] Keyboard Reset success");

    isr_hook_call(0x21, &ps2kbd_hook);
    return 1;
}

size_t ps2kbd_read(void* device, void* buf, size_t s) {
    uint8_t size = keyBufIndex - keyBufTop;
    uint8_t* out = buf;
    uint8_t i = 0;
    for (; i < size && i < s; i++) {
        out[i] = keyBuf[keyBufTop + i];
    }

    keyBufTop = keyBufIndex;

    return size;
}

size_t ps2kbd_hook(void*) {
    
    keyBuf[keyBufIndex++] = ps2_dat_read();
    return 0;
}
size_t ps2kbd_write(void*, const void* buf, size_t s) {return 0x00;}
