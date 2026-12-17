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

#include <kernel/boot/core/meminit.h>
#include <kernel/boot/core/mm/pmm.h>
#include <kernel/boot/core/mm/vmm.h>

#include <kernel/boot/drivers/vgaText/vgaText.h>

typedef struct mmu_memblk_t { 
    size_t address;
    size_t length;
    size_t type;
}__attribute__((packed)) mmu_memblk_t;


mmu_memblk_t largestUsableMemBlock = {0,0,0};
void* b_mmu_get_memsize(multiboot_info_t* mbd) {
    if(largestUsableMemBlock.address != 0x00 || largestUsableMemBlock.length != 0x00) 
        return (void*)largestUsableMemBlock.length;
    
    // Memory map by GRUB
    size_t mmapEnd = mbd->mmap_addr + mbd->mmap_length;
    multiboot_memory_map_t* mmapEntry = (void*)mbd->mmap_addr;

    size_t memEntry = 0;
    size_t usableMemEntry = 0;
    size_t memSize=0;

    // Look for the largest memory block
    #if DEBUG_LEVEL >= 1
    b_sc_kprintf("Looking for the largest available memory block...");
    #endif
    while((size_t)mmapEntry < mmapEnd) {

        
        #if DEBUG_LEVEL >= 1
        b_sc_kprintf("MemBlock: Len: 0x%x%x, Addr: 0x%x%x Type: %i", mmapEntry->len_high, mmapEntry->len_low, mmapEntry->addr_high, mmapEntry->addr_low, mmapEntry->type);
        #endif
        // If current block usable block is larger than selected, select it.
        if(mmapEntry->type == MULTIBOOT_MEMORY_AVAILABLE) {
            
            if(mmapEntry->len_low >= largestUsableMemBlock.length) {
                largestUsableMemBlock.length = mmapEntry->len_low;
                largestUsableMemBlock.address = mmapEntry->addr_low;
                largestUsableMemBlock.type = mmapEntry->type;
            }
            
        }

        // Move to the next entry
        mmapEntry = (multiboot_memory_map_t*)((size_t)mmapEntry + mmapEntry->size + sizeof(mmapEntry->size));
        memEntry++;   
        
    }
    return (void*)largestUsableMemBlock.length;
}


void* b_mmu_init(multiboot_info_t* mbd) {


    b_mmu_get_memsize(mbd);

    b_sc_kprintf("Creating PMM bitmap...");
    
    size_t bitmapAddr = (largestUsableMemBlock.address + PAGE_SIZE) & 0xFFFFF000; // Start at the first page after the kernel
    if(bitmapAddr < ((size_t)KERNEL_VIRTUAL_PHYSICAL_END + PAGE_SIZE & 0xFFFFF000)) {
        bitmapAddr = ((size_t)KERNEL_VIRTUAL_PHYSICAL_END + PAGE_SIZE & 0xFFFFF000);
    }

    b_sc_kprintf("Initializing PMM bitmap...");
    b_pmm_init((void*)bitmapAddr, largestUsableMemBlock.length, largestUsableMemBlock.address);
    b_vmm_init();

    // Identity map kernel
    b_sc_kprintf("Identity mapping PMM");
    for(size_t addr = (size_t)bitmapAddr; addr < ((size_t)bitmapAddr + (PAGE_SIZE * ((mbd->mem_upper / PAGE_SIZE) / 8))); addr += PAGE_SIZE) {
        b_vmm_map(addr,addr,PAGE_FLAGS_KERNEL);
    }
    
    // Debug prints
    b_sc_kprintf("kernel: 0x%x to 0x%x (Size: 0x%x)", (size_t)KERNEL_VIRTUAL_START, (size_t)KERNEL_VIRTUAL_END, (size_t)KERNEL_VIRTUAL_END - (size_t)KERNEL_VIRTUAL_START);
    b_sc_kprintf("kernel physical position: 0x%x to 0x%x", (size_t)KERNEL_VIRTUAL_PHYSICAL_START, (size_t)KERNEL_VIRTUAL_PHYSICAL_END);
    b_sc_kprintf("kernel physical size: %x", (size_t)KERNEL_VIRTUAL_PHYSICAL_END - (size_t)KERNEL_VIRTUAL_PHYSICAL_START);

    b_sc_kprintf("Bitmap head: %x", (size_t)bitmapAddr);

    // Identity map kernel
    b_sc_kprintf("Identity mapping kernel");
    for(size_t addr = (size_t)KERNEL_PHYSICAL_START; addr < ((size_t)KERNEL_VIRTUAL_PHYSICAL_END + PAGE_SIZE & 0xFFFFF000); addr += PAGE_SIZE) {
        b_vmm_map(addr,addr,PAGE_FLAGS_KERNEL);
    }

    // Map higher half kernel
    b_sc_kprintf("Mapping Higher half kernel");
    for(size_t addr = ((size_t)KERNEL_VIRTUAL_PHYSICAL_START & 0xFFFFF000); addr < ((((size_t)KERNEL_VIRTUAL_PHYSICAL_END)+PAGE_SIZE) & 0xFFFFF000); addr += PAGE_SIZE)
    {
        b_vmm_map(addr, (addr+(size_t)KERNEL_VIRTUAL_START-((size_t)KERNEL_VIRTUAL_PHYSICAL_START & 0xFFFFF000)), PAGE_FLAGS_KERNEL);
    }


    // Map vga output memory
    b_sc_kprintf("Mapping VGA text memory");
    for (size_t addr = 0xB8000; addr < (((0xB8000 + MAX_COLUMNS * MAX_ROWS * 2) + PAGE_SIZE - 1) & 0xFFFFF000); addr += PAGE_SIZE) {
        b_vmm_map(addr, addr, PAGE_FLAGS_KERNEL);
    }

    

    // Map memory for the allocator
    b_sc_kprintf("Mapping allocator memory");
    b_vmm_enable();
    return (void*)bitmapAddr;
 
}