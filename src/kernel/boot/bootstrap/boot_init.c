#include <kernel/boot/bootstrap/boot_init.h>

#include <kernel/boot/init/mem/mem.h>
#include <kernel/boot/init/init.h>

#include <kernel/boot/boot_drivers/vga_text/vga_text.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#include <kernel/boot/bootstrap/descriptor_tables/gdt/gdt.h>
#include <kernel/kernelMain.h>

multiboot_info_t* mbd;
unsigned int magic;



void Start(multiboot_info_t* _mbd, unsigned int _magic) {
    b_GDT_Initialize();
    magic = _magic;
    mbd = _mbd;
    b_sc_clear();

    b_sc_kprintf("Booting %s", OSNAME);
    b_sc_kprintf("Version: %s", OSVERSION);
    


    b_sc_kprintf("Available system memory: %i Bytes (%iKiB, %iMiB)", mbd->mem_upper*1024, mbd->mem_upper, mbd->mem_upper/1024);
    if(mbd->mem_upper < 32*1024) {
        // A lot of print statements lol


        // Warning about low memory

        b_sc_kprintf("Not enough memory to boot AdwiduOS! This machine will not do it :(");
        b_sc_kprintf("Its not the 1990s anymore...");
        b_sc_kprintf("why are you trying to boot on a system with less than 32MiB of RAM?");
        b_sc_kprintf("Why do you even have such a bad system?");
        b_sc_kprintf("");
        b_sc_kprintf("Seriously, get a better PC. Its not that expensive.");
        b_sc_kprintf("you can even get a used laptop for like 50 bucks");
        b_sc_kprintf("if you do some research");
        b_sc_kprintf("");
        b_sc_kprintf("wait.. is this a VM?");
        b_sc_kprintf("if so, thats probably why you have so little RAM.");
        b_sc_kprintf("Please allocate at least 32MiB of RAM to the VM.");
        b_sc_kprintf("");
        b_sc_kprintf("And in case this is an experiment:");
        b_sc_kprintf("i will refuse to boot until i have at least 32MiB of USABLE RAM.");
        b_sc_kprintf("Consider giving the VM at LEAST 128MiB to be able");
        b_sc_kprintf("to actually do anything lol");
        b_sc_kprintf("");
        b_sc_kprintf("And if it is a real system...");
        b_sc_kprintf("Why? just why?");
        b_sc_kprintf("");
        b_sc_kprintf("Remember: Don't download RAM from the internet. Unless you want");
        b_sc_kprintf("to give your computer a virus, and scammers your information.");
        for(int i = 0; i < 0xFFFFFFFF; i++);
        for(int i = 0; i < 0xFFFFFFFF; i++);
        for(int i = 0; i < 0xFFFFFFFF; i++);
        for(int i = 0; i < 0xFFFFFFFF; i++);

        // Shrek ascii art
        // Shrek is love, Shrek is life
        b_sc_clear();
        b_sc_kprintf("./'\\        ..@@@..               ");
        b_sc_kprintf(" (| x.   ./%%%%%%%%%%%%%%%%%%%%.            ");
        b_sc_kprintf("    '...--..\"\"%%%%%%%%%%%%%%.           ");
        b_sc_kprintf("     ....  \"\"..%%%%%%%%%%xx%%%%         ");
        b_sc_kprintf("    .::. .:\".. %%%%:::%%:%%   .:%%:   ");
        b_sc_kprintf("   .%%%%%%%%%%%%%%%%%%==%%%%::::%%%%%%:%%.(%%%%   ");
        b_sc_kprintf("  .:.\":=x=\" \":%%%%%%%%%%==%%%%%%%%\"       ");
        b_sc_kprintf("  %%%%%%:  %%%%..-==%%%%%%%%%%%%%%%%%%%%|       ");
        b_sc_kprintf("  \":\"   ::%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%|       ");
        b_sc_kprintf("        \":%%%%:%%%%%%%%%%%%%%%%%%%%%%%%|       ");
        b_sc_kprintf("         .%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%        ");
        b_sc_kprintf("       ..%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%        ");
        b_sc_kprintf("       %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%        ");
        b_sc_kprintf("        .%%%%%%%%%%%%%%%%%%%%%%%%%%==          ");
        b_sc_kprintf("          \"\"=xxxx\"\"               ");
        b_sc_kprintf("");
        b_sc_kprintf("");
        b_sc_kprintf("SHREK IS LOVE. SHREK IS LIFE.");


        while(1);
    }




    mem_manager_data_t * mmdat;
    mmdat = init_mem_man(mbd); 
    
    b_sc_kprintf("");
    b_sc_kprintf("Paging is enabled!, trying to jump from prekernel to main");
    
    //for(int i = 0; i < 0xFFFFFFFF; i++);
    // test kMain
    if(((uint32_t*)kMain)[0] == 0x83E58955) {
        b_sc_kprintf("Hey! kMain seems like a valid function!");
        sc_clear();
        kMain(mbd, mmdat);
    }
    else {
        b_sc_kprintf("kMain does not seem like a valid function! Halting!");
    }



    while(1);
}