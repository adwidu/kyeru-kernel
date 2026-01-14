ENTRY(loader)

PROVIDE(kernel_physical_start = 0x00100000);
PROVIDE(kernel_virtual_start = 0xC0000000);

SECTIONS {

    /* Multiboot header is physically at 0x00100000 */
    . = kernel_physical_start;
    .multiboot : AT(0x00100000) {
        KEEP(*(.multiboot))
    }

    .boot : {
        KEEP(build/kernel/boot/grub/grub_entry.asm.o(*.text))
        KEEP(build/kernel/boot/bootstrap/boot_init.c.o(*.text))
        KEEP(build/kernel/boot/bootstrap/cpuio.c.o(*.text))
        KEEP(build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(*.text))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstring.c.o(*.text))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(*.text))
        KEEP(build/kernel/boot/bootstrap/gdt/gdt.c.o(*.text))
        KEEP(build/kernel/boot/bootstrap/gdt/gdt.asm.o(*.text))
        KEEP(build/kernel/boot/init/mem/b_mem.c.o(*.text))
    }
    
    .b_bss : {


        KEEP(build/kernel/boot/grub/grub_entry.asm.o(*.bss))
        KEEP(build/kernel/boot/bootstrap/boot_init.c.o(*.bss))
        KEEP(build/kernel/boot/bootstrap/cpuio.c.o(*.bss))
        KEEP(build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(*.bss))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstring.c.o(*.bss))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(*.bss))
        KEEP(build/kernel/boot/bootstrap/gdt/gdt.c.o(*.bss))
        KEEP(build/kernel/boot/bootstrap/gdt/gdt.asm.o(*.bss))
        KEEP(build/kernel/boot/init/mem/b_mem.c.o(*.bss))

    }
    .b_rodata : { 
        B_RODATA_POS = .;
        KEEP(build/kernel/boot/grub/grub_entry.asm.o(*.rodata))
        KEEP(build/kernel/boot/bootstrap/boot_init.c.o(*.rodata))
        KEEP(build/kernel/boot/bootstrap/cpuio.c.o(*.rodata))
        KEEP(build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(*.rodata))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstring.c.o(*.rodata))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(*.rodata))
        KEEP(build/kernel/boot/bootstrap/gdt/gdt.c.o(*.rodata))
        KEEP(build/kernel/boot/init/mem/b_mem.c.o(*.rodata))
    }
    .b_data : { 
        KEEP(build/kernel/boot/grub/grub_entry.asm.o(*.data))
        KEEP(build/kernel/boot/bootstrap/boot_init.c.o(*.data))
        KEEP(build/kernel/boot/bootstrap/cpuio.c.o(*.data))
        KEEP(build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(*.data))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstring.c.o(*.data))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(*.data))
        KEEP(build/kernel/boot/bootstrap/gdt/gdt.c.o(*.data))
        KEEP(build/kernel/boot/init/mem/b_mem.c.o(*.data))

    }
    .b_eh_frame : {
        KEEP(build/kernel/boot/grub/grub_entry.asm.o(*.eh_frame))
        KEEP(build/kernel/boot/bootstrap/boot_init.c.o(*.eh_frame))
        KEEP(build/kernel/boot/bootstrap/cpuio.c.o(*.eh_frame))
        KEEP(build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(*.eh_frame))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstring.c.o(*.eh_frame))
        KEEP(build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(*.eh_frame))
        KEEP(build/kernel/boot/bootstrap/gdt/gdt.c.o(*.eh_frame))
        KEEP(build/kernel/boot/bootstrap/gdt/gdt.asm.o(*.eh_frame))
        KEEP(build/kernel/boot/init/mem/b_mem.c.o(*.eh_frame))
    }

    PROVIDE(kernel_physical_end = . );

    PROVIDE(kernel_virtual_physical_start = ( (kernel_physical_end + 0x1000) & 0xFFFFF000 ) );
    . = kernel_virtual_start;

    .text : AT(kernel_virtual_physical_start) {
        *(.text*)
    }

    .rodata : {
        *(.rodata*)
    }

    .data : {
        *(.data*)
    }

    .eh_frame : {
        *(.eh_frame*)
    }

    .bss : {
        *(COMMON)
        *(.bss*)
    }



    PROVIDE(kernel_virtual_end = .);
    PROVIDE(kernel_virtual_physical_end = . - kernel_virtual_start+kernel_virtual_physical_start);
    . = . + 0x1000 & 0xFFFFF000; /* align to next page */

    PROVIDE(aligned_kernel_virtual_end = ((. + 0x1000 - 1) & 0xFFFFF000));
   

}
