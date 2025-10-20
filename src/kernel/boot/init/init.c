#include <kernel/boot/init/mem/mem.h>
#include <kernel/boot/init/idt/idt.h>
#include <kernel/boot/init/gdt/gdt.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>


void Initialize_dts() {
    
    GDT_Initialize();
    IDT_Initialize();
}
void Initialize_mustInit_drivers() {
    __asm__ __volatile__ ("cli");
    //sysclock_init();
    //ps2kb_init();
    //ps2ms_init();
}