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

#include <kernel/core/mm/pmm.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/boot/drivers/vgaText/vgaText.h>



uint8_t* bitmap;
size_t bitmapSize;
size_t bitmapBytes;
size_t baseAddr;

void pmm_init(void* bmp, size_t memSize, size_t bAddr) {
    bitmap = (uint8_t*)((size_t)bmp);
    bitmapBytes = (memSize / PAGE_SIZE) / 8;
    bitmapSize = (memSize / PAGE_SIZE) + (memSize % PAGE_SIZE != 0 ? 1 : 0);
    baseAddr = bAddr;
    
    b_sc_kprintf("[PMM] Base: 0x%x", baseAddr);
    b_sc_kprintf("[PMM] MemSize Size: 0x%x", memSize);
    b_sc_kprintf("[PMM] Bitmap Size: 0x%x Pages 0x%x Bytes (%i Bytes)", bitmapSize, bitmapBytes, bitmapBytes);
    b_sc_kprintf("[PMM] Bitmap Bounds: 0x%x - 0x%x", bitmap, bitmap + bitmapBytes);

}

void pmm_free(size_t addr) {
    if(addr < baseAddr) return;
    addr = addr-baseAddr;
    size_t byte = addr >> 12;
    size_t bit = byte % 8;
    byte /= 8; 
    
    bitmap[byte] &= ~(1 << bit);
    #if DEBUG_LEVEL >= 3
    kLog("[PMM] Deallocating: Addr: 0x%x B: %d, b: %d", addr, byte, bit);
    kLog("[PMM] Resulting word: 0x%x = 0x%x",addr, ((uint8_t*)bitmap)[byte]);
    #endif

}
void pmm_alloc(size_t addr) {

    if(addr < baseAddr) return;
    #if DEBUG_LEVEL >= 3
    b_sc_kprintf("[PMM] Allocating: 0x%x", addr);
    #endif
    
    addr = addr-baseAddr;
    #if DEBUG_LEVEL >= 3
    b_sc_kprintf("[PMM] After debase: 0x%x", addr);
    #endif

    size_t byte = addr >> 12;

    size_t bit = byte % 8;
    byte /= 8; 

    #if DEBUG_LEVEL >= 4
    kLog("[PMM] Bitmap at: 0x%x", bitmap);
    kLog("[PMM] Allocating: Addr: 0x%x B: %d, b: %d", addr, byte, bit);
    kLog("[PMM] Allocating: AT: 0x%x", ((uint8_t*)bitmap) + byte);
    #endif

    ((uint8_t*)bitmap)[byte] |= (1 << bit);

    #if DEBUG_LEVEL >= 3
    kLog("[PMM] Resulting word: 0x%x = 0x%x",addr, ((uint8_t*)bitmap)[byte]);
    #endif

}

bool pmm_is_used(size_t addr) { 
    if(addr < baseAddr) return 0;
    addr = addr-baseAddr;

    size_t byte = addr >> 12;
    size_t bit = byte % 8;
    byte /= 8; 
    
    return bitmap[byte] & (1 << bit);

}
size_t pmm_get_free(size_t startPoint) {
    startPoint = startPoint;
    if(startPoint < baseAddr) startPoint = baseAddr;

    for(size_t i = startPoint; i < 0xFFFFF000; i += PAGE_SIZE) {
        
        if(!pmm_is_used(i))
            return i;
    }
    return 0x00000000;
}
size_t pmm_available_pages() {
    size_t available = 0;
    #if DEBUG_LEVEL >= 3
    kLog("[PMM] Trying to see available pages");
    #endif
    for(size_t i = 0; i < bitmapBytes; i++) {
        for(size_t j = 0; j < 8; j++) {

            if((bitmap[i] & (1 << j)) == 0) {
                available++;
            }
        }
    }
    #if DEBUG_LEVEL >= 3
    kLog("[PMM] Available pages: %i", available);
    #endif
    return available;
}


void pmm_update_from_vmm() {
    size_t* page_tab = ((size_t*)PAGE_TABLE_VIRTUAL);
    for(int i = 0; i<1024*1024; i++) {
        if(page_tab[i] & PAGE_PRESENT) {
        
            pmm_alloc(page_tab[i] & 0xFFFFF000);
        }

    }
}