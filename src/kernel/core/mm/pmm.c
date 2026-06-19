#include <kernel/core/mm/pmm.h>
#include <kernel/boot/drivers/vga_text/vga_text.h>
size_t bitmapSize, bitmapBytes;
uint8_t* bitmap;


void pmm_init(void * bmp, size_t memSize) {
    bitmap = (uint8_t*)((size_t)bmp);
    bitmapSize = (memSize / PAGE_SIZE) / 8;
    bitmapBytes = memSize;

    b_sc_kprintf("[PMM] Bitmap at: 0x%x", bitmap);
    b_sc_kprintf("[PMM] MemSize Size: 0x%x", memSize);
    b_sc_kprintf("[PMM] Bitmap Size: 0x%xP 0x%xB", bitmapSize, bitmapBytes);
}

void pmm_free(size_t addr) {
    size_t byte = addr >> 12;
    size_t bit = byte % 8;
    byte /= 8; 
    
    bitmap[byte] &= ~(1 << bit);
    #if DEBUG_LEVEL >= 1
    b_sc_kprintf("[PMM] Deallocating: Addr: 0x%x B: %d, b: %d", addr, byte, bit);
    #endif
    #if DEBUG_LEVEL >= 2
    b_sc_kprintf("[PMM] Resulting word: 0x%x = 0x%x",addr, ((uint8_t*)bitmap)[byte]);
    #endif

}
void pmm_alloc(size_t addr) {

    size_t byte = addr >> 12;

    size_t bit = byte % 8;
    byte /= 8; 

    #if DEBUG_LEVEL >= 1
    b_sc_kprintf("[PMM] Bitmap at: 0x%x", bitmap);
    b_sc_kprintf("[PMM] Allocating: Addr: 0x%x B: %d, b: %d", addr, byte, bit);
    b_sc_kprintf("[PMM] Allocating: AT: 0x%x", ((uint8_t*)bitmap) + byte);
    #endif
    ((uint8_t*)bitmap)[byte] |= (1 << bit);

    #if DEBUG_LEVEL >= 2
    b_sc_kprintf("[PMM] Resulting word: 0x%x = 0x%x",addr, ((uint8_t*)bitmap)[byte]);
    #endif

}

bool pmm_is_used(size_t addr) { 
    size_t byte = addr >> 12;
    size_t bit = byte % 8;
    byte /= 8; 
    
    return bitmap[byte] & (1 << bit);

}
size_t pmm_get_free(size_t startPoint) {
    return 0x00000000;
}