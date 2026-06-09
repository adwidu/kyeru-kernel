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

        ./build/kernel/boot/init.c.o(.text)
        ./build/kernel/boot/cpuio.c.o(.text)

        ./build/kernel/boot/core/gdt/gdt.c.o(.text)
        ./build/kernel/boot/core/gdt/gdt.asm.o(.text)

        ./build/kernel/boot/core/mm/vmm.c.o(.text)
        ./build/kernel/boot/core/mm/pmm.c.o(.text)
        ./build/kernel/boot/core/meminit.c.o(.text )
        
        ./build/kernel/boot/drivers/vga_text/vga_text.c.o(.text)
        ./build/kernel/boot/drivers/mem/kstdmem.c.o(.text)

    }
    
    .b_rodata : { 

        ./build/kernel/boot/grub/grub_entry.asm.o(.rodata)

        ./build/kernel/boot/init.c.o(.rodata)
        ./build/kernel/boot/cpuio.c.o(.rodata)

        ./build/kernel/boot/core/gdt/gdt.c.o(.rodata)
        ./build/kernel/boot/core/gdt/gdt.asm.o(.rodata)

        ./build/kernel/boot/core/mm/vmm.c.o(.rodata)
        ./build/kernel/boot/core/mm/pmm.c.o(.rodata)
        ./build/kernel/boot/core/meminit.c.o(.rodata)
        
        ./build/kernel/boot/drivers/vga_text/vga_text.c.o(.rodata)
        ./build/kernel/boot/drivers/mem/kstdmem.c.o(.rodata)
    }
    
    .b_data : { 

        ./build/kernel/boot/grub/grub_entry.asm.o(.data)

        ./build/kernel/boot/init.c.o(.data)
        ./build/kernel/boot/cpuio.c.o(.data)

        ./build/kernel/boot/core/gdt/gdt.c.o(.data)
        ./build/kernel/boot/core/gdt/gdt.asm.o(.data)

        ./build/kernel/boot/core/mm/vmm.c.o(.data)
        ./build/kernel/boot/core/mm/pmm.c.o(.data)
        ./build/kernel/boot/core/meminit.c.o(.data)
        
        ./build/kernel/boot/drivers/vga_text/vga_text.c.o(.data)
        ./build/kernel/boot/drivers/mem/kstdmem.c.o(.data)
    }
    
    .b_bss : {
        ./build/kernel/boot/grub/grub_entry.asm.o(.bss)

        ./build/kernel/boot/init.c.o(.bss)
        ./build/kernel/boot/cpuio.c.o(.bss)

        ./build/kernel/boot/core/gdt/gdt.c.o(.bss)
        ./build/kernel/boot/core/gdt/gdt.asm.o(.bss)

        ./build/kernel/boot/core/mm/vmm.c.o(.bss)
        ./build/kernel/boot/core/mm/pmm.c.o(.bss)
        ./build/kernel/boot/core/meminit.c.o(.bss)
        
        ./build/kernel/boot/drivers/vga_text/vga_text.c.o(.bss)
        ./build/kernel/boot/drivers/mem/kstdmem.c.o(.bss)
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