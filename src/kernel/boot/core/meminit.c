#include <kernel/boot/core/meminit.h>
#include <kernel/boot/core/mm/pmm.h>
#include <kernel/boot/core/mm/vmm.h>

#include <kernel/boot/drivers/vga_text/vga_text.h>

typedef struct mmu_memblk_t { 
    size_t address;
    size_t length;
    size_t type;
}__attribute__((packed)) mmu_memblk_t;


mmu_memblk_t largest_usable_block = {0,0,0};


void* b_mmu_init(multiboot_info_t* mbd) {

    // Memory map by GRUB
    size_t mmap_end = mbd->mmap_addr + mbd->mmap_length;
    multiboot_memory_map_t* mmap_entry = (void*)mbd->mmap_addr;

    size_t mem_entry = 0;
    size_t usable_mem_entry = 0;


    // Look for the largest memory block
    b_sc_kprintf("Looking for the largest available memory block...");
    while((size_t)mmap_entry < mmap_end) {

        // If current block usable block is larger than selected, select it.
        if(mmap_entry->type == MULTIBOOT_MEMORY_AVAILABLE) {
            if(mmap_entry->len >= largest_usable_block.length) {
                largest_usable_block.length = mmap_entry->len;
                largest_usable_block.address = mmap_entry->addr;
                largest_usable_block.type = mmap_entry->type;
            }
            
        }

        // Move to the next entry
        mmap_entry = (multiboot_memory_map_t*)((size_t)mmap_entry + mmap_entry->size + sizeof(mmap_entry->size));
        mem_entry++;   
        
    }

    b_sc_kprintf("Creating PMM bitmap...");
    
    size_t bitmap_addr = (largest_usable_block.address + PAGE_SIZE) & 0xFFFFF000; // Start at the first page after the kernel
    if(bitmap_addr < ((size_t)kernel_virtual_physical_end + PAGE_SIZE & 0xFFFFF000)) {
        bitmap_addr = ((size_t)kernel_virtual_physical_end + PAGE_SIZE & 0xFFFFF000);
    }

    b_pmm_init((void*)bitmap_addr, mbd->mem_upper);
    b_vmm_init();

    // Identity map kernel
    b_sc_kprintf("Identity mapping PMM");
    for(size_t addr = (size_t)bitmap_addr; addr < ((size_t)bitmap_addr + (PAGE_SIZE * ((mbd->mem_upper / PAGE_SIZE) / 8))); addr += PAGE_SIZE) {
        b_vmm_map(addr,addr,PAGE_FLAGS_KERNEL);
    }
    
    // Debug prints
    b_sc_kprintf("Prekernel: 0x%x to 0x%x (Size: 0x%x)", (size_t)kernel_physical_start, (size_t)kernel_physical_end, (size_t)kernel_physical_end - (size_t)kernel_physical_start);
    b_sc_kprintf("kernel: 0x%x to 0x%x (Size: 0x%x)", (size_t)kernel_virtual_start, (size_t)kernel_virtual_end, (size_t)kernel_virtual_end - (size_t)kernel_virtual_start);
    b_sc_kprintf("kernel physical position: 0x%x to 0x%x", (size_t)kernel_virtual_physical_start, (size_t)kernel_virtual_physical_end);
    b_sc_kprintf("kernel physical size: %x", (size_t)kernel_virtual_physical_end - (size_t)kernel_virtual_physical_start);

    b_sc_kprintf("Bitmap head: %x", (size_t)bitmap_addr);

    // Identity map kernel
    b_sc_kprintf("Identity mapping kernel");
    for(size_t addr = (size_t)kernel_physical_start; addr < ((size_t)kernel_virtual_physical_end + PAGE_SIZE & 0xFFFFF000); addr += PAGE_SIZE) {
        b_vmm_map(addr,addr,PAGE_FLAGS_KERNEL);
    }

    // Map higher half kernel
    b_sc_kprintf("Mapping Higher half kernel");
    for(size_t addr = ((size_t)kernel_virtual_physical_start & 0xFFFFF000); addr < ((((size_t)kernel_virtual_physical_end)+PAGE_SIZE) & 0xFFFFF000); addr += PAGE_SIZE)
    {
        b_vmm_map(addr, (addr+(size_t)kernel_virtual_start-((size_t)kernel_virtual_physical_start & 0xFFFFF000)), PAGE_FLAGS_KERNEL);
    }


    // Map vga output memory
    b_sc_kprintf("Mapping VGA text memory");
    for (size_t addr = 0xB8000; addr < (((0xB8000 + MAX_COLUMNS * MAX_ROWS * 2) + PAGE_SIZE - 1) & 0xFFFFF000); addr += PAGE_SIZE) {
        b_vmm_map(addr, addr, PAGE_FLAGS_KERNEL);
    }

    

    // Map memory for the allocator
    b_sc_kprintf("Mapping allocator memory");
    b_vmm_enable();
    return (void*)bitmap_addr;
 
}