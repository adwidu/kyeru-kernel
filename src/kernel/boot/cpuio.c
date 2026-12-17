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


#include <kernel/boot/cpuio.h>

// Pretty standard huh
// Just basic C wrappers for in and out instructions,
// Both as words and bytes
 
uint8_t b_inb(uint16_t port) {
    uint8_t result;
    __asm__ ("in %%dx, %%al" : "=a" (result) : "d" (port));
    return result;
}
void b_outb(uint16_t port, uint8_t data) {
    __asm__ ("out %%al, %%dx" : :"a" (data), "d" (port));
}

uint16_t b_inw(uint16_t port) {
    uint16_t result;
    __asm__ ("in %%dx, %%ax" : "=a" (result) : "d" (port));
    return result;
}
void b_outw(uint16_t port, uint16_t data) {
    __asm__ ("out %%ax, %%dx" : :"a" (data), "d" (port));
}
void b_io_wait() {
    b_outb(0x80, 0);  
}