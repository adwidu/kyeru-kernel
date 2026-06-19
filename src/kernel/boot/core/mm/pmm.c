#include <kernel/boot/core/mm/pmm.h>
#include <kernel/boot/grub/multiboot.h>

#include <kernel/boot/drivers/vga_text/vga_text.h>

#include <kernel/boot/drivers/mem/kstdmem.h>


void* _bitmap;
size_t _bitmapSize;
size_t _bitmapBytes;
void b_pmm_init(void* bitmap, size_t memSize) {
    _bitmap = (uint8_t*)((size_t)bitmap);

    _bitmapSize = (memSize / PAGE_SIZE) / 8;
    
    _bitmapBytes = memSize;
    for(int i = 0; i < _bitmapSize; i++) {
        for(int j = 0; j < _bitmapSize*32; j+=4) {
            ((uint32_t*)_bitmap)[(i*PAGE_SIZE)+j] = 0x00000000;
            ((uint32_t*)_bitmap)[(i*PAGE_SIZE)+j+1] = 0x00000000;
            ((uint32_t*)_bitmap)[(i*PAGE_SIZE)+j+2] = 0x00000000;
            ((uint32_t*)_bitmap)[(i*PAGE_SIZE)+j+3] = 0x00000000;
        }
    }
    b_sc_kprintf("[PMM] MemSize Size: 0x%x", memSize);
    b_sc_kprintf("[PMM] Bitmap Size: 0x%xP 0x%xB (%iB)", _bitmapSize, _bitmapBytes, _bitmapBytes);
    for(size_t i = 0; i < ((_bitmapSize) & 0xFFFFF000); i += PAGE_SIZE)
        b_pmm_alloc(((size_t)bitmap)+i);
}

void b_pmm_alloc(size_t addr) {

    size_t byte = addr >> 12;

    size_t bit = byte % 8;
    byte /= 8; 

    #if DEBUG_LEVEL >= 1
    b_sc_kprintf("[PMM] Allocating: Addr: 0x%x B: %d, b: %d", addr, byte, bit);
    #endif
    ((uint8_t*)_bitmap)[byte] |= (1 << bit);
    #if DEBUG_LEVEL >= 2
    b_sc_kprintf("[PMM] Resulting word: 0x%x = 0x%x",addr, ((uint8_t*)_bitmap)[byte]);
    #endif

}


void b_pmm_dump() {
    b_sc_kprintf("[PMM] bitmap:");
    for(uint32_t i = 0; i < _bitmapBytes; i+=4) {
        b_sc_kprintf("[PMM] %i: 0x%x 0x%x 0x%x 0x%x",i, ((uint32_t*)_bitmap)[i], ((uint32_t*)_bitmap)[i+1], ((uint32_t*)_bitmap)[i+2], ((uint32_t*)_bitmap)[i+3] );
    }
    
}

