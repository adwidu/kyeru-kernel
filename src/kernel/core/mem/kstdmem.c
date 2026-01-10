#include <kernel/core/mem/kstdmem.h>
#include <kernel/boot/init/mem/mem.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#define PAGE_PRESENT 0x1
#define PAGE_RW      0x2
#define PAGE_KERNEL      0x0
#define PAGE_FLAGS_KERNEL (PAGE_PRESENT | PAGE_RW | PAGE_KERNEL)
#define PAGE_SIZE   4096

bool kmemcmp(char* block1, char* block2, uint32_t compareSize) {
	for(unsigned int i = 0; i < compareSize; i++) {
		if(block1[i] != block2[i])
			return false;
	}
	return true;
}
void kmemset(void* block, uint8_t value, uint32_t size) {
	char* ptr = (char*)block;
	for(unsigned int i = 0; i < size; i++) {
		ptr[i] = value;
	}
}


void* kmalloc(uint32_t size) {
	if(size == 0)
		return 0x00;
	uint32_t* initAddr = 0x00000000;
	if(size % PAGE_SIZE != 0) {
		size = (size + PAGE_SIZE) & 0xFFFFF000;
	}
	for(uint32_t i = 0; i < size / PAGE_SIZE; i++) {
		void* page = get_next_free_page();
		if(page == 0x00) {
			return 0x00;
		}
		if(i == 0) {
			initAddr = (uint32_t*)page;
		}
	}

	return (void*)initAddr;
}
void kfree(uint32_t ptr,uint32_t size) {
	if(size == 0 || ptr == 0)
		return;
	if(size % PAGE_SIZE != 0) {
		size = (size + PAGE_SIZE) & 0xFFFFF000;
	}
	for(uint32_t i = 0; i < size ; i+= PAGE_SIZE) {
		uint32_t _ptr = ptr + i; 
		if(mem_check_allocated(_ptr)) {
			for(int j = 0; j < PAGE_SIZE; j++) {
				((uint8_t*)_ptr)[j] = 0x00;
			}

			free_page(_ptr);
		}
		else {
		}
	}
}
void kmemcpy(void* dest, void* src, uint32_t blkSize) {
    uint8_t* d = (uint8_t*)dest;
    const uint8_t* s = (const uint8_t*)src;

    for (uint32_t i = 0; i < blkSize; i++) {
        d[i] = s[i];
    }
}
