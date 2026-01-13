#ifndef B_STD_MEMUSAGE_H
#define B_STD_MEMUSAGE_H

bool b_memcomp(void*, void*, size_t);
void b_memset(void*, char, size_t);
void* b_kmalloc(size_t);
void b_kfree(void*);
#endif