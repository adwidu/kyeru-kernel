/*
 * SPDX-FileCopyrightText: 2026 Adwidu
 * SPDX-License-Identifier: GPL-2.0-only
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, version 2 of the License.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <https://www.gnu.org/licenses/>.
 */

ENTRY(b_loader)

PROVIDE(KERNEL_PHYSICAL_START = 0x00100000);
PROVIDE(KERNEL_VIRTUAL_START = 0xC0000000);

SECTIONS {

    /* Multiboot header is physically at 0x00100000 */
    . = KERNEL_PHYSICAL_START;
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
        
        ./build/kernel/boot/drivers/com0/com0.c.o(.text)
        ./build/kernel/boot/drivers/vgaText/vgaText.c.o(.text)
        ./build/kernel/boot/drivers/mem/bstdmem.c.o(.text)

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
        
        ./build/kernel/boot/drivers/com0/com0.c.o(.rodata)
        ./build/kernel/boot/drivers/vgaText/vgaText.c.o(.rodata)
        ./build/kernel/boot/drivers/mem/bstdmem.c.o(.rodata)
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
        
        ./build/kernel/boot/drivers/com0/com0.c.o(.data)
        ./build/kernel/boot/drivers/vgaText/vgaText.c.o(.data)
        ./build/kernel/boot/drivers/mem/bstdmem.c.o(.data)
    }
    . = ALIGN(0x1000);
    PROVIDE(KERNEL_BBSS = . );
    
    .b_bss : {
        ./build/kernel/boot/grub/grub_entry.asm.o(.bss)

        ./build/kernel/boot/init.c.o(.bss)
        ./build/kernel/boot/cpuio.c.o(.bss)

        ./build/kernel/boot/core/gdt/gdt.c.o(.bss)
        ./build/kernel/boot/core/gdt/gdt.asm.o(.bss)

        ./build/kernel/boot/core/mm/vmm.c.o(.bss)
        ./build/kernel/boot/core/mm/pmm.c.o(.bss)
        ./build/kernel/boot/core/meminit.c.o(.bss)
        
        ./build/kernel/boot/drivers/com0/com0.c.o(.bss)
        ./build/kernel/boot/drivers/vgaText/vgaText.c.o(.bss)
        ./build/kernel/boot/drivers/mem/bstdmem.c.o(.bss)
    }

    PROVIDE(KERNEL_PHYSICAL_END = . );

    PROVIDE(KERNEL_VIRTUAL_PHYSICAL_START = ( (KERNEL_PHYSICAL_END + 0x1000) & 0xFFFFF000 ) );
    . = KERNEL_VIRTUAL_START;

    /* Virtual kernel sections - everything else */
    .text : AT(KERNEL_VIRTUAL_PHYSICAL_START) {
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

    PROVIDE(KERNEL_VIRTUAL_END = .);
    PROVIDE(KERNEL_VIRTUAL_PHYSICAL_END = . - KERNEL_VIRTUAL_START+KERNEL_VIRTUAL_PHYSICAL_START);
    . = (. + 0x1000) & 0xFFFFF000; /* align to next page */

    PROVIDE(ALIGNED_KERNEL_VIRTUAL_END = ((. + 0x1000 - 1) & 0xFFFFF000));
}