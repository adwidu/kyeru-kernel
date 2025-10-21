#include <kernel/boot/init/mem/mem.h>
#include <kernel/boot/grub/multiboot.h>

#include <kernel/boot/boot_drivers/vga_text/vga_text.h>

#include <kernel/boot/boot_drivers/memUsage/kstdmem.h>

#define PAGE_PRESENT 0x1
#define PAGE_RW      0x2
#define PAGE_KERNEL  0x0
#define PAGE_FLAGS_KERNEL (PAGE_PRESENT | PAGE_RW)

#define PAGE_SIZE   4096



mmu_memblk_t memory_blocks[1024];
mmu_memblk_t usable_memory_blocks[1024];
uint32_t largest_usable_block_entry = 0;

/// Page Directory and Page Tables
static uint32_t page_dir[1024] __attribute__((aligned(4096)));
static uint32_t page_tab[1024][1024] __attribute__((aligned(4096)));
static uint32_t* next_free_page; // Start allocating pages from 1MB


mmu_data_t mmudat; 
uint32_t mmap_end;

multiboot_memory_map_t* mmap_entry;
freelist_entry_t* _freelist_head = (freelist_entry_t*)((uint32_t)aligned_kernel_virtual_end);


mmu_data_t* b_mmu_init(multiboot_info_t* mbd) {

    // Memory map by GRUB
    mmap_end = mbd->mmap_addr + mbd->mmap_length;
    multiboot_memory_map_t* mmap_entry = (void*)mbd->mmap_addr;

    uint32_t mem_entry = 0;
    uint32_t usable_mem_entry = 0;

    // Set up freelist
    b_sc_kprintf("Freelist head at 0x%x", (uint32_t)_freelist_head);
    
    
    while((uint32_t)mmap_entry < mmap_end) {

        memory_blocks[mem_entry].address = mmap_entry->addr;
        memory_blocks[mem_entry].length = mmap_entry->len;
        memory_blocks[mem_entry].type = mmap_entry->type;

        if(memory_blocks[mem_entry].type == MULTIBOOT_MEMORY_AVAILABLE) {
            usable_memory_blocks[usable_mem_entry].address = mmap_entry->addr;
            usable_memory_blocks[usable_mem_entry].length = mmap_entry->len;
            usable_memory_blocks[usable_mem_entry].type = mmap_entry->type;
            if(usable_mem_entry == 0) {
                largest_usable_block_entry = usable_mem_entry;
            }
            else {
                if(usable_memory_blocks[usable_mem_entry].length > usable_memory_blocks[largest_usable_block_entry].length) {
                    largest_usable_block_entry = usable_mem_entry;
                }
            }
            
            usable_mem_entry++;
        }

        // Move to the next entry

        mmap_entry = (multiboot_memory_map_t*)((uint32_t)mmap_entry + mmap_entry->size + sizeof(mmap_entry->size));
        mem_entry++;   
    }

    
    b_sc_kprintf("Populating freelist...");
    

    uint32_t tempAddr = (usable_memory_blocks[largest_usable_block_entry].address + 0x1000) & 0xFFFFF000; // Start at the first page after the kernel
    while(tempAddr < ((uint32_t)kernel_virtual_physical_end + PAGE_SIZE & 0xFFFFF000)) {
        tempAddr = ((uint32_t)kernel_virtual_physical_end + PAGE_SIZE & 0xFFFFF000);
    }
    freelist_entry_t* current = (freelist_entry_t*)tempAddr;
    current->addr = tempAddr; // Start at the first page after the kernel
    current->length = usable_memory_blocks[largest_usable_block_entry].length + usable_memory_blocks[largest_usable_block_entry].address - tempAddr; // Start at the first page after the kernel
    current->prev = 0;
    current->next = 0;

    _freelist_head = current;
    
    // Real shit
    b_sc_kprintf("prekernel: 0x%x to 0x%x (Size: 0x%x)", (uint32_t)kernel_physical_start, (uint32_t)kernel_physical_end, (uint32_t)kernel_physical_end - (uint32_t)kernel_physical_start);
    b_sc_kprintf("kernel: 0x%x to 0x%x (Size: 0x%x)", (uint32_t)kernel_virtual_start, (uint32_t)kernel_virtual_end, (uint32_t)kernel_virtual_end - (uint32_t)kernel_virtual_start);
    b_sc_kprintf("kernel physical position: 0x%x to 0x%x", (uint32_t)kernel_virtual_physical_start, (uint32_t)kernel_virtual_physical_end);
    b_sc_kprintf("kernel physical size: %x", (uint32_t)kernel_virtual_physical_end - (uint32_t)kernel_virtual_physical_start);
    b_sc_kprintf("Page directory: %x", (uint32_t)page_dir);
    b_sc_kprintf("Page tables: %x", (uint32_t)page_tab);
    // Identity map kernel
    b_sc_kprintf("Identity mapping kernel");

    for(uint32_t addr = (uint32_t)kernel_physical_start; addr < ((uint32_t)kernel_virtual_physical_end + PAGE_SIZE & 0xFFFFF000); addr += PAGE_SIZE) {
        b_map_page(addr,addr,PAGE_FLAGS_KERNEL);
    }



    // Map vga output memory
    b_sc_kprintf("Mapping VGA text memory");
    for (uint32_t addr = 0xB8000; addr < (((0xB8000 + MAX_COLUMNS * MAX_ROWS * 2) + PAGE_SIZE - 1) & 0xFFFFF000); addr += PAGE_SIZE) {
        b_map_page(addr, addr, PAGE_FLAGS_KERNEL);
    }

    // Map higher half kernel
    b_sc_kprintf("Mapping Higher half kernel");

    for(uint32_t addr = ((uint32_t)kernel_virtual_physical_start & 0xFFFFF000); addr < ((((uint32_t)kernel_virtual_physical_end)+PAGE_SIZE) & 0xFFFFF000); addr += PAGE_SIZE)
    {
        b_map_page(addr, (addr+(uint32_t)kernel_virtual_start-((uint32_t)kernel_virtual_physical_start & 0xFFFFF000)), PAGE_FLAGS_KERNEL);
    }
    
    // Map memory for the allocator
    b_sc_kprintf("Mapping allocator memory");
    b_sc_kprintf("allocator physical address: %x", (((uint32_t)aligned_kernel_virtual_end) - (uint32_t)aligned_kernel_virtual_end + (((uint32_t)kernel_virtual_physical_end + PAGE_SIZE))) & 0xFFFFF000);
    
    b_map_page((uint32_t)_freelist_head, (uint32_t)aligned_kernel_virtual_end, PAGE_FLAGS_KERNEL);
    
    __enable_paging((uint32_t)&page_dir);
    

    mmudat.freelist_head = (uint32_t*)_freelist_head;
    mmudat.PageDirectory = (uint32_t*)0xFFFFF000;
    mmudat.PageTables = (uint32_t*)0xFFC00000;
    
    // High tables
    b_sc_kprintf("Mapping page tables");
    for(uint32_t addr = (uint32_t)page_tab; addr < (uint32_t)page_tab + sizeof(page_tab); addr+=PAGE_SIZE) {
        b_map_page(addr,(addr - (uint32_t)page_tab) + 0xFFC00000,PAGE_FLAGS_KERNEL);
    }
    b_sc_kprintf("Mapping page directory");
    for (uint32_t addr = (uint32_t)page_dir; addr < (uint32_t)page_dir + sizeof(page_dir); addr+=PAGE_SIZE) {
        b_map_page(addr,(addr - (uint32_t)page_dir) + 0xFFFFF000,PAGE_FLAGS_KERNEL);
    }
    return &mmudat;

}

void b_map_page(uint32_t phys_addr, uint32_t virt_addr, uint32_t flags) {
    uint32_t pd_index = virt_addr >> 22;         // Top 10 bits
    uint32_t pt_index = (virt_addr >> 12) & 0x3FF; // Next 10 bits

    // Get the page table address from the page directory
    uint32_t* page_table;
    if (page_dir[pd_index] & PAGE_PRESENT) {
        page_table = (uint32_t*)(page_dir[pd_index] & 0xFFFFF000);
    } else {

        // Allocate new page table
        page_table = page_tab[pd_index]; 

        page_dir[pd_index] = ((uint32_t)page_table) | flags | PAGE_PRESENT;
    }

    page_table[pt_index] = (phys_addr & 0xFFFFF000) | (flags & 0xFFF) | PAGE_PRESENT;
}

uint32_t* b_allocate_page() {
    // This function allocates a page from the freelist

    freelist_entry_t* current = (freelist_entry_t*)_freelist_head;
    b_sc_kprintf("freelist entry at %x", (uint32_t)current);
    while(current->next != 0) {
        current = current->next;
    }
    b_sc_kprintf("Allocating page from freelist entry at %x", (uint32_t)current);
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
            _freelist_head->length = 0;
        }
    }


    uint32_t* page = (uint32_t*)(((uint32_t)current->addr + (uint32_t)current->length+1) & 0xFFFFF000);

    b_memset(page, 0, PAGE_SIZE);

    return page;

}
