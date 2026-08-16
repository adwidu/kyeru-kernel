// Include just for init debugging
#include <kernel/boot/drivers/vga_text/vga_text.h>

// Init includes
#include <kernel/kMain.h>
#include <kernel/core/DTs/gdt/gdt.h>
#include <kernel/core/DTs/idt/idt.h>

// Driver/Core includes
#include <kernel/core/mm/vmm.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <lib/string.h>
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
    b_sc_kprintf("--------STARTING INIT PHASE 2--------");

    kLog("Started kLogger");
    kDevice_init();

    sysclock_init();
    kLog("Initialized sysclock\n");

    sched_init();
    kLog("Initialized scheduler\n");

    sched_add_proc(process_create(&dummy_task, "dummyProc"));    


    sched_add_proc(process_create(&sched_zombie_catcher, "zombieCatcher"));    
    kLog("Created zombieCatcher\n");
    
    sched_add_proc(process_create(&kWorker_init, "kWorker0_INIT"));
    
    kLog("Created kWorker0\n");




    kLog("Added init processes, handing off to scheduler...\n");

    sti();
    
    while(1) {

        halt_cpu();
    }
}

void kWorker_init() {
    cli();
    kLogger_set_logger("KERNEL [KWORKER0] (INIT3)");
    kLog("Welcome to %s!\n", OSNAME);
    kLog("Loading version: %s\n", OSVERSION);
    kLog("Build Date: %s\n", OSBUILDDATE);

    vmm_free_id_pages();
    
    kLog("Initializing kDevices\n");

    kLog("Registering PS2 driver\n");
    
    kDevice_t* ps2KDevice = kmalloc(sizeof(kDevice_t));
    
    ps2KDevice->name = "PS/2 Controller";
    ps2KDevice->type = KDEVICE_TYPE_PS2_CONTROLLER;
    ps2KDevice->init = &ps2_init;
    kDevice_register(ps2KDevice);

    syscall_init();
    kLog("Creating framebuffer console\n");
    kDevice_t* vgaFrameBuffer = kmalloc(sizeof(kDevice_t));
    vgaFrameBuffer->name = "Console Screen";
    vgaFrameBuffer->type = KDEVICE_TYPE_TTY;
    vgaFrameBuffer->init = &vga_init;
    vgaFrameBuffer->write = &vga_write;
    vgaFrameBuffer->read = &vga_read;
    vgaFrameBuffer->control = &vga_control;
    kDevice_register(vgaFrameBuffer);
    
    kLog("Creating tty\n");
    kDevice_t* tty = kmalloc(sizeof(kDevice_t));
    tty->name = "TTY";
    tty->type = KDEVICE_TYPE_TTY;
    tty->init = &tty_init;
    kDevice_register(tty);

    tty_set_backend(tty,vgaFrameBuffer);

    kLog("Adding echo process\n");
    
    process_t* echotest = process_create(&test_task_1, "ECHOTEST");
    tty_hook_stdio(tty, echotest);
    
    sched_add_proc(echotest);
    sti();
    while(1) {
        halt_cpu();
    }


}
void dummy_task() {
    interrupt(0x20);
    return;
}