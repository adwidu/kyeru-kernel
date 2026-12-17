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

#include <kernel/core/mm/vmm.h>
#include <kernel/boot/core/mm/vmm.h>
#include <kernel/core/mm/pmm.h>
#include <kernel/boot/drivers/vgaText/vgaText.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <lib/string.h>


#define page_dir ((size_t*)PAGE_DIRECTORY_VIRTUAL)
#define page_tab ((size_t**)PAGE_TABLE_VIRTUAL)

void vmm_mmmigrate(void* bitmap, size_t memsize, size_t basePhAddr) {
    b_sc_kprintf("[VMM] Starting migration");
    b_sc_kprintf("[VMM] PMM at %x", bitmap);

    
    size_t bitmap_size = (memsize / PAGE_SIZE) / 8;
    pmm_init(((void*)PAGE_TABLE_VIRTUAL - (PAGE_SIZE * bitmap_size)), memsize, basePhAddr);
    for(uint32_t i = 0; i < bitmap_size; i++) {
        #if DEBUG_LEVEL >= 4
        b_sc_kprintf("[VMM] Mapping 0x%x to 0x%x", (size_t)bitmap+(PAGE_SIZE*i), PAGE_TABLE_VIRTUAL - (PAGE_SIZE * bitmap_size) + (PAGE_SIZE * i));
        #endif
        vmm_map_no_alloc((size_t)bitmap+(PAGE_SIZE*i), PAGE_TABLE_VIRTUAL - (PAGE_SIZE * bitmap_size) + (PAGE_SIZE * i), PAGE_FLAGS_KERNEL);
    }
    pmm_update_from_vmm();
}

void vmm_map(size_t phys_addr, size_t virt_addr, size_t flags) {
    size_t pd_index = virt_addr >> 22;  
    size_t pt_index = (virt_addr >> 12) & 0x3FF; 

    // Get the page table address from the page directory
    size_t* page_table;
    if (page_dir[pd_index] & PAGE_PRESENT) {
        page_table = (size_t*)(page_dir[pd_index] & 0xFFFFF000);
    } else {
        page_table = ((size_t*)((size_t)page_tab[pd_index] & 0xFFFFF000));

        page_dir[pd_index] = ((size_t)page_table) | flags | PAGE_PRESENT;
    }

    page_table[pt_index] = (phys_addr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;


    #if DEBUG_LEVEL >= 4
    kLog("[VMM] Writing at: 0x%x", &page_table[pt_index]);
    #endif
    pmm_alloc(phys_addr);

}

void vmm_map_no_alloc(size_t phys_addr, size_t virt_addr, size_t flags) {
    size_t pd_index = virt_addr >> 22;  
    size_t pt_index = (virt_addr >> 12) & 0x3FF; 

    // Get the page table address from the page directory
    size_t* page_table;
    if (page_dir[pd_index] & PAGE_PRESENT) {
        page_table = (size_t*)(page_dir[pd_index] & 0xFFFFF000);
    } else {
        page_table = ((size_t*)((size_t)page_tab[pd_index] & 0xFFFFF000));

        page_dir[pd_index] = ((size_t)page_table) | flags | PAGE_PRESENT;
    }

    page_table[pt_index] = (phys_addr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;


    #if DEBUG_LEVEL >= 4
    kLog("[VMM] Writing at: 0x%x", &page_table[pt_index]);
    #endif

}

void vmm_free(size_t virt_addr) {
    size_t pd_index = virt_addr >> 22;  
    size_t pt_index = (virt_addr >> 12) & 0x3FF; 

    // Get the page table address from the page directory
    size_t* page_table;
    if (page_dir[pd_index] & PAGE_PRESENT) {
        page_table = (size_t*)(page_dir[pd_index] & 0xFFFFF000);
    } else {
        page_table = (size_t*)page_tab[pd_index];

        page_dir[pd_index] = ((size_t)page_table);
    }
    size_t phys_addr = page_table[pt_index];
    page_table[pt_index] = 0;
    
    
    #if DEBUG_LEVEL >= 4
    kLog("[VMM] Writing at: 0x%x", &page_table[pt_index]);
    #endif
    pmm_free(phys_addr);

}
void vmm_free_no_dealloc(size_t virt_addr) {
    size_t pd_index = virt_addr >> 22;  
    size_t pt_index = (virt_addr >> 12) & 0x3FF; 

    // Get the page table address from the page directory
    size_t* page_table;
    if (page_dir[pd_index] & PAGE_PRESENT) {
        page_table = (size_t*)(page_dir[pd_index] & 0xFFFFF000);
    } else {
        page_table = (size_t*)page_tab[pd_index];

        page_dir[pd_index] = ((size_t)page_table);
    }
    size_t phys_addr = page_table[pt_index];
    page_table[pt_index] = 0;
    
    
    #if DEBUG_LEVEL >= 4
    kLog("[VMM] Writing at: 0x%x", &page_table[pt_index]);
    #endif

}

size_t vmm_get_free(size_t startPoint) {
    size_t currentVirtualAddr = startPoint;
    currentVirtualAddr += PAGE_SIZE;

    size_t pdi = currentVirtualAddr >> 22;
    size_t pti = (currentVirtualAddr >> 12) & 0x3FF;

    size_t* pageDirectory = (size_t*)PAGE_DIRECTORY_VIRTUAL;
    size_t* pageTable = (size_t*)(PAGE_TABLE_VIRTUAL + (pdi << 12));


    while(currentVirtualAddr < 0xFFFFFFFF && 
        (pageDirectory[pdi] & PAGE_PRESENT) &&
        (pageTable[pti]) & PAGE_PRESENT)
    {
        currentVirtualAddr += PAGE_SIZE;

        pdi = currentVirtualAddr >> 22;
        pti = (currentVirtualAddr >> 12) & 0x3FF;

        pageDirectory = (size_t*)PAGE_DIRECTORY_VIRTUAL;
        pageTable = (size_t*)(PAGE_TABLE_VIRTUAL + (pdi << 12));
    }
    if(currentVirtualAddr == 0xFFFFFFFF || currentVirtualAddr < startPoint) {
        return 0;
    }
    return currentVirtualAddr;
}

void* vmm_mapAlloc(size_t pAddr, size_t min_vAddr, size_t flags) {
 
    size_t vPage = vmm_get_free(min_vAddr);
    vmm_map(pAddr, vPage, flags);
 
    return (void*)vPage;
}  

void* vmm_alloc(size_t min_vAddr, size_t flags) {
    size_t vPage = vmm_get_free(min_vAddr);
    size_t pPage = pmm_get_free(0x00);

    vmm_map(pPage, vPage, flags);

    return (void*)vPage;
}


void* vmm_alloc_many(size_t pageCount, size_t min_vAddr, size_t flags) {
    bool interrupts = int_enabled();     
    if(interrupts) 
        cli();

    if(pmm_available_pages() < pageCount) {
        return nullptr;
    }
    min_vAddr = (min_vAddr >> 12) << 12;
    size_t vPage = vmm_get_free(min_vAddr);
    #if DEBUG_LEVEL >= 3
        kLog("[VMM] Allocating many! First attempt at 0x%x!", vPage);
    #endif
    bool foundBlock = false;
    while(!foundBlock) {
        if(vPage == 0x00000000) 
            return 0x00000000;

        for(size_t i = 0; i < pageCount; i++) {
            foundBlock = true;

            if(vmm_is_free(vPage+(i*PAGE_SIZE)) == false) {
                #if DEBUG_LEVEL >= 3
                kLog("[VMM] Didnt work! Found allocated at 0x%x", vPage+(i*PAGE_SIZE));
                #endif
                foundBlock = false;
                vPage = vmm_get_free(vPage+(i*PAGE_SIZE));
                break;
            }
        }
    }
    for(size_t i = 0; i < pageCount; i++) {
        vmm_map(pmm_get_free(0), vPage+(i*PAGE_SIZE), flags);
    }
    if(interrupts) 
        sti();
    return (void*)vPage;
}


void vmm_free_many(size_t vAddr, size_t pageCount) {
    bool interrupts = int_enabled();     
    #if DEBUG_LEVEL >= 3
    kLog("[VMM] Freeing many!! from 0x%x to 0x%x!", vAddr, vAddr+(pageCount*PAGE_SIZE));
    #endif
    if(interrupts) 
        cli();
    
    for(size_t i = 0; i < pageCount; i++) {
        vmm_free(vAddr+(i*PAGE_SIZE));
    }

    if(interrupts) 
        sti();
}

bool vmm_is_free(size_t vAddr) {
    size_t pdi = vAddr >> 22;
    size_t pti = (vAddr >> 12) & 0x3FF;

    size_t* pageDirectory = (size_t*)PAGE_DIRECTORY_VIRTUAL;
    size_t* pageTable = (size_t*)(PAGE_TABLE_VIRTUAL + (pdi << 12));


    if((pageDirectory[pdi] & PAGE_PRESENT) &&
       (pageTable[pti]) & PAGE_PRESENT) {
        return false;
    }
    return true;
}

void vmm_free_id_pages(void) {
    kLog_head();
    kLogger_put_string("[VMM] Freeing identity pages... ");

    size_t index = (size_t)KERNEL_PHYSICAL_START;
    while(true) {

        if(index < (size_t)KERNEL_BBSS) {
            memset((void*)index, 0x00, 0x1000);
            vmm_free_no_dealloc(index);
        }

        invlpg(index);
        
        index += 0x1000;

        if(index != (((size_t)KERNEL_VIRTUAL_PHYSICAL_END + 0x1000) & 0xFFFFF000))
            break;
    }

    pmm_update_from_vmm();
    kLogger_put_string("Done\n");

    kLog_head();
    kLogger_put_string("[VMM] Testing area before B_BSS..");
    index = (size_t)KERNEL_PHYSICAL_START;
    while(index < (size_t)KERNEL_BBSS) {
        if(!pmm_is_used(index)) {
            kLogger_put_char('\n');
            kLog("Bad (0x%x. Expected free until 0x%x)", index, (size_t)KERNEL_BBSS);
            break;
        }
        index+=PAGE_SIZE;
    
    }

    if(index == (size_t)KERNEL_BBSS) {
        kLogger_put_string("Good\n");
    }
    index = (size_t)KERNEL_BBSS;

    kLog_head();
    kLogger_put_string("[VMM] Testing area after B_BSS..");

    while(index <= (size_t)KERNEL_VIRTUAL_PHYSICAL_END) {
        if(!pmm_is_used(index)) {
            kLogger_put_char('\n');
            kLog("Bad (0x%x. Expected used until 0x%x)", index, (size_t)KERNEL_VIRTUAL_PHYSICAL_END);
            break;
        }
        index+=PAGE_SIZE;
    }
    if(index > (size_t)KERNEL_VIRTUAL_PHYSICAL_END) {
        kLogger_put_string("Good\n");
    }
        
}
