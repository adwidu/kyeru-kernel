#include <kernel/core/mm/vmm.h>
#include <kernel/boot/core/mm/vmm.h>
#include <kernel/core/mm/pmm.h>
#include <kernel/boot/drivers/vga_text/vga_text.h>


#define page_dir ((size_t*)PAGE_DIRECTORY_VIRTUAL)
#define page_tab ((size_t**)PAGE_TABLE_VIRTUAL)

void vmm_mmmigrate(void* bitmap, size_t memsize) {
    b_sc_kprintf("[VMM] Starting migration");
    b_sc_kprintf("[VMM] PMM at %x", bitmap);

    
    size_t bitmap_size = (memsize / PAGE_SIZE) / 8;
    pmm_init(((void*)PAGE_TABLE_VIRTUAL - (PAGE_SIZE * bitmap_size)), memsize);
    for(uint32_t i = 0; i < bitmap_size; i++) {
        b_sc_kprintf("[VMM] Mapping 0x%x to 0x%x", (size_t)bitmap+(PAGE_SIZE*i), PAGE_TABLE_VIRTUAL - (PAGE_SIZE * bitmap_size) + (PAGE_SIZE * i));
        b_vmm_map((size_t)bitmap+(PAGE_SIZE*i), PAGE_TABLE_VIRTUAL - (PAGE_SIZE * bitmap_size) + (PAGE_SIZE * i), PAGE_FLAGS_KERNEL);
    }

}

void vmm_map(size_t phys_addr, size_t virt_addr, size_t flags) {
    size_t pd_index = virt_addr >> 22;  
    size_t pt_index = (virt_addr >> 12) & 0x3FF; 

    // Get the page table address from the page directory
    size_t* page_table;
    if (page_dir[pd_index] & PAGE_PRESENT) {
        page_table = (size_t*)(page_dir[pd_index] & 0xFFFFF000);
    } else {
        page_table = (size_t*)page_tab[pd_index];

        page_dir[pd_index] = ((size_t)page_table) | flags | PAGE_PRESENT;
    }

    page_table[pt_index] = (phys_addr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;


    #if DEBUG_LEVEL >= 1
    b_sc_kprintf("[VMM] Writing at: 0x%x", &page_table[pt_index]);
    #endif
    pmm_alloc(phys_addr);

}
