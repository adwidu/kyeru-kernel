#ifndef MEMORY_MANAGEMENT_H
#define MEMORY_MANAGEMENT_H
#include <kernel/boot/grub/multiboot.h>

typedef struct memory_block { 
    uint32_t address;
    uint32_t length;
    uint32_t type;
}__attribute__((packed)) memory_block_t;
typedef struct mem_manager_data {
    uint32_t* PageDirectory;
    uint32_t* PageTables;
    uint32_t* freelist_head;
} mem_manager_data_t;

typedef struct freelist_entry {
    uint32_t addr; 
    uint32_t length;
    struct freelist_entry* prev;
    struct freelist_entry* next;
} freelist_entry_t;



extern void __enable_paging(uint32_t page_directory);



mem_manager_data_t* init_mem_man(multiboot_info_t*);
void b_map_page(uint32_t phys_addr, uint32_t virt_addr, uint32_t flags);
void map_page(uint32_t phys_addr, uint32_t virt_addr, uint32_t flags);
void free_page(uint32_t virt_addr);


void* get_next_free_page();
void* get_unallocated_virtual_address_high();
void mem_migrate(mem_manager_data_t* mmdat);
bool mem_check_allocated(uint32_t addr);

uint32_t* b_allocate_page();
uint32_t* allocate_page();


#endif