#ifndef STD_MEMUSAGE_H
#define STD_MEMUSAGE_H

bool kmemcmp(char*, char*, size_t);
void kmemset(void*, uint8_t, size_t);
void* kmalloc(size_t);
void kfree(size_t, size_t);
void kmemcpy(void*, void*, size_t);
#endif