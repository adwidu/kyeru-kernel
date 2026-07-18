
#include <kernel/core/mm/memUtils/memUtils.h>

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


void kmemcpy(void* dest, void* src, size_t blkSize) {
    uint8_t* d = (uint8_t*)dest;
    const uint8_t* s = (const uint8_t*)src;

    for (size_t i = 0; i < blkSize; i++) {
        d[i] = s[i];
    }
}