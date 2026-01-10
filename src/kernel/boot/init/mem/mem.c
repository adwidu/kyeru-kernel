#include <kernel/boot/init/mem/mem.h>
#include <kernel/boot/grub/multiboot.h>

#include <kernel/drivers/direct/vga_text/vga_text.h>

#include <kernel/core/mem/kstdmem.h>
#include <kernel/boot/boot_drivers/memUsage/kstdmem.h>

#define PAGE_PRESENT 0x1
#define PAGE_RW      0x2
#define PAGE_KERNEL  0x0
#define PAGE_FLAGS_KERNEL (PAGE_PRESENT | PAGE_RW | PAGE_KERNEL)

#define PAGE_SIZE   4096

mmu_memblk_t* _memory_blocks;

/// Page Directory and Page Tables
uint32_t* _PageDirectory;
uint32_t* _PageTables;
uint32_t* next_free_page; // Start allocating pages from 1MB
uint32_t* freelist_head;

void* get_unallocated_virtual_address_high() {
    // This function returns the next unallocated virtual address in the higher half
    uint32_t current_virt_addr = 0xC0000000;
    current_virt_addr += PAGE_SIZE;

    uint32_t pdi = current_virt_addr >> 22;
    uint32_t pti = (current_virt_addr >> 12) & 0x3FF;

    uint32_t* page_directory = (uint32_t*)0xFFFFF000;
    uint32_t* page_table = (uint32_t*)(0xFFC00000 + (pdi << 12));


    while(current_virt_addr < 0xFFFFFFFF && 
        (page_directory[pdi] & PAGE_PRESENT) &&
        (page_table[pti]) & PAGE_PRESENT)
    {
        current_virt_addr += PAGE_SIZE;

        pdi = current_virt_addr >> 22;
        pti = (current_virt_addr >> 12) & 0x3FF;

        page_directory = (uint32_t*)0xFFFFF000;
        page_table = (uint32_t*)(0xFFC00000 + (pdi << 12));
    }
    if(current_virt_addr == 0xFFFFFFFF || current_virt_addr < 0xC0000000) {
        return 0;
    }
    return (void*)current_virt_addr;


}
bool mem_check_allocated(uint32_t addr) {

    uint32_t pdi = addr >> 22;
    uint32_t pti = (addr >> 12) & 0x3FF;

    uint32_t* page_directory = (uint32_t*)0xFFFFF000;
    uint32_t* page_table = (uint32_t*)(0xFFC00000 + (pdi << 12));

    if(addr < 0xFFFFFFFF && 
        (page_directory[pdi] & PAGE_PRESENT) &&
        (page_table[pti]) & PAGE_PRESENT)
    {
        return true;
    }
    return false;
}

void* get_next_free_page() {
    freelist_entry_t* current = (freelist_entry_t*)aligned_kernel_virtual_end;
    while(current->next != 0) {
        current = current->next;
    }


    while(current->length <= PAGE_SIZE) {
        if(current->prev != 0) {
            current = current->prev;
            current->next = 0;
        } else {
            freelist_head = 0;
        return 0;
        }
    }
 

    uint32_t addr = (uint32_t)((current->addr + current->length - PAGE_SIZE) & 0xFFFFF000);
    uint32_t vAddr = (uint32_t)get_unallocated_virtual_address_high();
    current->length -= PAGE_SIZE;
    map_page(addr, vAddr, PAGE_FLAGS_KERNEL);
    return (void*)vAddr;
}

void mem_migrate(mmu_data_t* mmdat) { 
    freelist_head = mmdat->freelist_head;
    
    _PageDirectory = mmdat->PageDirectory;
    _PageTables = mmdat->PageTables;
}

void map_page(uint32_t phys_addr, uint32_t virt_addr, uint32_t flags) {
    uint32_t pd_index = virt_addr >> 22;         // Top 10 bits
    uint32_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    uint32_t* page_table;
    if (_PageDirectory[pd_index] & PAGE_PRESENT) {
        page_table = (uint32_t*)(_PageDirectory[pd_index] & 0xFFFFF000);
    } else {
        page_table = (uint32_t*)_PageTables[pd_index];
        kmemset(page_table, 0, PAGE_SIZE);

        _PageDirectory[pd_index] = ((uint32_t)page_table) | flags | PAGE_PRESENT;
    }

    page_table[pt_index] = (phys_addr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;
}


void map_page_noset(uint32_t phys_addr, uint32_t virt_addr, uint32_t flags) {
    uint32_t pd_index = virt_addr >> 22;         // Top 10 bits
    uint32_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    uint32_t* page_table;
    if (_PageDirectory[pd_index] & PAGE_PRESENT) {
        page_table = (uint32_t*)(_PageDirectory[pd_index] & 0xFFFFF000);
    } else {
        page_table = (uint32_t*)_PageTables[pd_index];

        _PageDirectory[pd_index] = ((uint32_t)page_table) | flags | PAGE_PRESENT;
    }

    page_table[pt_index] = (phys_addr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;
}

void free_page(uint32_t virt_addr) {
    uint32_t pd_index = virt_addr >> 22;         // Top 10 bits
    uint32_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    uint32_t* page_table;
    if (_PageDirectory[pd_index] & PAGE_PRESENT) {
        page_table = (uint32_t*)(_PageDirectory[pd_index] & 0xFFFFF000);
    } else {
        page_table = (uint32_t*)_PageTables[pd_index];
        kmemset(page_table, 0, PAGE_SIZE);

        _PageDirectory[pd_index] = ((uint32_t)page_table);
    }

    page_table[pt_index] = 0x00000000;
}

void free_page_noset(uint32_t virt_addr) {
    uint32_t pd_index = virt_addr >> 22;         // Top 10 bits
    uint32_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    uint32_t* page_table;
    if (_PageDirectory[pd_index] & PAGE_PRESENT) {
        page_table = (uint32_t*)(_PageDirectory[pd_index] & 0xFFFFF000);
    } else {
        page_table = (uint32_t*)_PageTables[pd_index];

        _PageDirectory[pd_index] = ((uint32_t)page_table);
    }

    page_table[pt_index] = 0x00000000;
}

uint32_t* allocate_page() {
    // This function allocates a page from the freelist

    freelist_entry_t* current = (freelist_entry_t*)freelist_head;
    while(current->next != 0) {
        current = current->next;
    }
    if(current->prev != 0) {
        current->prev->next = 0;
    }
    if(current->length >= PAGE_SIZE) {
        current->length -= PAGE_SIZE;
        
    }
    if(current->length < PAGE_SIZE) {
        if(current->prev != 0) {
            current->prev->next = 0;
        } else {
            current->length = 0;
        }
    }
}


