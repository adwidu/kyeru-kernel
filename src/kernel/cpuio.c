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

#include <kernel/cpuio.h>

uint8_t inb(uint16_t port) {
    unsigned char result;
    __asm__ ("in %%dx, %%al" : "=a" (result) : "d" (port));
    return result;
}
void outb(uint16_t port, uint8_t data) {
    __asm__ ("out %%al, %%dx" : :"a" (data), "d" (port));
}

uint16_t inw(uint16_t port) {
    unsigned short result;
    __asm__ ("in %%dx, %%ax" : "=a" (result) : "d" (port));
    return result;
}
void outw(uint16_t port, uint16_t data) {
    __asm__ ("out %%ax, %%dx" : :"a" (data), "d" (port));
}

uint32_t ind(uint16_t port) {
    uint32_t result;
    __asm__ ("in %%dx, %%eax" : "=a" (result) : "d" (port));
    return result;
}
void outd(uint16_t port, uint32_t data) {
    __asm__ ("out %%eax, %%dx" : :"a" (data), "d" (port));
}
void io_wait() {
    outb(0x80, 0);  
}