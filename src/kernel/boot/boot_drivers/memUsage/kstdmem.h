#ifndef B_STD_MEMUSAGE_H
#define B_STD_MEMUSAGE_H

bool b_memcomp(void*, void*, uint32_t);
void b_memset(void*, char, uint32_t);
void* b_kmalloc(uint32_t);
void b_kfree(void*);
#endif