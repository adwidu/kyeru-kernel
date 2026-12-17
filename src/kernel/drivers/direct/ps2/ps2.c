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

#include <kernel/drivers/direct/ps2/ps2.h>
#include <kernel/drivers/direct/ps2/kbd/ps2kbd.h>
#include <kernel/drivers/direct/ps2/aux/ps2aux.h>

#include <kernel/core/intHnd/intHnd.h>

#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>

#include <kernel/core/deviceRecon/kDevice/kDevice.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/cpuio.h>

#define PS2_CMD 0x64
#define PS2_DAT 0x60

#define PS2_DISABLE_FIRST_PORT 0xAD
#define PS2_DISABLE_SECOND_PORT 0xA7

#define PS2_ENABLE_FIRST_PORT 0xAE
#define PS2_ENABLE_SECOND_PORT 0xA8

#define PS2_READ_CONFIG_BYTE 0x20
#define PS2_SET_CONFIG_BYTE 0x60

#define PS2_SELF_TEST 0xAA
#define PS2_SELF_TEST_PASSED 0x55

#define PS2_P1_SELF_TEST 0xAB
#define PS2_P2_SELF_TEST 0xA9

#define PS2_STATUS_OUTPUT_FULL (1 << 0)
#define PS2_STATUS_INPUT_FULL  (1 << 1)



bool ps2_init (void* kDevice) {

    bool dualChannelController = false;
    ps2_disable_devices();

    // Flush buffer
    while (inb(PS2_CMD) & PS2_STATUS_OUTPUT_FULL) {
        inb(PS2_DAT);
    }

    // Setup
    ps2_cmd_write(PS2_READ_CONFIG_BYTE);
    uint8_t ps2ControllerConfig = ps2_dat_read();

    // Disable IRQ1 and
    // Disable PS2 translation
    ps2ControllerConfig &= ~((1<<6) | (1<<4) | 3);



    ps2_cmd_write(PS2_SET_CONFIG_BYTE);
    ps2_dat_write(ps2ControllerConfig);

    
    // Self test
    if(!ps2_self_test()) {
        kLog("[PS/2] Controller self test FAILED");
        return 0;
    }

    // Rewrite config
    ps2_cmd_write(PS2_SET_CONFIG_BYTE);
    ps2_dat_write(ps2ControllerConfig);

    // Verify second port
    ps2_cmd_write(PS2_ENABLE_SECOND_PORT);
    ps2_cmd_write(PS2_READ_CONFIG_BYTE);
    ps2ControllerConfig = ps2_dat_read();
    dualChannelController = !(ps2ControllerConfig & (1<<5));

    if(dualChannelController) {
        ps2_cmd_write(PS2_DISABLE_SECOND_PORT);
    
        ps2_cmd_write(PS2_READ_CONFIG_BYTE);
        ps2ControllerConfig = ps2_dat_read();
        ps2ControllerConfig &= ~((1<<5) | (1));

        ps2_cmd_write(PS2_SET_CONFIG_BYTE);
        ps2_dat_write(ps2ControllerConfig);
    }

    // Self test port 1
    ps2_cmd_write(PS2_P1_SELF_TEST);
    uint8_t selftestResult = ps2_dat_read();
    if(selftestResult == 0x00) {
        kDevice_t* ps2Port1Dev = kmalloc(sizeof(kDevice_t));
        ps2Port1Dev->name = "PS/2 Keyboard";
        ps2Port1Dev->init = &ps2kbd_init;
        ps2Port1Dev->read = &ps2kbd_read;
        ps2Port1Dev->type = KDEVICE_TYPE_INPUT;

        kDevice_register(ps2Port1Dev);
        ps2_cmd_write(PS2_ENABLE_FIRST_PORT);
        
        ps2_cmd_write(PS2_READ_CONFIG_BYTE);
        ps2ControllerConfig = ps2_dat_read();
        ps2ControllerConfig |= 1;

        ps2_cmd_write(PS2_SET_CONFIG_BYTE);
        ps2_dat_write(ps2ControllerConfig);
    }

    // Self test port 2
    if(dualChannelController) {
        ps2_cmd_write(PS2_P2_SELF_TEST);
        uint8_t selftestResult = ps2_dat_read();
        if(selftestResult == 0x00) {
            kDevice_t* ps2Port2Dev = kmalloc(sizeof(kDevice_t));
            ps2Port2Dev->name = "PS/2 Device";
            ps2Port2Dev->init = &ps2aux_init;
            ps2Port2Dev->type = KDEVICE_TYPE_INPUT;

            kDevice_register(ps2Port2Dev);
            ps2_cmd_write(PS2_ENABLE_SECOND_PORT);

            ps2_cmd_write(PS2_READ_CONFIG_BYTE);
            ps2ControllerConfig = ps2_dat_read();
            ps2ControllerConfig |= 1<<5;

            ps2_cmd_write(PS2_SET_CONFIG_BYTE);
            ps2_dat_write(ps2ControllerConfig);
        }
    }

    

    return 1;
}   

bool ps2_self_test() {
    ps2_cmd_write(PS2_SELF_TEST);
    return (ps2_dat_read() == PS2_SELF_TEST_PASSED);
}
void ps2_cmd_write(uint8_t d) {
    ps2_wait_write();
    outb(PS2_CMD,d);
    io_wait();
}

uint8_t ps2_cmd_read() {
    ps2_wait_read();
    return inb(PS2_CMD);
}
void ps2_dat_write(uint8_t d) {
    ps2_wait_write();
    outb(PS2_DAT,d);
}

uint8_t ps2_dat_read() {
    ps2_wait_read();
    return inb(PS2_DAT);
}
void ps2_disable_devices() {

    ps2_cmd_write(PS2_DISABLE_FIRST_PORT);
    ps2_cmd_write(PS2_DISABLE_SECOND_PORT);

}

void ps2_wait_write() {
    while (inb(PS2_CMD) & PS2_STATUS_INPUT_FULL);
}
void ps2_wait_read() {
    while (!(inb(PS2_CMD) & PS2_STATUS_OUTPUT_FULL));
}