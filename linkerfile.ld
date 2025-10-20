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
        *(.boot)
        KEEP(build/boot/b_init.o(*.text))
        KEEP(build/boot/b_cpuio.o(*.text))
        KEEP(build/boot/b_vga_text_driver.o(*.text))
        KEEP(build/boot/b_kstring.o(*.text))
        KEEP(build/boot/b_kstdmem.o(*.text))
        KEEP(build/boot/b_idt.o(*.text))
        KEEP(build/boot/b_gdt.o(*.text))
        KEEP(build/boot/_b_idt.o(*.text))
        KEEP(build/boot/_b_gdt.o(*.text))
        KEEP(build/boot/b_int_handle.o(*.text))
        KEEP(build/boot/_b_int_handle.o(*.text))
        KEEP(build/boot/b_mem.o(*.text))
    }
    
    .b_bss : {

        KEEP(build/boot/boot.o(*COMMON))
        KEEP(build/boot/b_init.o(*COMMON))
        KEEP(build/boot/b_cpuio.o(*COMMON))
        KEEP(build/boot/b_vga_text_driver.o(*COMMON))
        KEEP(build/boot/b_kstring.o(*.COMMON))
        KEEP(build/boot/b_kstdmem.o(*COMMON))
        KEEP(build/boot/b_idt.o(*COMMON))
        KEEP(build/boot/b_gdt.o(*COMMON))
        KEEP(build/boot/_b_idt.o(*COMMON))
        KEEP(build/boot/_b_gdt.o(*COMMON))
        KEEP(build/boot/b_int_handle.o(*COMMON))
        KEEP(build/boot/_b_int_handle.o(*COMMON))
        KEEP(build/boot/b_mem.o(*COMMON))

        KEEP(build/boot/boot.o(*.bss))
        KEEP(build/boot/b_init.o(*.bss))
        KEEP(build/boot/b_cpuio.o(*.bss))
        KEEP(build/boot/b_vga_text_driver.o(*.bss))
        KEEP(build/boot/b_kstring.o(*.bss))
        KEEP(build/boot/b_kstdmem.o(*.bss))
        KEEP(build/boot/b_idt.o(*.bss))
        KEEP(build/boot/b_gdt.o(*.bss))
        KEEP(build/boot/_b_idt.o(*.bss))
        KEEP(build/boot/_b_gdt.o(*.bss))
        KEEP(build/boot/b_int_handle.o(*.bss))
        KEEP(build/boot/_b_int_handle.o(*.bss))
        KEEP(build/boot/b_mem.o(*.bss))

    }
    .b_rodata : { 
        B_RODATA_POS = .;
        KEEP(build/boot/b_init.o(*.rodata))
        KEEP(build/boot/b_cpuio.o(*.rodata))
        KEEP(build/boot/b_vga_text_driver.o(*.rodata))
        KEEP(build/boot/b_kstring.o(*.rodata))
        KEEP(build/boot/b_kstdmem.o(*.rodata))
        KEEP(build/boot/b_idt.o(*.rodata))
        KEEP(build/boot/b_gdt.o(*.rodata))
        KEEP(build/boot/_b_idt.o(*.rodata))
        KEEP(build/boot/_b_gdt.o(*.rodata))
        KEEP(build/boot/b_int_handle.o(*.rodata))
        KEEP(build/boot/_b_int_handle.o(*.rodata))
        KEEP(build/boot/b_mem.o(*.rodata))
    }
    .b_data : { 
        KEEP(build/boot/b_init.o(*.data))
        KEEP(build/boot/b_cpuio.o(*.data))
        KEEP(build/boot/b_vga_text_driver.o(*.data))
        KEEP(build/boot/b_kstring.o(*.data))
        KEEP(build/boot/b_kstdmem.o(*.data))
        KEEP(build/boot/b_idt.o(*.data))
        KEEP(build/boot/b_gdt.o(*.data))
        KEEP(build/boot/_b_idt.o(*.data))
        KEEP(build/boot/_b_gdt.o(*.data))
        KEEP(build/boot/b_int_handle.o(*.data))
        KEEP(build/boot/_b_int_handle.o(*.data))
        KEEP(build/boot/b_mem.o(*.data))

    }
    .b_eh_frame : {
        KEEP(build/boot/b_init.o(*.eh_frame))
        KEEP(build/boot/b_cpuio.o(*.eh_frame))
        KEEP(build/boot/b_vga_text_driver.o(*.eh_frame))
        KEEP(build/boot/b_kstring.o(*.eh_frame))
        KEEP(build/boot/b_kstdmem.o(*.eh_frame))
        KEEP(build/boot/b_idt.o(*.eh_frame))
        KEEP(build/boot/b_gdt.o(*.eh_frame))
        KEEP(build/boot/_b_idt.o(*.eh_frame))
        KEEP(build/boot/_b_gdt.o(*.eh_frame))
        KEEP(build/boot/b_int_handle.o(*.eh_frame))
        KEEP(build/boot/_b_int_handle.o(*.eh_frame))
        KEEP(build/boot/b_mem.o(*.eh_frame))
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
