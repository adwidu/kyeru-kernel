
#include <lib/string.h>

#include <kernel/core/intHnd/intHnd.h>
#include <kernel/core/file/file.h>
#include <kernel/core/mm/kHeap/kHeap.h>

#include <kernel/drivers/direct/ps2/kbd/ps2kbd.h>
#include <kernel/drivers/direct/ps2/ps2.h>

#include <kernel/drivers/abstract/kDevice/kDevice.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>


#define PS2_RESET_DEVICE 0xFF
#define PS2_RESEND 0xFE
#define PS2_ACK 0xFA
#define PS2_SGET_CURRENT_SCANCODE 0xF0

typedef struct ps2kbdInfo { 
    uint8_t scancodeSet;

} ps2kbdInfo_t;


fileOps_t keyboardCallbacks ={ 
    .read = &ps2kbd_read,
    .write = &ps2kbd_write
};

uint8_t keyBuf[256];
uint8_t keyBufIndex = 0x00, keyBufTop = 0x00;

bool ps2kbd_init(void* device) {

    ps2_dat_write(PS2_RESET_DEVICE);
    uint16_t response = ps2_dat_read();
    response += ps2_dat_read();
    if(response != 0x1A4) {
        kLog("[PS/2] Keyboard Reset fail");
        return 0;
    }
    kLog("[PS/2] Keyboard Reset success");


    ps2kbdInfo_t* devInfo = kmalloc(sizeof(ps2kbdInfo_t));

    getScancode:
        ps2_dat_write(PS2_SGET_CURRENT_SCANCODE);
        response = ps2_dat_read();

        if (response == PS2_RESEND)
            goto getScancode;

        if(response != PS2_ACK)
            goto getScancode;

    getScancodeSet:
        ps2_dat_write(0x00);
        
        response = ps2_dat_read();

        if (response == PS2_RESEND)
            goto getScancodeSet;

        if(response != PS2_ACK)
            goto getScancode;
        response = ps2_dat_read();

    devInfo->scancodeSet = response;

    kLog("[PS/2] Keyboard scancode: 0x%x", devInfo->scancodeSet);

    ((kDevice_t*)device)->private = devInfo;

    isr_hook_call(0x21, &ps2kbd_hook);
    return 1;
}

int ps2kbd_read(void* device, size_t s, uint8_t* buf) {
    uint8_t size = keyBufIndex - keyBufTop;
    uint8_t* out = buf;
    uint8_t i = 0;
    for (; i < size && i < s; i++) {
        out[i] = keyBuf[keyBufTop + i];
    }

    keyBufTop = keyBufIndex;

    return size;
}

int ps2kbd_write(void*, size_t s, uint8_t* buf) {

    return 0x00;

}

size_t ps2kbd_hook(void*) {

    
    return 0;
}