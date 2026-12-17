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

#include <kernel/drivers/direct/com0/com0.h>
#include <kernel/cpuio.h>

#define COM0_PORT 0x3F8

void serial_configure_baud_rate(uint16_t divisor) {
    outb(COM0_PORT + 3, 0x80); // Enable DLAB (set baud rate divisor)
    outb(COM0_PORT + 0, divisor & 0x00FF);
    outb(COM0_PORT + 1, divisor >> 8);
}

void serial_configure_line() {
    // Bit: 0-1 = 5-8 data bits (3), Bit: 2 = stop bits (0=1, 1=2)
    // Bit: 3-4 = Parity, Bit: 5 = Break Control, Bit: 6 = DLAB
    outb(COM0_PORT + 3, 0x03); 
}


void serial_configure_fifo() {
    // Enable FIFO, clear them, with 14-byte threshold
    outb(COM0_PORT + 2, 0xC7);
}

int is_transmit_empty() {
    return inb(COM0_PORT + 5) & 0x20;
}

void com0_init() {
    outb(COM0_PORT + 1, 0x00); // Disable all interrupts
    serial_configure_baud_rate(3); // 38400 baud
    serial_configure_line();
    serial_configure_fifo();
}


void com0_send(char a) {
    while (is_transmit_empty() == 0);
    outb(COM0_PORT, a);
}