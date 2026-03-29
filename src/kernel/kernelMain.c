
// Init includes
#include <kernel/kernelMain.h>
#include <kernel/core/DTs/gdt/gdt.h>
#include <kernel/core/DTs/idt/idt.h>
#include <kernel/mem/mem.h>

// Driver/Core includes
#include <kernel/core/mem/kstdmem.h>
#include <kernel/core/mem/freeIDpages.h>
#include <kernel/core/sched/sched.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>

#include <testTasks/tasks.h>

void* v_mbd;
void* v_mmdat;
tty_handle_t* tty;

void kMain(void* _mbd,void* _mmdat) {
    v_mbd = _mbd;
    v_mmdat = _mmdat;

    disable_interrupts();

    mem_migrate(v_mmdat); 

    GDT_Initialize();
    IDT_Initialize();
    tty = tty_get_new_handle();
    sysclock_init();



    sched_Initialize();
    sched_AddProc(&sched_ZombieCatcher, "zombieCatcher");
    sched_AddProc(&kWorker_init, "kWorker_0INIT");
    enable_interrupts();
    
    while(1) {
        halt_cpu();
    }
}

void kWorker_init() {
    disable_interrupts();
    tty->current_screen_color = SCR_C_BLACK << 8 | SCR_C_BWHITE;
    tty_clear(tty);
    kprintf("Welcome to %s!\n", OSNAME);
    kprintf("Loading version: %s\n", OSVERSION);
    kprintf("Build Date: %s\n", OSBUILDDATE);
    
    kprintf("MMU data: \n\tPointer: 0x%x\n\tFreelist head: 0x%x\n\tPage dir: 0x%x\n\tPage tab: 0x%x\n", v_mmdat, ((mmu_data_t*)v_mmdat)->freelist_head, ((mmu_data_t*)v_mmdat)->PageDirectory, ((mmu_data_t*)v_mmdat)->PageTables);
    kprintf("GDT: 0x%x\nIDT: 0x%x\n", GDT_Get_addr(), IDT_Get_addr());
    kprintf("\nSystem bounds:\n\tPhys start: 0x%x, Phys end: 0x%x\n\tVirt start: 0x%x, Virt end: 0x%x\n\tVirt start (Phys): 0x%x, Virt end (Phys): 0x%x\n\tVirt end (align): 0x%x\n", kernel_physical_start, kernel_physical_end, kernel_virtual_start, kernel_virtual_end, kernel_virtual_physical_start, kernel_virtual_physical_end, aligned_kernel_virtual_end);
    sc_poll_tty_buf();



    
    freeIDPages();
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
    enable_interrupts();

    kprintf("Scheduler....\n");
    kprintf("Trying first tests....\n");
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
    sched_AddProc(&testTask_A, "TEST9");


}