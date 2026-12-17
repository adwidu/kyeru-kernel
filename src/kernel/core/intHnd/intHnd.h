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

#ifndef GENERIC_INTERRUPT_HANDLER_H
#define GENERIC_INTERRUPT_HANDLER_H

typedef struct interruptData {
    size_t edi;
    size_t esi;
    size_t esp_dummy;
    size_t ebp;
    size_t ebx;
    size_t edx;
    size_t ecx;
    size_t eax;
    size_t int_no;
    size_t err;
    size_t eip; 
    size_t cs;
    size_t eflags;
}__attribute__((packed)) interruptData_t;

typedef size_t(*isr_handle_call)(void*);
void isr_hook_call(uint8_t, isr_handle_call);

void isr_init_call_hook_array();
size_t isr_hnd(interruptData_t*);
size_t isr_except_hnd(interruptData_t*);
void isr_except(size_t code, char* errorString);
#endif