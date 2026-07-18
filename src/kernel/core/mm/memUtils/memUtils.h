
#ifndef MEMUTILS_H
#define MEMUTILS_H

bool kmemcmp(char*, char*, size_t);
void kmemset(void*, uint8_t, size_t);
void kmemcpy(void*, void*, size_t);

#endif