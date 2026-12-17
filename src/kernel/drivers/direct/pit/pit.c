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

#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/cpuio.h>
#define Channel0Port 0x40
#define CommandPort  0x43
void pit_init(uint16_t divisor){ 
    if(divisor == 0x0000)
        divisor = 0x0F00;

    
    outb(CommandPort, 0x36);      // channel 0, lobyte/hibyte, square wave
    outb(Channel0Port, divisor & 0xFF);
    outb(Channel0Port, divisor >> 8);

}