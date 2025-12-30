
// Init includes
#include <kernel/kernelMain.h>
#include <kernel/descriptor_tables/gdt/gdt.h>
#include <kernel/descriptor_tables/idt/idt.h>
#include <kernel/boot/init/mem/mem.h>

// Driver/Core includes
#include <kernel/mem/kstdmem.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>
#include <kernel/core/sched/sched.h>

#include <testTasks/tasks.h>

void kMain(void* mbd,void* mmdat) {
    
    disable_interrupts();


    mem_migrate(mmdat); 

    GDT_Initialize();
    IDT_Initialize();

    tty_handle_t* tty = tty_get_new_handle();
    tty->current_screen_color = SCR_C_BLACK << 8 | SCR_C_BWHITE;
    tty_clear(tty);

    kprintf("Welcome to %s!\n", OSNAME);
    kprintf("Loading version: %s\n", OSVERSION);
    
    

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
        kprintf("Got a different address! Allocator seems to work, but is not reusing freed memory\n");
        sc_poll_tty_buf();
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

    kprintf("FileSystems....\n");
    sc_poll_tty_buf();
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
    sysclock_init();
    kprintf("Scheduler....\n");
    sched_Initialize();


    sched_AddProc(&testTask_1, "test1");
    sched_AddProc(&testTask_2, "test2");
    sched_AddProc(&sc_poll_tty_buf, "ttyPoll");

    kprintf("Added tasks...\n");
    sc_poll_tty_buf();

    enable_interrupts();
    
    while(1) {
    kprintf("Running kMain...\n");
    sc_poll_tty_buf();
    
    }
}



