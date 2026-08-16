
#ifndef LIBSTRING_H
#define LIBSTRING_H

bool memcmp(char*, char*, size_t);
void memset(void*, uint8_t, size_t);
void memcpy(void*, void*, size_t);
size_t strlen(const char*);
#endif