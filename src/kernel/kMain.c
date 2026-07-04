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
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>

// Multiboot.h
#include <kernel/boot/grub/multiboot.h>

#include <testTasks/tasks.h>
tty_handle_t* tty;
void kMain(size_t memorysize,void* bitmap, size_t basePhAddr) {
    cli();
    b_sc_set_print_logger("KERNEL [KMAIN] (INIT2)");
    b_sc_kprintf("On kernel main! Init migration Phase 2");
    b_sc_kprintf("Detected memory: %i", memorysize);

    vmm_mmmigrate(bitmap, memorysize, basePhAddr);

    b_sc_kprintf("VMM fully migrated");

    gdt_init();
    idt_init();
    
    b_sc_kprintf("GDT/IDT fully migrated");



    tty = tty_get_new_handle();
    sysclock_init();
    b_sc_kprintf("Created new TTY handle and initialized sysclock");
    kprintf("TTY now working");
    sc_poll_tty_buf();    

    DEBUG_STOP;

    sched_init();
    b_sc_kprintf("Created scheduler");
    sched_add_proc(&sched_zombie_catcher, "zombieCatcher");
    b_sc_kprintf("Created zombieCatcher");
    sched_add_proc(&kWorker_init, "kWorker_0INIT");
    b_sc_kprintf("Added processes... BYEEE!!!");

    sti();
    
    while(1) {
        halt_cpu();
    }
}

void kWorker_init() {
    cli();
    tty->currentScreenColor = SCR_C_BLACK << 8 | SCR_C_BWHITE;
    tty_clear(tty);
    b_sc_set_print_logger("KERNEL [KWORKER0] (INIT3)");
    b_sc_kprintf("in kWorker0");
    kprintf("Welcome to %s!\n", OSNAME);
    kprintf("Loading version: %s\n", OSVERSION);
    kprintf("Build Date: %s\n", OSBUILDDATE);
    free_id_pages();
    
    #ifdef DEBUG
    kprintf("GDT: 0x%x\nIDT: 0x%x\n", gdt_get_addr(), idt_get_addr());
    kprintf("\nSystem bounds:\n\tPhys start: 0x%x, Phys end: 0x%x\n\tVirt start: 0x%x, Virt end: 0x%x\n\tVirt start (Phys): 0x%x, Virt end (Phys): 0x%x\n\tVirt end (align): 0x%x\n", KERNEL_PHYSICAL_START, KERNEL_PHYSICAL_END, KERNEL_VIRTUAL_START, KERNEL_VIRTUAL_END, KERNEL_VIRTUAL_PHYSICAL_START, KERNEL_VIRTUAL_PHYSICAL_END, ALIGNED_KERNEL_VIRTUAL_END);
    sc_poll_tty_buf();




    
    // kernel memory allocator SELF TEST 1:
    // using allocated memory test
    
    void* mem = kmalloc(4096 * 3);
    
    for(int i = 0; i < 3*4096; i++) {
        ((char*)mem)[i] = 0xFF;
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
    sti();

    kprintf("Scheduler....\n");
    kprintf("Trying first tests....\n");
    #endif

    sc_poll_tty_buf();
    sched_add_proc(&test_task_1, "TEST0");
    sched_add_proc(&test_task_2, "TEST1");
    sched_add_proc(&test_task_3, "TEST2");
    sched_add_proc(&test_task_4, "TEST3");
    sched_add_proc(&test_task_5, "TEST4");
    sched_add_proc(&test_task_6, "TEST5");
    sched_add_proc(&test_task_7, "TEST6");
    sched_add_proc(&test_task_8, "TEST7");
    sched_add_proc(&test_task_9, "TEST8");


}