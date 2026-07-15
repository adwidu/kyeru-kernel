// Include just for init debugging
#include <kernel/boot/drivers/vga_text/vga_text.h>

// Init includes
#include <kernel/kMain.h>
#include <kernel/core/DTs/gdt/gdt.h>
#include <kernel/core/DTs/idt/idt.h>

// Driver/Core includes
#include <kernel/core/mm/vmm.h>
#include <kernel/core/mem/kstdmem.h>
#include <kernel/core/mem/freeIDpages.h>
#include <kernel/core/sched/sched.h>

#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>

#include <kernel/drivers/direct/com0/com0.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>

// Multiboot.h
#include <kernel/boot/grub/multiboot.h>

#include <testTasks/tasks.h>
tty_handle_t* tty;
void kMain(size_t memorysize,void* bitmap, size_t basePhAddr) {
    cli();


    b_sc_kprintf("On kernel main! Init migration Phase 2");
    b_sc_kprintf("Detected memory: %i", memorysize);

    vmm_mmmigrate(bitmap, memorysize, basePhAddr);
    b_sc_kprintf("VMM fully migrated");




    gdt_init();
    idt_init();
    
    b_sc_kprintf("GDT/IDT fully migrated");

    b_sc_kprintf("Starting kLogger");

    kLogger_init();
    kLogger_set_logger("KERNEL (INIT2)");
    tty_log_kprintf(1);

    kLog("Started kLogger");

    tty = tty_get_new_handle();
    sysclock_init();

    kprintf("Created new TTY handle and initialized sysclock\n");
    kprintf("TTY handle bounds: 0x%x - 0x%x\n", tty, (size_t)tty+sizeof(tty_handle_t) );

    sched_init();
    kprintf("Initialized scheduler\n");

    sched_add_proc(&dummy_task, "dummyTask");    


    sched_add_proc(&sched_zombie_catcher, "zombieCatcher");    
    kprintf("Created zombieCatcher\n");

    sched_add_proc(&kWorker_init, "kWorker_0INIT");
    kprintf("Created kWorker0\n");


    kprintf("Dumping scheduler:");
    sched_dump();


    kprintf("Added init processes, handing off to scheduler...");

    sti();
    
    while(1) {
        halt_cpu();
    }
}

void kWorker_init() {
    cli();
    tty->currentScreenColor = SCR_C_BLACK << 8 | SCR_C_BWHITE;
    tty_clear(tty);
    kLogger_set_logger("KERNEL [KWORKER0] (INIT3)");
    kLog("in kWorker0!!");
    kprintf("Welcome to %s!\n", OSNAME);
    kprintf("Loading version: %s\n", OSVERSION);
    kprintf("Build Date: %s\n", OSBUILDDATE);
    vmm_free_id_pages();
    
    
    #ifdef DEBUG
    kprintf("GDT: 0x%x\nIDT: 0x%x\n", gdt_get_addr(), idt_get_addr());
    kprintf("\nSystem bounds:\n\tPhys start: 0x%x, Phys end: 0x%x\n\tVirt start: 0x%x, Virt end: 0x%x\n\tVirt start (Phys): 0x%x, Virt end (Phys): 0x%x\n\tVirt end (align): 0x%x\n", KERNEL_PHYSICAL_START, KERNEL_PHYSICAL_END, KERNEL_VIRTUAL_START, KERNEL_VIRTUAL_END, KERNEL_VIRTUAL_PHYSICAL_START, KERNEL_VIRTUAL_PHYSICAL_END, ALIGNED_KERNEL_VIRTUAL_END);




    
    // kernel memory allocator SELF TEST 1:
    // using allocated memory test
    kprintf("[kMalloc selftest_1] START\n");
    void* mem = kmalloc(PAGE_SIZE * 3);
    kprintf("[kMalloc selftest_1] KMALLOC allocating 3 pages!!!\n");
    for(int i = 0; i < 3; i++) {
        kprintf("[kMalloc selftest_1] filled page %d!!!\n", i);
        for(int j = 0; j < PAGE_SIZE; j++)
            ((uint8_t*)mem)[i*(PAGE_SIZE)+j] = 0xFF;
    }

    kprintf("[kMalloc selftest_1] filled data, verifying!!!\n");

    for(int i = 0; i < 3; i++) {
        kprintf("[kMalloc selftest_1] verified page %d!!!\n", i);
        for(int j = 0; j < PAGE_SIZE; j++) {
            if ((((uint8_t*)mem)[i*(PAGE_SIZE)+j]) != 0xFF) {
                kprintf("[kMalloc selftest_1] Error on byte %d, page %d (0x%x)\n", j, i,((uint8_t*)mem)[i*(PAGE_SIZE)+j]);
                while(1);
            }
        }
    }
    kprintf("[kMalloc selftest_1] Done, freeing\n");
    kfree((size_t)mem, PAGE_SIZE * 3);
    // kernel memory allocator SELF TEST 2:
    // reusing freed memory test
    kprintf("[kMalloc selftest_2] START\n");
    void* mem2 = kmalloc(PAGE_SIZE * 3);

    if(mem != mem2) {
        kprintf("[kMalloc selftest_2] Got a different address! Allocator seems to work, but is not reusing freed memory\n");
        while(1);
    }
    kprintf("[kMalloc selftest_2] Allocator working, reusing already freed memory\n");
    for(int i = 0; i < 3; i++) {
        kprintf("[kMalloc selftest_2] filled page %d!!!\n", i);
        for(int j = 0; j < PAGE_SIZE; j++) {
            ((uint8_t*)mem2)[(i*PAGE_SIZE)+j] = 0xAA;
        }
    }
    kprintf("[kMalloc selftest_2] filled data, verifying!!!\n");

    for(int i = 0; i < 3; i++) {
        kprintf("[kMalloc selftest_2] verified page %d!!!\n", i);
        for(int j = 0; j < PAGE_SIZE; j++) {
            if (((uint8_t*)mem)[(i*PAGE_SIZE)+j] != 0xAA) {
                kprintf("[kMalloc selftest_2] Error on byte %d, page %d (0x%x)\n", j, i, ((uint8_t*)mem)[(i*PAGE_SIZE)+j]);
                while(1);
            }
        }
    }
    kprintf("[kMalloc selftest_2] Done, freeing\n");
    kfree((uint32_t)mem2, PAGE_SIZE * 3);

    // kernel memory allocator SELF TEST 3:
    // using multiple blocks test
    
    kprintf("[kMalloc selftest_3] START\n");
    
    mem = kmalloc(PAGE_SIZE * 3);
    mem2 = kmalloc(PAGE_SIZE * 3);
    if(mem == mem2) {
        kprintf("[kMalloc selftest_3] Using same block for 2 different allocs\n");
        while(1);

    }
    for(int i = 0; i < 3; i++) {
        kprintf("[kMalloc selftest_3] Filled %i pages in both allocs\n", i);
        for(int j = 0; j < PAGE_SIZE; j++) {

            ((uint8_t*)mem)[(i*PAGE_SIZE)+j] = 0x11;
            ((uint8_t*)mem2)[(i*PAGE_SIZE)+j] = 0x22;
        }
    }
    kprintf("[kMalloc selftest_3] filled data, verifying!!!\n");

    for(int i = 0; i < 3; i++) {
        kprintf("[kMalloc selftest_3] verified page %d!!!\n", i);
        for(int j = 0; j < PAGE_SIZE; j++) {
            if (((uint8_t*)mem)[(i*PAGE_SIZE)+j] != 0x11 || ((uint8_t*)mem2)[(i*PAGE_SIZE)+j] != 0x22) {
                kprintf("[kMalloc selftest_3] Error on byte %d, page %d\n", j, i);
                while(1);
            }
        }
    }
    kprintf("[kMalloc selftest_3] Done, freeing\n");

    kfree((uint32_t)mem, PAGE_SIZE * 3);
    kfree((uint32_t)mem2, PAGE_SIZE * 3);
    sti();

    kprintf("Scheduler....\n");
    kprintf("Trying first tests....\n");
    #endif
    sched_add_proc(&test_task_1, "TEST0");
    sched_add_proc(&test_task_2, "TEST1");
    sched_add_proc(&test_task_3, "TEST2");
    sched_add_proc(&test_task_4, "TEST3");
    sched_add_proc(&test_task_5, "TEST4");
    sched_add_proc(&test_task_6, "TEST5");
    sched_add_proc(&test_task_7, "TEST6");
    sched_add_proc(&test_task_8, "TEST7");
    sched_add_proc(&test_task_9, "TEST8");

    sched_dump();
    tty_log_kprintf(0);


}
void dummy_task() {
    interrupt(0x20);
    return;
}