ENTRY(loader)

PROVIDE(kernel_physical_start = 0x00100000);
PROVIDE(kernel_virtual_start = 0xC0000000);

SECTIONS {

    /* Multiboot header is physically at 0x00100000 */
    . = kernel_physical_start;
    .multiboot : AT(0x00100000) {
        KEEP(*(.multiboot))
    }

    /* Boot code at physical addresses */
    .boot : {
        ./build/kernel/boot/grub/grub_entry.asm.o(.text)
        ./build/kernel/boot/bootstrap/boot_init.c.o(.text)
        ./build/kernel/boot/bootstrap/cpuio.c.o(.text)
        ./build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(.text)
        ./build/kernel/boot/boot_drivers/memUsage/kstring.c.o(.text)
        ./build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(.text)
        ./build/kernel/boot/bootstrap/gdt/gdt.c.o(.text)
        ./build/kernel/boot/bootstrap/gdt/gdt.asm.o(.text)
        ./build/kernel/boot/init/mem/b_mem.c.o(.text)
    }
    
    .b_rodata : { 
        B_RODATA_POS = .;
        ./build/kernel/boot/grub/grub_entry.asm.o(.rodata)
        ./build/kernel/boot/bootstrap/boot_init.c.o(.rodata)
        ./build/kernel/boot/bootstrap/cpuio.c.o(.rodata)
        ./build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(.rodata)
        ./build/kernel/boot/boot_drivers/memUsage/kstring.c.o(.rodata)
        ./build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(.rodata)
        ./build/kernel/boot/bootstrap/gdt/gdt.c.o(.rodata)
        ./build/kernel/boot/init/mem/b_mem.c.o(.rodata)
    }
    
    .b_data : { 
        ./build/kernel/boot/grub/grub_entry.asm.o(.data)
        ./build/kernel/boot/bootstrap/boot_init.c.o(.data)
        ./build/kernel/boot/bootstrap/cpuio.c.o(.data)
        ./build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(.data)
        ./build/kernel/boot/boot_drivers/memUsage/kstring.c.o(.data)
        ./build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(.data)
        ./build/kernel/boot/bootstrap/gdt/gdt.c.o(.data)
        ./build/kernel/boot/init/mem/b_mem.c.o(.data)
    }
    
    .b_bss : {
        ./build/kernel/boot/grub/grub_entry.asm.o(.bss)
        ./build/kernel/boot/bootstrap/boot_init.c.o(.bss)
        ./build/kernel/boot/bootstrap/cpuio.c.o(.bss)
        ./build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(.bss)
        ./build/kernel/boot/boot_drivers/memUsage/kstring.c.o(.bss)
        ./build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(.bss)
        ./build/kernel/boot/bootstrap/gdt/gdt.c.o(.bss)
        ./build/kernel/boot/bootstrap/gdt/gdt.asm.o(.bss)
        ./build/kernel/boot/init/mem/b_mem.c.o(.bss)
        ./build/kernel/boot/grub/grub_entry.asm.o(COMMON)
        ./build/kernel/boot/bootstrap/boot_init.c.o(COMMON)
        ./build/kernel/boot/bootstrap/cpuio.c.o(COMMON)
        ./build/kernel/boot/boot_drivers/vga_text/vga_text.c.o(COMMON)
        ./build/kernel/boot/boot_drivers/memUsage/kstring.c.o(COMMON)
        ./build/kernel/boot/boot_drivers/memUsage/kstdmem.c.o(COMMON)
        ./build/kernel/boot/bootstrap/gdt/gdt.c.o(COMMON)
        ./build/kernel/boot/bootstrap/gdt/gdt.asm.o(COMMON)
        ./build/kernel/boot/init/mem/b_mem.c.o(COMMON)
    }

    PROVIDE(kernel_physical_end = . );

    PROVIDE(kernel_virtual_physical_start = ( (kernel_physical_end + 0x1000) & 0xFFFFF000 ) );
    . = kernel_virtual_start;

    /* Virtual kernel sections - everything else */
    .text : AT(kernel_virtual_physical_start) {
        *(.text)
    }

    .rodata : {
        *(.rodata)
    }

    .data : {
        *(.data)
    }

    .bss : {
        *(.bss)
        *(COMMON)
    }

    /DISCARD/ : { *(.eh_frame*) }

    PROVIDE(kernel_virtual_end = .);
    PROVIDE(kernel_virtual_physical_end = . - kernel_virtual_start+kernel_virtual_physical_start);
    . = (. + 0x1000) & 0xFFFFF000; /* align to next page */

    PROVIDE(aligned_kernel_virtual_end = ((. + 0x1000 - 1) & 0xFFFFF000));
}