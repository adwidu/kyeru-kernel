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

#ifndef PS2_H
#define PS2_H

bool ps2_init (void* kDevice); 
bool ps2_self_test();
void ps2_cmd_write(uint8_t);
uint8_t ps2_cmd_read();
void ps2_dat_write(uint8_t);
uint8_t ps2_dat_read();
void ps2_wait_read();
void ps2_wait_write();

void ps2_disable_devices();
#endif
