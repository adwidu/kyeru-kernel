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

#ifndef VGA_TEXT_H
#define VGA_TEXT_H

bool vga_init(void*);
size_t vga_read(void*, void*, size_t);
size_t vga_write(void*, const void*, size_t);
size_t vga_control(void*, size_t, void*);
void vga_set_cursor(void*, size_t x, size_t y);
void vga_sync_terminal(void*,void*);
#endif