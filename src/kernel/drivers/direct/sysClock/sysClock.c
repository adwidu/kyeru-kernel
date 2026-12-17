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

#include <kernel/drivers/direct/sysClock/sysClock.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/core/intHnd/intHnd.h>

#include <kernel/core/mm/kHeap/kHeap.h>
#include <lib/string.h>
#include <kernel/cpuio.h>

#define NMI_MASK 1<<7
systemDate_t* sysClock;
char* timeString;
void sysclock_init() {

    kLog("[SYSCLOCK] initializing");

    sysClock = kmalloc(sizeof(systemDate_t) + 0x21);
    timeString = (void*)sysClock + sizeof(systemDate_t);
    timeString = "dd/MM/yyyy hh:mm:ss";

    // Init thingy
    outb(0x70, 0x8B);
    unsigned char prev = cmos_read();
    
    outb(0x70, 0x8B);
    outb(0x71, prev | 0x40);
    
    outb(0x70, 0x0C);
    inb(0x71);	
    // Set 1 hz rate

    outb(0x70, 0x8A);		// set index to register A, disable NMI
    prev=inb(0x71);	// get initial value of register A
    outb(0x70, 0x8A);		// reset index to A
    outb(0x71, (prev & 0xF0) | 0x0F); //write only our rate to A. Note, rate is the bottom 4 bits.


    isr_hook_call(0x28, &read_cmos_time);
}

size_t read_cmos_time(void* irqDat) {

    cmos_select(0x0A);
    while(cmos_read() & 0x80) {
        cmos_select(0x0A);
    }



    sysClock->flags = 0;

    cmos_select(0x0B);  
    sysClock->flags = cmos_read();
    cmos_select(0x00);
    sysClock->second = cmos_read();
    cmos_select(0x02);
    sysClock->minute = cmos_read();
    cmos_select(0x04);
    sysClock->hour = cmos_read();
    if(!(sysClock->flags & SYSCLOCK_24H_MODE)) {
        _Bool isPM = sysClock->hour & 0x80;
        sysClock->hour & 0b01111111;
        if(sysClock->hour == 12) {
            sysClock->hour = 0;
        }
        sysClock->hour = sysClock->hour + isPM * 12;
    }
    cmos_select(0x07);
    sysClock->day = cmos_read();
    cmos_select(0x08);
    sysClock->month = cmos_read();
    cmos_select(0x09);
    sysClock->year = cmos_read();
    cmos_select(0x32);
    sysClock->century = cmos_read();


    if(!(sysClock->flags & SYSCLOCK_BINARY_MODE)) {
        uint8_t* dat = (uint8_t*)sysClock;
        for(int i = 0; i < sizeof(systemDate_t) - 1; i++) {
            dat[i] = bcd_to_bin(dat[i]);
        }
    }

    
    sysClock->weekday = (sysClock->day + 13*(sysClock->month + 1)/5 + sysClock->year + sysClock->year/4 + sysClock->century/4 + 5*sysClock->century) % 7;
    
    // Reenable IRQ 8
    outb(0x70, 0x0C);	// select register C
    inb(0x71);	// read and throw away
    return 0;
}


void cmos_select(uint8_t reg) {
    outb(0x70, NMI_MASK | reg & 0b01111111);
    io_wait();
}
void cmos_write(uint8_t val) {
    outb(0x71, val);
    io_wait();
}
uint8_t cmos_read() {
    uint32_t val = inb(0x71);
    io_wait();
    return val;
}
uint32_t bcd_to_bin(uint32_t val) {
    return ((val / 16) * 10 + (val % 16));
}

void int_as_str(uint8_t toPrint, char* buffer) {
    buffer[0] = 0x00;
    buffer[1] = 0x00;
    int index =0;
    do {
        buffer[index++] = (toPrint % 10) + '0';
        toPrint /= 10;
    } while (toPrint > 0);

    for (int i = 0; i < index / 2; i++) {
        char temp = buffer[i];
        buffer[i] = buffer[index - 1 - i];
        buffer[index - 1 - i] = temp;
    } 
    if(buffer[1] == 0x00) {
        buffer[1] = buffer[0];
        buffer[0] = '0';
    }
    
}
systemDate_t* get_sysclock() {
    return sysClock;
}
