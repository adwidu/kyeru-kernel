
#ifndef LIBSTRING_H
#define LIBSTRING_H

int memcmp(const uint8_t*, const uint8_t*, size_t);
void memset(void*, uint8_t, size_t);
void memcpy(void*, const void*, size_t);


size_t strlen(const char*);
char* strcpy(char*, const char*);
int strcmp(const char*, const char*);
int strcmp(const char*, const char*);
char* strtok(char*, const char*);
char* strtok_r(char*, const char*, char**);
char* kstrdup(const char*);
#endif