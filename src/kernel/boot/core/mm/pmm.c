#include <kernel/boot/core/mm/pmm.h>
#include <kernel/boot/grub/multiboot.h>

#include <kernel/boot/drivers/vga_text/vga_text.h>

#include <kernel/boot/drivers/mem/kstdmem.h>


void* _bitmap;
size_t _bitmap_size;
size_t _bitmap_bytes;
void b_pmm_init(void * bitmap, size_t memsize) {
    _bitmap = (uint8_t*)((size_t)bitmap);

    _bitmap_size = (memsize / PAGE_SIZE) / 8;
    
    _bitmap_bytes = memsize;
    for(int i = 0; i < _bitmap_size; i++) {
        for(int j = 0; j < _bitmap_size*32; j+=4) {
            ((uint32_t*)_bitmap)[(i*PAGE_SIZE)+j] = 0x00000000;
            ((uint32_t*)_bitmap)[(i*PAGE_SIZE)+j+1] = 0x00000000;
            ((uint32_t*)_bitmap)[(i*PAGE_SIZE)+j+2] = 0x00000000;
            ((uint32_t*)_bitmap)[(i*PAGE_SIZE)+j+3] = 0x00000000;
        }
    }
    b_sc_kprintf("[PMM] MemSize Size: 0x%x", memsize);
    b_sc_kprintf("[PMM] Bitmap Size: 0x%xP 0x%xB (%iB)", _bitmap_size, _bitmap_bytes, _bitmap_bytes);
    for(size_t i = 0; i < ((_bitmap_size) & 0xFFFFF000); i+= PAGE_SIZE)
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
    for(uint32_t i = 0; i < _bitmap_bytes; i+=4) {
        b_sc_kprintf("[PMM] %i: 0x%x 0x%x 0x%x 0x%x",i, ((uint32_t*)_bitmap)[i], ((uint32_t*)_bitmap)[i+1], ((uint32_t*)_bitmap)[i+2], ((uint32_t*)_bitmap)[i+3] );
    }
    
}

