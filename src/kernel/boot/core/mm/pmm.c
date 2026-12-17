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

#include <kernel/boot/core/mm/pmm.h>
#include <kernel/boot/grub/multiboot.h>

#include <kernel/boot/drivers/vgaText/vgaText.h>

#include <kernel/boot/drivers/mem/bstdmem.h>


void* _bitmap;
size_t _bitmapSize;
size_t _bitmapBytes;
size_t _baseAddr;
void b_pmm_init(void* bitmap, size_t memSize, size_t baseAddr) {
    _bitmap = (uint8_t*)((size_t)bitmap);
    _bitmapBytes = (memSize / PAGE_SIZE) / 8;
    _bitmapSize = (memSize / PAGE_SIZE) + (memSize % PAGE_SIZE != 0 ? 1 : 0);
    _baseAddr = baseAddr;
    
    b_sc_kprintf("[PMM] Base: 0x%x", _baseAddr);
    b_sc_kprintf("[PMM] MemSize Size: 0x%x", memSize);
    b_sc_kprintf("[PMM] Bitmap Size: 0x%x Pages 0x%x Bytes (%i Bytes)", _bitmapSize, _bitmapBytes, _bitmapBytes);
    b_sc_kprintf("[PMM] Bitmap Bounds: 0x%x - 0x%x", _bitmap, _bitmap + _bitmapBytes);

    for(size_t i = (size_t)_bitmap; i < (size_t)_bitmap + _bitmapBytes; ) {
        if(i+4 > (size_t)_bitmap+_bitmapBytes) {
            #if DEBUG_LEVEL >= 5
                b_sc_kprintf("[PMM] Cleaning block: 0x%x", i);
            #endif
            b_memset((void*)i, 0x0, 4);
            i++;
        }
        else {
            #if DEBUG_LEVEL >= 5
                b_sc_kprintf("[PMM] Cleaning blocks: 0x%x - 0x%x", i, i+12);
            #endif
            b_memset((void*)i, 0x0, 12);
            i+=12;
        }
    }
    for(size_t i = 0; i < ((_bitmapSize) & 0xFFFFF000); i += PAGE_SIZE)
        b_pmm_alloc(((size_t)bitmap)+i);
}

void b_pmm_alloc(size_t addr) {
    if(addr < _baseAddr) return;
    addr = addr-_baseAddr;

    size_t byte = addr >> 12;

    size_t bit = byte % 8;
    byte /= 8; 

    #if DEBUG_LEVEL >= 5
    b_sc_kprintf("[PMM] Allocating: Addr: 0x%x B: %d, b: %d", addr, byte, bit);
    #endif
    
    ((uint8_t*)_bitmap)[byte] |= (1 << bit);

    #if DEBUG_LEVEL >= 5
    b_sc_kprintf("[PMM] Resulting word: 0x%x = 0x%x",addr, ((uint8_t*)_bitmap)[byte]);
    #endif

}


size_t b_pmm_get_base_addr() {
    return _baseAddr;
}
