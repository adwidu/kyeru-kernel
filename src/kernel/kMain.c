// Include just for init debugging
#include <kernel/boot/drivers/vgaText/vgaText.h>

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
#include <kernel/core/vfs/vfs.h>
#include <kernel/drivers/abstract/fs/fs.h>

#include <kernel/core/sched/process/process.h>

#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>

#include <kernel/drivers/abstract/kDevice/kDevice.h>

#include <kernel/drivers/direct/ps2/ps2.h>
#include <kernel/drivers/direct/vgaText/vgaText.h>
#include <kernel/drivers/direct/sysClock/sysClock.h>

// Multiboot.h
#include <kernel/boot/grub/multiboot.h>

#include <testTasks/tasks.h>
char mensajitoesposam[] = {0b01110100, 0b01100101, 0b00100000, 0b01100001, 0b01101101, 0b01101111, 0x0};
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


    b_sc_kprintf("--------STARTING INIT PHASE 2--------");
    kLogger_init();
    kLogger_set_logger("KERNEL (INIT2)");
    kLog("Started kLogger");


    kLog("Starting VFS");
    
    // init root:
    vfs_init(ramfs_init_partition(4096));
    
    #if DEBUG    
    test_vfs();
    #endif

    kLog("Starting KDevice subsystem");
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
    kLog("--------STARTING INIT PHASE 3--------\n");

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

    kLog("Registering PS2 driver\n");
    
    kDevice_t* ps2KDevice = kmalloc(sizeof(kDevice_t));
    
    ps2KDevice->name = "PS/2 Controller";
    ps2KDevice->type = KDEVICE_TYPE_HUB;
    ps2KDevice->init = &ps2_init;
    kDevice_register(ps2KDevice);

    syscall_init();
    kLog("Creating framebuffer console\n");
    kDevice_t* vgaFrameBuffer = kmalloc(sizeof(kDevice_t));
    vgaFrameBuffer->name = "Console Screen";
    vgaFrameBuffer->type = KDEVICE_TYPE_VGA;
    vgaFrameBuffer->init = &vga_init;
    vgaFrameBuffer->write = &vga_write;
    vgaFrameBuffer->read = &vga_read;
    vgaFrameBuffer->control = &vga_control;
    kDevice_register(vgaFrameBuffer);
    
    kLog("Creating tty\n");
    kDevice_t* tty = kmalloc(sizeof(kDevice_t));
    tty->name = "TTY";
    tty->type = KDEVICE_TYPE_SOFTWARE;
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

void test_vfs() {

    // create test files!!
    vfs_create_file(vfs_lookup(NULL, "/"), "HI.TXT", 2);
    vfs_create_file(vfs_lookup(NULL, "/"), "HI2.TXT", 4);


    // Test file creation
    kLog("[VFSTEST] Do those files exist?!");
    if(vfs_lookup(NULL, "/HI.TXT") == nullptr) {
        kLog("[VFSTEST] HI.TXT DOESNT EXIST");

        while(1) {
            halt_cpu();
        }
    } else {
        kLog("[VFSTEST] HI.TXT DOES EXIST");

    }

    if(vfs_lookup(NULL, "/HI2.TXT") == nullptr) {
        kLog("[VFSTEST] HI2.TXT DOESNT EXIST");

        while(1) {
            halt_cpu();
        }
    } else {
        kLog("[VFSTEST] HI2.TXT DOES EXIST");
    }

    if(vfs_lookup(NULL, "/HI3.TXT") == nullptr) {
        kLog("[VFSTEST] HI3.TXT DOESNT EXIST");

    } else {
        kLog("[VFSTEST] HI3.TXT DOES EXIST");

        while(1) {
            halt_cpu();
        }
    }

    kLog("[VFS] REMOVING FILES!");

    
    // Test file deletion
    // Remove files
    
    vfs_remove_file(vfs_lookup(NULL, "/HI.TXT"));
    vfs_remove_file(vfs_lookup(NULL, "/HI2.TXT"));
     
    // Test
    if(vfs_lookup(NULL, "/HI.TXT") == nullptr) {
        kLog("[VFSTEST] HI.TXT DOESNT EXIST");

    } else {
        kLog("[VFSTEST] HI.TXT DOES EXIST");

        while(1) {
            halt_cpu();
        }
    }

    if(vfs_lookup(NULL, "/HI2.TXT") == nullptr) {
        kLog("[VFSTEST] HI2.TXT DOESNT EXIST");

    } else {
        kLog("[VFSTEST] HI2.TXT DOES EXIST");

        while(1) {
            halt_cpu();
        }
    }

    // Recursive removal test

    vfs_create_file(vfs_lookup(NULL, "/"), "HI", 2);
    vfs_create_file(vfs_lookup(NULL, "/HI"), "HI1.TXT", 4);
    vfs_create_file(vfs_lookup(NULL, "/HI"), "HI2.TXT", 4);
    vfs_create_file(vfs_lookup(NULL, "/HI"), "HI3.TXT", 4);
    vfs_remove_file(vfs_lookup(NULL, "/HI"));


    if(vfs_lookup(NULL, "/HI") == nullptr) {
        kLog("[VFSTEST] HI/ DOESNT EXIST");

    } else {
        kLog("[VFSTEST] HI/ DOES EXIST");

        while(1) {
            halt_cpu();
        }
    }

    if(vfs_lookup(NULL, "/HI/HI1.TXT") == nullptr) {
        kLog("[VFSTEST] HI/HI1.TXT DOESNT EXIST");

    } else {
        kLog("[VFSTEST] HI/HI1.TXT DOES EXIST");

        while(1) {
            halt_cpu();
        }
    }

    if(vfs_lookup(NULL, "/HI/HI2.TXT") == nullptr) {
        kLog("[VFSTEST] HI/HI2.TXT DOESNT EXIST");

    } else {
        kLog("[VFSTEST] HI/HI2.TXT DOES EXIST");

        while(1) {
            halt_cpu();
        }
    }

    if(vfs_lookup(NULL, "/HI/HI3.TXT") == nullptr) {
        kLog("[VFSTEST] HI/HI3.TXT DOESNT EXIST");

    } else {
        kLog("[VFSTEST] HI/HI3.TXT DOES EXIST");

        while(1) {
            halt_cpu();
        }
    }


    vfs_create_file(vfs_lookup(NULL, "/"), "HI.TXT", 2);
    vfs_write_file(vfs_lookup(NULL, "/HI.TXT"), "HI", 2);
    char* buf = kmalloc(5);

    vfs_read_file(vfs_lookup(NULL, "/HI.TXT"), &buf, 2);

    if(strcmp(buf, "HI") != 0)  {
        kLog("[VFSTEST] DIDNT WRITE TO HI.TXT");

        while(1) {
            halt_cpu();
        }
    } else {
        kLog("[VFSTEST] WROTE TO HI.TXT");

    }
    kfree(buf);
    return;
}