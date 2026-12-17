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

#ifndef TTY_H
#define TTY_H

typedef struct terminalState {
    size_t x;
    size_t y;
    size_t width;
    size_t height;
    uint8_t color;
    void* OutputBackend;
    void* InputBackend;

} terminalState_t;

void tty_hook_stdio(void*, void*);

bool tty_init (void*);
int tty_read(void*, size_t, uint8_t*);
int tty_write(void*, size_t, uint8_t*);
void tty_set_backend(void*, void*);
bool tty_has_input(void* file);
#endif