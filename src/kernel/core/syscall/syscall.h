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

#ifndef SYSCALL_H
#define SYSCALL_H

enum SYSCALLS {
    
    SYS_WRITE = 0,
    SYS_READ = 1,
    SYS_OPEN = 2,
    SYS_CLOSE = 3,    
    SYS_EXIT = 4,
    SYS_KILL = 5,
    SYS_YIELD 
};
void syscall_init();
size_t syscall_hook(void*);


#endif