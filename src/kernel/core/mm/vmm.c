#include <kernel/core/mm/vmm.h>
#include <kernel/boot/core/mm/vmm.h>
#include <kernel/core/mm/pmm.h>
#include <kernel/boot/drivers/vga_text/vga_text.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>


#define page_dir ((size_t*)PAGE_DIRECTORY_VIRTUAL)
#define page_tab ((size_t**)PAGE_TABLE_VIRTUAL)

void vmm_mmmigrate(void* bitmap, size_t memsize, size_t basePhAddr) {
    b_sc_kprintf("[VMM] Starting migration");
    b_sc_kprintf("[VMM] PMM at %x", bitmap);

    
    size_t bitmap_size = (memsize / PAGE_SIZE) / 8;
    pmm_init(((void*)PAGE_TABLE_VIRTUAL - (PAGE_SIZE * bitmap_size)), memsize, basePhAddr);
    for(uint32_t i = 0; i < bitmap_size; i++) {
        #if DEBUG_LEVEL >= 2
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


    #if DEBUG_LEVEL >= 2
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


    #if DEBUG_LEVEL >= 2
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


    #if DEBUG_LEVEL >= 2
    kLog("[VMM] Writing at: 0x%x", &page_table[pt_index]);
    #endif
    pmm_free(phys_addr);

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
    size_t vPage = vmm_get_free(min_vAddr);
    #if DEBUG_LEVEL >= 1
        kLog("[VMM] Allocating many! First attempt at 0x%x!", vPage);
    #endif
    bool foundBlock = false;
    while(!foundBlock) {
        if(vPage == 0x00000000) 
            return 0x00000000;

        for(size_t i = 0; i < pageCount; i++) {
            foundBlock = true;

            if(vmm_is_free(vPage+(i*PAGE_SIZE)) == false) {
                #if DEBUG_LEVEL >= 1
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
    kLog("[VMM] Freeing many!! from 0x%x to 0x%x!", vAddr, vAddr+(pageCount*PAGE_SIZE));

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

    uint32_t index = (uint32_t)KERNEL_PHYSICAL_START;
    while(true) {
        vmm_free(index);
        invlpg(index);
        
        index += 0x1000;

        if(index != (((uint32_t)KERNEL_VIRTUAL_PHYSICAL_END + 0x1000) & 0xFFFFF000))
            break;
    }
    pmm_update_from_vmm();

    kLogger_put_string("Done\n");
    
}
