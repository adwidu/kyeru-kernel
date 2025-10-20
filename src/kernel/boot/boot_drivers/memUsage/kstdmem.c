#include <kernel/boot/boot_drivers/memUsage/kstdmem.h>
bool b_memcomp(void* block1, void* block2, uint32_t compareSize) {
	uint8_t* ptr1 = (void*)block1;
	uint8_t* ptr2 = (void*)block2;
	for(uint32_t i = 0; i < compareSize; i++) {
		if(ptr1[i] != ptr2[i])
			return false;
	}
	return true;
}
void b_memset(void* block, char value, uint32_t size) {
	uint8_t* ptr = (void*)block;
	for(uint32_t i = 0; i < size; i++) {
		ptr[i] = value;
	}
}
void* b_kmalloc(uint32_t size) {
	return 0x00000000;
}