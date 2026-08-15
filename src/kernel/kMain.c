// Include just for init debugging
#include <kernel/boot/drivers/vga_text/vga_text.h>

// Init includes
#include <kernel/kMain.h>
#include <kernel/core/DTs/gdt/gdt.h>
#include <kernel/core/DTs/idt/idt.h>

// Driver/Core includes
#include <kernel/core/mm/vmm.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/core/mm/memUtils/memUtils.h>
#include <kernel/core/sched/sched.h>
#include <kernel/core/syscall/syscall.h>

#include <kernel/core/file/file.h>

#include <kernel/core/sched/process/process.h>

#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>

#include <kernel/drivers/abstract/kDevice/kDevice.h>

#include <kernel/drivers/direct/ps2/ps2.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>

// Multiboot.h
#include <kernel/boot/grub/multiboot.h>

#include <testTasks/tasks.h>
tty_handle_t* tty;
void kMain(size_t memSize, void* bitmap, size_t basePhAddr) {
    cli();


    b_sc_kprintf("On kernel main!");
    b_sc_kprintf("Detected memory: %i", memSize);

    vmm_mmmigrate(bitmap, memSize, basePhAddr);
    b_sc_kprintf("VMM fully migrated, initializing heap");

    kHeap_init(memSize);

    b_sc_kprintf("Heap initialized");

    gdt_init();
    idt_init();
    
    b_sc_kprintf("GDT/IDT fully migrated");

    b_sc_kprintf("Starting kLogger");

    kLogger_init();
    kLogger_set_logger("KERNEL (INIT2)");
    tty_log_kprintf(1);
    b_sc_kprintf("--------STARTING INIT PHASE 2--------");

    kLog("Started kLogger");
    kDevice_init();

    tty = tty_get_new_handle();
    sysclock_init();
    kprintf("Created new TTY handle and initialized sysclock\n");
    kprintf("TTY handle bounds: 0x%x - 0x%x\n", tty, (size_t)tty+sizeof(tty_handle_t) );

    sched_init();
    kprintf("Initialized scheduler\n");

    sched_add_proc(process_create(&dummy_task, "dummyProc"));    


    sched_add_proc(process_create(&sched_zombie_catcher, "zombieCatcher"));    
    kprintf("Created zombieCatcher\n");

    sched_add_proc(process_create(&kWorker_init, "kWorker_0INIT"));
    kprintf("Created kWorker0\n");




    kprintf("Added init processes, handing off to scheduler...\n");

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
    kprintf("Welcome to %s!\n", OSNAME);
    kprintf("Loading version: %s\n", OSVERSION);
    kprintf("Build Date: %s\n", OSBUILDDATE);

    vmm_free_id_pages();
    
    kprintf("Initializing kDevices\n");

    kprintf("Registering PS2 driver\n");
    
    kDevice_t* ps2KDevice = kmalloc(sizeof(kDevice_t));
    
    ps2KDevice->name = "PS/2 Controller";
    ps2KDevice->type = KDEVICE_TYPE_PS2_CONTROLLER;
    ps2KDevice->init = &ps2_init;

    kDevice_register(ps2KDevice);
    tty_log_kprintf(0);
    syscall_init();
    kprintf("Adding echo process\n");
    
    process_t* echotest = process_create(&test_task_1, "ECHOTEST");

    sched_add_proc(echotest);
    sti();
    while(1) {
        ((file_t*)(echotest->task->fds[0]))->fileOps.write(echotest->task->fds[0], 14, "Hello world!\n");
    }


}
void dummy_task() {
    interrupt(0x20);
    return;
}