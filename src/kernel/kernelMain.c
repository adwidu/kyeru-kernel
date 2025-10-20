
// Init includes
#include <kernel/kernelMain.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/descriptor_tables/gdt/gdt.h>
#include <kernel/descriptor_tables/idt/idt.h>
#include <kernel/boot/init/mem/mem.h>

// Driver/Driverlike includes
#include <kernel/drivers/abstract/filesys/vfs/vfs.h>
#include <kernel/mem/kstdmem.h>


void kMain(void* mbd,void* mmdat) {


    sc_kprintf("Jumped to virtual kernel space!");
    sc_kprintf("Therefore, paging works!");
    sc_kprintf("but before starting we have to do some stuff... dont we?");

    sc_kprintf("Adjusting kernel descriptor tables before starting...");
    GDT_Initialize();
    IDT_Initialize();

    sc_kprintf("Wait! this is where the fun begins!");
    mem_migrate(mmdat); 
    sc_kprintf("Migrated memory management data from prekernel!");
    sc_kprintf("Page tables at %x", (uint32_t)((mem_manager_data_t*)mmdat)->PageTables);


    sc_kprintf("Testing memory allocation!");
    sc_kprintf("Trying to allocate some memory! (12KB block)");

    void* mem = kmalloc(4096 * 3); // Allocate 12KB
    
    
    sc_kprintf("Allocated 12KB block at %x, checking if sane!", (uint32_t)mem);
    sc_kprintf("If not, system will page fault");

    for(int i = 0; i < 3; i++) {
        for(int j = 0; j < 4096; j++) {
            ((char*)mem)[i*4096+i] = 0xFF;
        }
        sc_kprintf("Filled allocated block number %i with size %x", i, 4096);
    }

    sc_kprintf("Success! freeing", (uint32_t)mem);
    kfree((uint32_t)mem, 4096 * 3);
    sc_kprintf("Freed allocated block");
    


    sc_kprintf("Reallocating to see if we get the same address");
    void* mem2 = kmalloc(4096 * 3);
    sc_kprintf("Reallocated 12KB block at %x", (uint32_t)mem2);
    if(mem == mem2) {
        sc_kprintf("Got the same address! Allocator seems to work!");
    } else {
        sc_kprintf("Got a different address! Allocator seems to work, but is not reusing freed memory!");
    }
    sc_kprintf("Filling reallocated block to see if its usable");
    for(int i = 0; i < 3; i++) {
        for(int j = 0; j < 4096; j++) {
            ((char*)mem2)[i*4096+i] = 0xAA;
        }
        sc_kprintf("Filled reallocated block number %i with size %x", i, 4096);
    }
    sc_kprintf("Success! freeing", (uint32_t)mem2);
    kfree((uint32_t)mem2, 4096 * 3);
    
    
    sc_kprintf("Freed reallocated block");
    sc_kprintf("what about having 2 allocations at the same time?");
    void* mem3 = kmalloc(4096 * 3);
    void* mem4 = kmalloc(4096 * 3);
    sc_kprintf("Allocated 2 blocks at %x and %x", (uint32_t)mem3, (uint32_t)mem4);
    if(mem3 == mem4) {
        sc_kprintf("Allocator is broken! got the same address twice!");
    } else {
        sc_kprintf("Allocator seems to work! got different addresses!");
    }
    sc_kprintf("Filling both blocks to see if they are usable");
    for(int i = 0; i < 3; i++) {
        for(int j = 0; j < 4096; j++) {
            ((char*)mem3)[i*4096+i] = 0x11;
            ((char*)mem4)[i*4096+i] = 0x22;
        }
        sc_kprintf("Filled block 1 and 2 number %i with size %x", i, 4096);
    }
    sc_kprintf("Success! freeing both", (uint32_t)mem3);
    kfree((uint32_t)mem3, 4096 * 3);
    kfree((uint32_t)mem4, 4096 * 3);
    sc_kprintf("Freed both blocks");
    sc_kprintf("Allocator seems to work fine!");
    
        
    // Filesystem init routine

    sc_kprintf("FileSystems....");

    vfs_init();
    
    path_t* parsed = vfs_parse_path("/this/is/the/..///./a/test/path");
    sc_kprintf(parsed->is_absolute ? "Path is absolute" : "Path is relative");
    sc_kprintf(parsed->parse_error ? "Path is wrong" : "Path is right");
    sc_kprintf("Path nodes: %i", parsed->part_count);
    for (uint32_t i = 0; i < parsed->part_count; i++) {
        sc_kprintf("Part %i: %s", i, parsed->parts[i]);
    }
    vfs_free_path(parsed);
    while(1);

    __asm__ volatile("sti");


}
