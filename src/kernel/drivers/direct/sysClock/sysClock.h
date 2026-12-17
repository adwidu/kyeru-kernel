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

#ifndef SYSCLOCK_H
#define SYSCLOCK_H

#define SYSCLOCK_24H_MODE 0x02
#define SYSCLOCK_BINARY_MODE 0x04

void sysclock_init();

void cmos_select(uint8_t reg);
uint8_t cmos_read();
void cmos_select(uint8_t reg);

uint32_t bcd_to_bin(uint32_t val);

size_t read_cmos_time(void*);

typedef struct systemDate {
    uint8_t second;
    uint8_t minute;
    uint8_t hour;
    uint8_t day;
    uint8_t weekday;  
    uint8_t month;
    uint8_t year;
    uint8_t century;
    uint8_t flags;
} systemDate_t;
systemDate_t* get_sysclock();

#endif