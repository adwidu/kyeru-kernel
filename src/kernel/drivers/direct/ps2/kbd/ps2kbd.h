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


#ifndef PS2KBD_H
#define PS2KBD_H
bool ps2kbd_init(void*);
size_t ps2kbd_read(void* device, void* b, size_t s);
int ps2kbd_write(void*, size_t, uint8_t* buf);
size_t ps2kbd_hook(void*);
void* ps2kbd_scancode_to_keycode();

#endif