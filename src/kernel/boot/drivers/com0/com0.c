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

#include <kernel/boot/drivers/com0/com0.h>
#include <kernel/boot/cpuio.h>

#define COM0_PORT 0x3F8

void b_serial_configure_baud_rate(uint16_t divisor) {
    b_outb(COM0_PORT + 3, 0x80); // Enable DLAB (set baud rate divisor)
    b_outb(COM0_PORT + 0, divisor & 0x00FF);
    b_outb(COM0_PORT + 1, divisor >> 8);
}

void b_serial_configure_line() {
    // Bit: 0-1 = 5-8 data bits (3), Bit: 2 = stop bits (0=1, 1=2)
    // Bit: 3-4 = Parity, Bit: 5 = Break Control, Bit: 6 = DLAB
    b_outb(COM0_PORT + 3, 0x03); 
}


void b_serial_configure_fifo() {
    // Enable FIFO, clear them, with 14-byte threshold
    b_outb(COM0_PORT + 2, 0xC7);
}

int b_is_transmit_empty() {
    return b_inb(COM0_PORT + 5) & 0x20;
}

void b_com0_init() {
    b_outb(COM0_PORT + 1, 0x00); // Disable all interrupts
    b_serial_configure_baud_rate(3); // 38400 baud
    b_serial_configure_line();
    b_serial_configure_fifo();
}


void b_com0_send(char a) {
    while (b_is_transmit_empty() == 0);
    b_outb(COM0_PORT, a);
}