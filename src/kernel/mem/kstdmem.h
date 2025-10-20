#ifndef STD_MEMUSAGE_H
#define STD_MEMUSAGE_H

bool memcomp(char*, char*, uint32_t);
void memset(void*, char, uint32_t);
void* kmalloc(uint32_t);
void kfree(uint32_t, uint32_t);
#endif