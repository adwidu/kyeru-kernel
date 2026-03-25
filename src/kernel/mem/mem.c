#include <kernel/mem/mem.h>
#include <kernel/boot/grub/multiboot.h>

#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/abstract/tty/tty.h>

#include <kernel/core/mem/kstdmem.h>
#include <kernel/boot/boot_drivers/memUsage/kstdmem.h>

#define PAGE_PRESENT 0x1
#define PAGE_RW      0x2
#define PAGE_KERNEL  0x0
#define PAGE_FLAGS_KERNEL (PAGE_PRESENT | PAGE_RW | PAGE_KERNEL)

#define PAGE_SIZE   4096

mmu_memblk_t* _memory_blocks;

/// Page Directory and Page Tables
size_t* _PageDirectory;
size_t* _PageTables;
size_t* next_free_page; 
size_t* freelist_head;

void* get_unallocated_virtual_address_high() {
    size_t current_virt_addr = 0xC0000000;
    current_virt_addr += PAGE_SIZE;

    size_t pdi = current_virt_addr >> 22;
    size_t pti = (current_virt_addr >> 12) & 0x3FF;

    size_t* page_directory = (size_t*)0xFFFFF000;
    size_t* page_table = (size_t*)(0xFFC00000 + (pdi << 12));


    while(current_virt_addr < 0xFFFFFFFF && 
        (page_directory[pdi] & PAGE_PRESENT) &&
        (page_table[pti]) & PAGE_PRESENT)
    {
        current_virt_addr += PAGE_SIZE;

        pdi = current_virt_addr >> 22;
        pti = (current_virt_addr >> 12) & 0x3FF;

        page_directory = (size_t*)0xFFFFF000;
        page_table = (size_t*)(0xFFC00000 + (pdi << 12));
    }
    if(current_virt_addr == 0xFFFFFFFF || current_virt_addr < 0xC0000000) {
        return 0;
    }
    return (void*)current_virt_addr;


}

bool mem_check_allocated(size_t addr) {

    size_t pdi = addr >> 22;
    size_t pti = (addr >> 12) & 0x3FF;

    size_t* page_directory = (size_t*)0xFFFFF000;
    size_t* page_table = (size_t*)(0xFFC00000 + (pdi << 12));

    if(addr < 0xFFFFFFFF && 
        (page_directory[pdi] & PAGE_PRESENT) &&
        (page_table[pti]) & PAGE_PRESENT)
    {
        return true;
    }
    return false;
}

size_t mem_vir_to_phys(size_t v_addr) {

    size_t pdi = v_addr >> 22;
    size_t pti = (v_addr >> 12) & 0x3FF;
    size_t offset = v_addr & 0xFFF;

    

    size_t* page_directory = (size_t*)0xFFFFF000;
    size_t* page_table = (size_t*)(0xFFC00000 + (pdi << 12));

    if(v_addr < 0xFFFFFFFF && 
        (page_directory[pdi] & PAGE_PRESENT) &&
        (page_table[pti]) & PAGE_PRESENT)
    {
        return (page_table[pti] & ~(0xFFF) ) | offset;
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
 

    size_t addr = (size_t)((current->addr + current->length - PAGE_SIZE) & 0xFFFFF000);
    size_t vAddr = (size_t)get_unallocated_virtual_address_high();
    current->length -= PAGE_SIZE;
    map_page(addr, vAddr, PAGE_FLAGS_KERNEL);
    return (void*)vAddr;
}

void mem_migrate(mmu_data_t* mmdat) { 
    freelist_head = mmdat->freelist_head;
    
    _PageDirectory = mmdat->PageDirectory;
    _PageTables = mmdat->PageTables;
}

void map_page(size_t phys_addr, size_t virt_addr, size_t flags) {
    size_t pd_index = virt_addr >> 22;         // Top 10 bits
    size_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    size_t* page_table;
    if (_PageDirectory[pd_index] & PAGE_PRESENT) {
        page_table = (size_t*)(_PageDirectory[pd_index] & 0xFFFFF000);
    } else {
        page_table = (size_t*)_PageTables[pd_index];
        kmemset(page_table, 0, PAGE_SIZE);

        _PageDirectory[pd_index] = ((size_t)page_table) | flags | PAGE_PRESENT;
    }

    page_table[pt_index] = (phys_addr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;
}


void map_page_noset(size_t phys_addr, size_t virt_addr, size_t flags) {
    size_t pd_index = virt_addr >> 22;         // Top 10 bits
    size_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    size_t* page_table;
    if (_PageDirectory[pd_index] & PAGE_PRESENT) {
        page_table = (size_t*)(_PageDirectory[pd_index] & 0xFFFFF000);
    } else {
        page_table = (size_t*)_PageTables[pd_index];

        _PageDirectory[pd_index] = ((size_t)page_table) | flags | PAGE_PRESENT;
    }

    page_table[pt_index] = (phys_addr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;
}

void free_page(size_t virt_addr) {
    size_t pd_index = virt_addr >> 22;         // Top 10 bits
    size_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    size_t* page_table;
    if (_PageDirectory[pd_index] & PAGE_PRESENT) {
        page_table = (size_t*)(_PageDirectory[pd_index] & 0xFFFFF000);
    } else {
        page_table = (size_t*)_PageTables[pd_index];
        kmemset(page_table, 0, PAGE_SIZE);

        _PageDirectory[pd_index] = ((size_t)page_table);
    }

    page_table[pt_index] = 0x00000000;
}

void free_page_noset(size_t virt_addr) {
    size_t pd_index = virt_addr >> 22;         // Top 10 bits
    size_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits


    // Get the page table address from the page directory
    size_t page_table;

    if (_PageDirectory[pd_index] & PAGE_PRESENT) {
        page_table = (size_t)_PageDirectory + (pd_index * sizeof(size_t*))  & 0xFFFFF000;
        
    } else {
        page_table = _PageTables[pd_index];

        _PageDirectory[pd_index] = page_table;
    }

    //kprintf("Freeing: 0x%x, table: 0x%x, dir: 0x%x\n", virt_addr,((size_t)(&((size_t*)page_table)[pt_index]) - (size_t)page_table) + (size_t)_PageTables,&_PageDirectory[pd_index]);
    //sc_poll_tty_buf();
    size_t* index_ptr = (size_t*)(((size_t)(&((size_t*)page_table)[pt_index]) - (size_t)page_table) + (size_t)_PageTables);
    index_ptr[pt_index] = 0x00000000;
}

size_t* allocate_page() {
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


