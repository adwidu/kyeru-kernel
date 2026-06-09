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
void kMain(size_t memorysize,void* bitmap) {
    cli();

    b_sc_kprintf("[KMain] On kernel main! Init migration Phase 2");
    b_sc_kprintf("[KMain] Detected memory: %i", memorysize);

    vmm_mmmigrate(bitmap, memorysize);

    GDT_Initialize();
    IDT_Initialize();



    tty = tty_get_new_handle();
    sysclock_init();



    sched_Initialize();
    sched_AddProc(&sched_ZombieCatcher, "zombieCatcher");
    sched_AddProc(&kWorker_init, "kWorker_0INIT");
    sti();
    
    while(1) {
        halt_cpu();
    }
}

void kWorker_init() {
    cli();
    tty->current_screen_color = SCR_C_BLACK << 8 | SCR_C_BWHITE;
    tty_clear(tty);
    kprintf("Welcome to %s!\n", OSNAME);
    kprintf("Loading version: %s\n", OSVERSION);
    kprintf("Build Date: %s\n", OSBUILDDATE);
    freeIDPages();
    
    #ifdef DEBUG
    kprintf("GDT: 0x%x\nIDT: 0x%x\n", GDT_Get_addr(), IDT_Get_addr());
    kprintf("\nSystem bounds:\n\tPhys start: 0x%x, Phys end: 0x%x\n\tVirt start: 0x%x, Virt end: 0x%x\n\tVirt start (Phys): 0x%x, Virt end (Phys): 0x%x\n\tVirt end (align): 0x%x\n", kernel_physical_start, kernel_physical_end, kernel_virtual_start, kernel_virtual_end, kernel_virtual_physical_start, kernel_virtual_physical_end, aligned_kernel_virtual_end);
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
    sched_AddProc(&testTask_1, "TEST0");
    sched_AddProc(&testTask_2, "TEST1");
    sched_AddProc(&testTask_3, "TEST2");
    sched_AddProc(&testTask_4, "TEST3");
    sched_AddProc(&testTask_5, "TEST4");
    sched_AddProc(&testTask_6, "TEST5");
    sched_AddProc(&testTask_7, "TEST6");
    sched_AddProc(&testTask_8, "TEST7");
    sched_AddProc(&testTask_9, "TEST8");


}