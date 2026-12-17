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

#ifndef IDT_H
#define IDT_H

// Struct for IDT entry
struct IDT_entry {
    uint16_t base_low;  // Lower 16 bits of handler function address
    uint16_t sel;      // Kernel segment selector
    uint8_t always0;   // Must always be zero
    uint8_t flags;     // Flags for entry (present, privilege level, type)
    uint16_t base_high;  // Upper 16 bits of handler function address
} __attribute__((packed));

struct IDT_descriptor {
    uint16_t limit;   
    struct IDT_entry* base;    
} __attribute__((packed));

#define IDT_PRESENT_BIT 0x80
#define IDT_RING0 0x00
#define IDT_RING3 0x60
#define IDT_INT_GATE 0x0E
#define IDT_TRAP_GATE 0x0F
#define IDT_SIZE 0x08

typedef enum IDT_FLAGS
{
    IDT_FLAG_GATE_TASK                   = 0x5,
    IDT_FLAG_GATE_16BIT_INT         = 0x6,
    IDT_FLAG_GATE_16BIT_TRAP      = 0x7,
    IDT_FLAG_GATE_32BIT_INT         = 0xE,
    IDT_FLAG_GATE_32BIT_TRAP      = 0xF,

    IDT_FLAG_RING0                          = (0 << 5),
    IDT_FLAG_RING1                          = (1 << 5),
    IDT_FLAG_RING2                          = (2 << 5),
    IDT_FLAG_RING3                          = (3 << 5),

    IDT_FLAG_PRESENT                      = 0x80,

} IDT_FLAGS_t;

void* idt_get_addr();
void idt_init();

void idt_disable_gate(int);
void idt_enable_gate(int);
void idt_set_gate(int, size_t, uint16_t, uint8_t);
#endif