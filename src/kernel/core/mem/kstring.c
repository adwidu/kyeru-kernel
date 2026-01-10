#include <kernel/core/mem/kstring.h>

int kstrcmp(char* s1, char* s2) {
	const unsigned char *p1 = ( const unsigned char * )s1;
    const unsigned char *p2 = ( const unsigned char * )s2;

    while ( *p1 && *p2 && *p1 == *p2 ) ++p1, ++p2;

    return ( *p1 > *p2 ) - ( *p2  > *p1 );
}
int kstrncmp(char* s1, char* s2, int n) {
	const unsigned char *p1 = ( const unsigned char * )s1;
    const unsigned char *p2 = ( const unsigned char * )s2;

    while (((int)((void*)p1) - ((int)(void*)s1)) < n &&  *p1 && *p2 && *p1 == *p2 ) ++p1, ++p2;

    return ( *p1 > *p2 ) - ( *p2  > *p1 );
}
int kstrlen(char* str) {
    const char* s = str;
    while (*s) {
        s++;
    }
    return s - str +1;
}
void kstrncpy(char* dest, char* src, int n) {
    unsigned int i = 0;
    while(i++ != n && (*dest++ = *src++));
}