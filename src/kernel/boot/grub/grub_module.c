#include <kernel/boot/grub/grub_module.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

void call_grub_module(grub_module module) {
    if (module) {
        ((grub_module)module)();
    } else {
        sc_kprintf("GRUB module address is NULL");
    }
}