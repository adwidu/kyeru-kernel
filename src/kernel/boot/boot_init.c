#include <kernel/boot/boot_init.h>

#include <kernel/mem/mem.h>

#include <kernel/boot/drivers/vga_text/vga_text.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#include <kernel/boot/gdt/gdt.h>
#include <kernel/kernelMain.h>

multiboot_info_t* mbd;
uint32_t magic;


// First function in C in the kernel. Enable paging and jump to high half
void Start(multiboot_info_t* _mbd, uint32_t _magic) {

    b_GDT_Initialize();


    magic = _magic;
    mbd = _mbd;

    if(magic != MULTIBOOT_BOOTLOADER_MAGIC) {
        // Something went horribly wrong
        // Change screen color to red with black text
        uint16_t* scPointer = (uint16_t*)0xB8000;

        // Prepare color mask
        uint8_t color = 0xFF;

        uint16_t dat = color << 8| 0x00;
        for(int i = 0; i < MAX_COLUMNS * MAX_ROWS; i++) {
            scPointer[i] |= dat;
        }
        
        // Apply color mask
        color = 0xCF; 
        dat = color << 8| 0xFF;
        for(int i = 0; i < MAX_COLUMNS * MAX_ROWS; i++) {
            scPointer[i] &= dat;
        }
        scPointer = (uint16_t*)0xB8000;

        while(1);
    }

    b_sc_clear();

    b_sc_kprintf("Booting %s", OSNAME);
    b_sc_kprintf("Version: %s", OSVERSION);
    b_sc_kprintf("Debug busywait: 0x%x", DEBUGWAIT);
    
    b_sc_kprintf("Available system memory: %i Bytes (%iKiB, %iMiB)", mbd->mem_upper*1024, mbd->mem_upper, mbd->mem_upper/1024);
    if(mbd->mem_upper < 16*1024) {
        b_sc_kprintf("Not enough memory to boot AdwiduOS! This machine will not do it :(");
        while(1);
    }


    // Memory manager init
    void* _freelist = b_mmu_init(mbd); 
    
    b_sc_kprintf("");
    b_sc_kprintf("Paging is enabled!, trying to jump from prekernel to main");
    
    
    // test kMain
    if(((uint32_t*)kMain)[0] == 0x83E58955) { // 0x55 0x89 0xE5 0x83 is the first 4 bytes of a standard function in x86.
        b_sc_kprintf("Hey! kMain seems like a valid function! (Valid entry magic)");
        DEBUG_STOP
        kMain(mbd, _freelist);
    }
    else {
        // Fucked up somehow
        b_sc_kprintf("kMain does not seem like a valid function! Halting!");
        b_sc_kprintf("Did we change anything in the paging setup or the linker script?");
    
    }
    while(1);
}