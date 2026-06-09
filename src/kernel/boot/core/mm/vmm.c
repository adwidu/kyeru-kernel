#include <kernel/boot/core/mm/vmm.h>
#include <kernel/boot/core/mm/pmm.h>
#include <kernel/boot/drivers/vga_text/vga_text.h>


/// Page Directory and Page Tables

static size_t page_dir[1024] __attribute__((aligned(4096)));
static size_t page_tab[1024][1024] __attribute__((aligned(4096)));

void b_vmm_init() {

    b_sc_kprintf("[VMM] Page directory: %x", (size_t)page_dir);
    b_sc_kprintf("[VMM] Page tables: %x", (size_t)page_tab);


    // High paging tables
    b_sc_kprintf("[VMM] Mapping page tables");
    for(size_t addr = (size_t)page_tab; addr < (size_t)page_tab + sizeof(page_tab); addr+=PAGE_SIZE) {
        b_vmm_map(addr,(addr - (size_t)page_tab) + PAGE_TABLE_VIRTUAL,PAGE_FLAGS_KERNEL);

    }

    b_sc_kprintf("[VMM] Mapping page directory");
    for (size_t addr = (size_t)page_dir; addr < (size_t)page_dir + sizeof(page_dir); addr+=PAGE_SIZE) {
        b_vmm_map(addr,(addr - (size_t)page_dir) + PAGE_DIRECTORY_VIRTUAL,PAGE_FLAGS_KERNEL);
    }

    b_sc_kprintf("[VMM] allocator physical address: %x", (((size_t)aligned_kernel_virtual_end) - (size_t)aligned_kernel_virtual_end + (((size_t)kernel_virtual_physical_end + PAGE_SIZE))) & 0xFFFFF000);
    for (size_t addr = (size_t)page_dir; addr < (size_t)page_dir + sizeof(page_dir); addr+=PAGE_SIZE) {
        b_vmm_map(addr,(addr - (size_t)page_dir) + 0xFFFFF000,PAGE_FLAGS_KERNEL);
    }
}


void b_vmm_map(size_t phys_addr, size_t virt_addr, size_t flags) {
    size_t pd_index = virt_addr >> 22;         // Top 10 bits
    size_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    size_t* page_table;
    if (page_dir[pd_index] & PAGE_PRESENT) {
        page_table = (size_t*)(page_dir[pd_index] & 0xFFFFF000);
    } else {

        // Allocate new page table
        page_table = page_tab[pd_index]; 

        page_dir[pd_index] = ((size_t)page_table) | flags | PAGE_PRESENT;
    }

    #if DEBUG_LEVEL >= 0
    b_sc_kprintf("[VMM] Writing at: 0x%x", &page_table[pt_index]);
    #endif
    b_pmm_alloc(phys_addr);

    page_table[pt_index] = (phys_addr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;
}


extern void __enable_paging(size_t page_directory);

void b_vmm_enable() {
    __enable_paging((size_t)&page_dir);
}