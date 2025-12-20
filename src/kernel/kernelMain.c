
// Init includes
#include <kernel/kernelMain.h>
#include <kernel/descriptor_tables/gdt/gdt.h>
#include <kernel/descriptor_tables/idt/idt.h>
#include <kernel/boot/init/mem/mem.h>

// Driver/Core includes
#include <kernel/mem/kstdmem.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>
#include <kernel/core/sched/sched.h>


void kMain(void* mbd,void* mmdat) {

    sc_clear();
    sc_kprintf("Welcome to %s!", OSNAME);
    sc_kprintf("Loading version: %s", OSVERSION);


    GDT_Initialize();
    IDT_Initialize();

    mem_migrate(mmdat); 
    // kernel memory allocator SELF TEST 1:
    // using allocated memory test
    
    void* mem = kmalloc(4096 * 3); // Allocate 12KB
    
    for(int i = 0; i < 3; i++) {
        for(int j = 0; j < 4096; j++) {
            ((char*)mem)[i*4096+i] = 0xFF;
        }
    }

    kfree((uint32_t)mem, 4096 * 3);
    
    // kernel memory allocator SELF TEST 2:
    // reusing freed memory test

    void* mem2 = kmalloc(4096 * 3);

    if(mem != mem2) {
        sc_kprintf("Got a different address! Allocator seems to work, but is not reusing freed memory!");
        while(1);
    }
    for(int i = 0; i < 3; i++) {
        for(int j = 0; j < 4096; j++) {
            ((char*)mem2)[i*4096+i] = 0xAA;
        }
    }
    kfree((uint32_t)mem2, 4096 * 3);
    
    // kernel memory allocator SELF TEST 3:
    // using multiple blocks test
    
    mem = kmalloc(4096 * 3);
    mem2 = kmalloc(4096 * 3);

    for(int i = 0; i < 3; i++) {
        for(int j = 0; j < 4096; j++) {
            ((char*)mem)[i*4096+i] = 0x11;
            ((char*)mem2)[i*4096+i] = 0x22;
        }
    }
    kfree((uint32_t)mem, 4096 * 3);
    kfree((uint32_t)mem2, 4096 * 3);
    // Filesystem init routine

    sc_kprintf("FileSystems....");
/*
    vfs_init();
    
    path_t* parsed = vfs_parse_path("/this/is/the/..///./a/test/path");
    sc_kprintf(parsed->is_absolute ? "Path is absolute" : "Path is relative");
    sc_kprintf(parsed->parse_correct ? "Path is wrong" : "Path is right");
    sc_kprintf("Path nodes: %i", parsed->part_count);
    for (uint32_t i = 0; i < parsed->part_count; i++) {
        sc_kprintf("Part %i: %s", i, parsed->parts[i]);
    }
    vfs_free_path(parsed);

    
*/
    sc_kprintf("Scheduler....");
    sysclock_init();
    sched_Initialize();
    sched_AddProc(&testTask_1);
    sched_AddProc(&testTask_2);
    __asm__ volatile("sti");
    while(1);
}



void testTask_1() {
    while(1) {
        sc_kprintf("Task 1");
    }
}
void testTask_2() {
    while(1) {
        sc_kprintf("Task 2");
    }
}