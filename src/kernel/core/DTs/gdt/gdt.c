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

#include <kernel/core/DTs/gdt/gdt.h>

struct GDT_entry  __attribute__((aligned(16))) gdt[3];  // Create three GDT entries for null, code, and data segments

void __attribute__((cdecl)) gdt_load(void*);

void* gdt_get_addr() {
    return gdt;
}
void gdt_init() {
    gdt[0] = (struct GDT_entry){
        .limitLow = 0,
        .baseLow = 0,
        .baseMiddle = 0,
        .access = 0,
        .granularity = 0,
        .baseHigh = 0
    };

    // Code segment descriptor (base: 0, limit: 0xFFFFF, 4 GB, code, readable)
    gdt[1] = (struct GDT_entry){
       .limitLow = 0xFFFF,
        .baseLow = 0x0000,
        .baseMiddle = 0x00,
        .access = 0x9A, // Present, Ring 0, Code Segment
        .granularity = 0xCF, // 32-bit, Granularity
        .baseHigh = 0x00
    };

    // Data segment descriptor (base: 0, limit: 0xFFFFF, 4 GB, data, writable)
    gdt[2] = (struct GDT_entry){
        .limitLow = 0xFFFF,
        .baseLow = 0,
        .baseMiddle = 0,
        .access = 0x92,    // Present, ring 0, writable, not executable
        .granularity = 0xCF, // 32-bit, granularity
        .baseHigh = 0
    };

    // Set GDTR
    struct GDT_Descriptor gdtr = {sizeof(gdt) - 1, (size_t)&gdt};
    gdt_load(&gdtr);

    // Reload the data segment registers (DS, ES, FS, GS, SS)
    asm volatile(
        "mov $0x10, %ax\n"   // Data segment selector (index 2)
        "mov %ax, %ds\n"
        "mov %ax, %es\n"
        "mov %ax, %fs\n"
        "mov %ax, %gs\n"
        "mov %ax, %ss\n"
    );

    // Far jump to reload CS
    asm volatile(
        "ljmp $0x08, $.1\n"   // Long jump to code segment (index 1)
        ".1:\n"
    );
}