#include <kernel/boot/core/mm/pmm.h>
#include <kernel/boot/grub/multiboot.h>

#include <kernel/boot/drivers/vga_text/vga_text.h>

#include <kernel/boot/drivers/mem/kstdmem.h>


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
            #if DEBUG_LEVEL >= 2
                b_sc_kprintf("[PMM] Cleaning block: 0x%x", i);
            #endif
            b_memset((void*)i, 0x0, 4);
            i++;
        }
        else {
            #if DEBUG_LEVEL >= 2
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

    #if DEBUG_LEVEL >= 2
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
size_t b_pmm_get_base_addr() {
    return _baseAddr;
}
