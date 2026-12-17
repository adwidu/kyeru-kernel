/*
 * SPDX-FileCopyrightText: 2026 Adwidu
 * SPDX-License-Identifier: GPL-2.0-only
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, version 2 of the License.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <https://www.gnu.org/licenses/>.
 */


#include <lib/string.h>

#include <kernel/core/intHnd/intHnd.h>
#include <kernel/core/file/file.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/cpuio.h> 

#include <kernel/drivers/direct/ps2/kbd/ps2kbd.h>
#include <kernel/drivers/direct/ps2/ps2.h>

#include <kernel/core/deviceRecon/kDevice/kDevice.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>


#define PS2_RESET_DEVICE 0xFF
#define PS2_RESEND 0xFE
#define PS2_ACK 0xFA
#define PS2_SGET_CURRENT_SCANCODE 0xF0

#define PS2_STATUS_OUTPUT_FULL (1 << 0)
#define PS2_DAT 0x60
#define PS2_CMD 0x64
typedef struct ps2kbdInfo { 
    uint8_t scancodeSet;

} ps2kbdInfo_t;

ps2kbdInfo_t* kbdInfo; 

uint8_t keyBuf[8];

bool ps2kbd_init(void* device) {

    ps2_dat_write(PS2_RESET_DEVICE);
    uint16_t response = ps2_dat_read();
    response += ps2_dat_read();
    if(response != 0x1A4) {
        kLog("[PS/2] Keyboard Reset fail");
        return 0;
    }
    kLog("[PS/2] Keyboard Reset success");


    kbdInfo = kmalloc(sizeof(ps2kbdInfo_t));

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

    kbdInfo->scancodeSet = response;

    kLog("[PS/2] Keyboard scancode: 0x%x", kbdInfo->scancodeSet);

    ((kDevice_t*)device)->private = kbdInfo;

    while (inb(PS2_CMD) & PS2_STATUS_OUTPUT_FULL) {
        inb(PS2_DAT);
    }
    
    isr_hook_call(0x21, &ps2kbd_hook);
    return 1;
}
size_t ps2kbd_read(void* device, void* b, size_t s) {
 
    uint8_t* buf = b;
    uint8_t* out = buf;
    uint8_t i = 0;
    for (; i < 8 && i < s; i++) {
        out[i] = keyBuf[i];
    }


    return s;
}

int ps2kbd_write(void*, size_t s, uint8_t* buf) {

    return 0x00;

}

size_t ps2kbd_hook(void* irqDat) {
    uint8_t i = 0;
    while (inb(PS2_CMD) & PS2_STATUS_OUTPUT_FULL) {
        
        keyBuf[i++] = inb(PS2_DAT);
    }
    ps2kbd_scancode_to_keycode();
    
    return 0;
}
void* ps2kbd_scancode_to_keycode() {
    /*kLog("[PS2] Scancode -> Keycode : set %i ", kbdInfo->scancodeSet);
    a* keyCode = kmalloc(sizeof(kbd))
    switch(kbdInfo->scancodeSet) {

        case 1:

        break;

        case 2: 
            
            for(int i = 0; i < 8; i++) {
                switch(keyBuf[0]) {
                    case 0xF0:
                        break;
                }
            }
        break;

        case 3:
        
        break;

    }*/
}