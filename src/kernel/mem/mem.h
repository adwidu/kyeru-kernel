#ifndef MEMORY_MANAGEMENT_H
#define MEMORY_MANAGEMENT_H
#include <kernel/boot/grub/multiboot.h>

typedef struct mmu_memblk_t { 
    size_t address;
    size_t length;
    size_t type;
}__attribute__((packed)) mmu_memblk_t;
typedef struct mmu_data_t {
    size_t* PageDirectory;
    size_t* PageTables;
    size_t* freelist_head;
} mmu_data_t;

typedef struct freelist_entry {
    size_t addr; 
    size_t length;
    struct freelist_entry* prev;
    struct freelist_entry* next;
} freelist_entry_t;



extern void __enable_paging(size_t page_directory);



mmu_data_t* b_mmu_init(multiboot_info_t*);
void b_map_page(size_t phys_addr, size_t virt_addr, size_t flags);
size_t* b_allocate_page();


size_t* allocate_page();

void* get_next_free_page();
void* get_unallocated_virtual_address_high();
void mem_migrate(mmu_data_t* mmdat);
bool mem_check_allocated(size_t addr);
size_t mem_vir_to_phys(size_t v_addr);
void map_page(size_t phys_addr, size_t virt_addr, size_t flags);
void map_page_noset(size_t phys_addr, size_t virt_addr, size_t flags);
void free_page(size_t virt_addr);
void free_page_noset(size_t virt_addr);



#endif