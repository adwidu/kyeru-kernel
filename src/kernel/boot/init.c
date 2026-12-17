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

#include <kernel/boot/init.h>

#include <kernel/boot/drivers/com0/com0.h>

#include <kernel/boot/drivers/vgaText/vgaText.h>

#include <kernel/boot/core/gdt/gdt.h>
#include <kernel/boot/core/meminit.h>
#include <kernel/boot/core/mm/pmm.h>

#include <kernel/kMain.h>

multiboot_info_t* mbd;
uint32_t magic;


// First function in C in the kernel. Enable paging and jump to high half
void b_init(multiboot_info_t* _mbd, uint32_t _magic) {

    b_gdt_init();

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
    b_sc_set_print_logger("PREKERNEL (INIT1)");
    b_com0_init();

    size_t memSize = (size_t)b_mmu_get_memsize((multiboot_info_t*)mbd);
    b_sc_clear();

    b_sc_kprintf("Booting %s", OSNAME);
    b_sc_kprintf("Version: %s", OSVERSION);
    b_sc_kprintf("Debug busywait: 0x%x", DEBUGWAIT);
    b_sc_kprintf("Debug level: %d", DEBUG_LEVEL);
    
    b_sc_kprintf("Available system memory: %i Bytes (%iKiB, %iMiB)", memSize, memSize/1024, memSize/1048576);
    if(memSize < 30*1048576) {
        b_sc_kprintf("Not enough memory to boot AdwiduOS!");
        b_sc_kprintf("This machine will not do it :(");
        while(1);
    }


    // Memory manager init
    void* bitmap = b_mmu_init(mbd); 
    
    b_sc_kprintf("");
    
    
    // test kMain
    if(((uint32_t*)kMain)[0] << 8 == 0xE5895500) { // 0x55 0x89 0xE5 0x83 is the first 4 bytes of a standard function in x86.
        b_sc_kprintf("Paging is enabled!, kMain is Valid");
        kMain((size_t)b_mmu_get_memsize(mbd), bitmap, b_pmm_get_base_addr());
    }
    else {
        // Fucked up somehow
        b_sc_kprintf("Paging is enabled!, kMain is not Valid");
        b_sc_kprintf("kMain does not seem like a valid function! Halting!");
        b_sc_kprintf("Did we change anything in the paging setup or the linker script?");
    
    }
    while(1);
}