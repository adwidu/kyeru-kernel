#include <kernel/core/mem/kstdmem.h>
#include <kernel/core/mm/vmm.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/boot/drivers/vga_text/vga_text.h>



bool kmemcmp(char* block1, char* block2, size_t compareSize) {
	for(size_t i = 0; i < compareSize; i++) {
		if(block1[i] != block2[i])
			return false;
	}
	return true;
}
void kmemset(void* block, uint8_t value, size_t size) {
	char* ptr = (char*)block;
	for(size_t i = 0; i < size; i++) {
		if(i % PAGE_SIZE == 0)	
		ptr[i] = value;
	}
}


void* kmalloc(size_t size) {
	#if DEBUG_LEVEL >= 1
    b_sc_kprintf("[KMALLOC] Allocating new block of size: %i", size);
	#endif
	if(size == 0)
		return 0x00;
	if(size % PAGE_SIZE != 0) {
		size = (size + PAGE_SIZE) & 0xFFFFF000;
	}
	size_t pages = size / PAGE_SIZE; 
	#if DEBUG_LEVEL >= 1
    b_sc_kprintf("[KMALLOC] block size: %i pages", pages);
	#endif

	void* initAddr = vmm_alloc_many(pages, (size_t)KERNEL_VIRTUAL_START, PAGE_FLAGS_KERNEL);
	#if DEBUG_LEVEL >= 1
    b_sc_kprintf("[KMALLOC] Allocated! got 0x%x", initAddr);
	#endif

	kmemset(initAddr, 0x00, pages*PAGE_SIZE);
	#if DEBUG_LEVEL >= 1
    b_sc_kprintf("[KMALLOC] Memory block ready!");
	#endif
	return (void*)initAddr;
}
void kfree(size_t ptr, size_t size) {

	if(size == 0 || ptr == 0)
		return;
	if(size % PAGE_SIZE != 0) {
		size = (size + PAGE_SIZE) & 0xFFFFF000;
	}
	size_t pages = size / PAGE_SIZE; 
	vmm_free_many(ptr, pages);
}
void kmemcpy(void* dest, void* src, size_t blkSize) {
    uint8_t* d = (uint8_t*)dest;
    const uint8_t* s = (const uint8_t*)src;

    for (size_t i = 0; i < blkSize; i++) {
        d[i] = s[i];
    }
}
