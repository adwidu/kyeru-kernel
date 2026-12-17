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

#include <kernel/boot/core/mm/vmm.h>
#include <kernel/boot/core/mm/pmm.h>
#include <kernel/boot/drivers/vgaText/vgaText.h>


/// Page Directory and Page Tables

static size_t pageDirs[1024] __attribute__((aligned(4096)));
static size_t pageTables[1024][1024] __attribute__((aligned(4096)));

void b_vmm_init() {

    b_sc_kprintf("[VMM] Page directory: %x", (size_t)pageDirs);
    b_sc_kprintf("[VMM] Page tables: %x", (size_t)pageTables);


    // High paging tables
    b_sc_kprintf("[VMM] Mapping page tables");
    for(size_t addr = (size_t)pageTables; addr < (size_t)pageTables + sizeof(pageTables); addr+=PAGE_SIZE) {
        b_vmm_map(addr,(addr - (size_t)pageTables) + PAGE_TABLE_VIRTUAL,PAGE_FLAGS_KERNEL);

    }

    b_sc_kprintf("[VMM] Mapping page directory");
    for (size_t addr = (size_t)pageDirs; addr < (size_t)pageDirs + sizeof(pageDirs); addr+=PAGE_SIZE) {
        b_vmm_map(addr,(addr - (size_t)pageDirs) + PAGE_DIRECTORY_VIRTUAL,PAGE_FLAGS_KERNEL);
    }

    b_sc_kprintf("[VMM] allocator physical address: %x", (((size_t)ALIGNED_KERNEL_VIRTUAL_END) - (size_t)ALIGNED_KERNEL_VIRTUAL_END + (((size_t)KERNEL_VIRTUAL_PHYSICAL_END + PAGE_SIZE))) & 0xFFFFF000);
    for (size_t addr = (size_t)pageDirs; addr < (size_t)pageDirs + sizeof(pageDirs); addr+=PAGE_SIZE) {
        b_vmm_map(addr,(addr - (size_t)pageDirs) + 0xFFFFF000,PAGE_FLAGS_KERNEL);
    }
}


void b_vmm_map(size_t pAddr, size_t vAddr, size_t flags) {
    size_t pdIndex = vAddr >> 22;         // Top 10 bits
    size_t ptIndex = (vAddr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    size_t* pageTable;
    if (pageDirs[pdIndex] & PAGE_PRESENT) {
        pageTable = (size_t*)(pageDirs[pdIndex] & 0xFFFFF000);
    } else {

        // Allocate new page table
        pageTable = pageTables[pdIndex]; 

        pageDirs[pdIndex] = ((size_t)pageTable) | flags | PAGE_PRESENT;
    }

    #if DEBUG_LEVEL >= 5
    b_sc_kprintf("[VMM] Writing at: 0x%x", &pageTable[ptIndex]);
    #endif
    b_pmm_alloc(pAddr);

    pageTable[ptIndex] = (pAddr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;
}


extern void __enable_paging(size_t page_directory);

void b_vmm_enable() {
    __enable_paging((size_t)&pageDirs);
}