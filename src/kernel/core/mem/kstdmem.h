#ifndef STD_MEMUSAGE_H
#define STD_MEMUSAGE_H

bool kmemcmp(char*, char*, uint32_t);
void kmemset(void*, uint8_t, uint32_t);
void* kmalloc(uint32_t);
void kfree(uint32_t, uint32_t);
void kmemcpy(void*, void*, uint32_t);
#endif