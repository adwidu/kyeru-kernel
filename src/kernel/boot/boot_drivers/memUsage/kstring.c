#include <kernel/boot/boot_drivers/memUsage/kstring.h>

int b_strcmp(char* s1, char* s2) {
	const uint8_t *p1 = ( const uint8_t * )s1;
    const uint8_t *p2 = ( const uint8_t * )s2;

    while ( *p1 && *p2 && *p1 == *p2 ) ++p1, ++p2;

    return ( *p1 > *p2 ) - ( *p2  > *p1 );
}
int b_strncmp (char* s1, char* s2, int n) {
	const uint8_t *p1 = ( const uint8_t * )s1;
    const uint8_t *p2 = ( const uint8_t * )s2;

    while (((int)((void*)p1) - ((int)(void*)s1)) < n &&  *p1 && *p2 && *p1 == *p2 ) ++p1, ++p2;

    return ( *p1 > *p2 ) - ( *p2  > *p1 );
}
int b_strlen(char* str) {
    const char* s = str;
    while (*s) {
        s++;
    }
    return s - str;
}
void b_strncpy(char* dest, char* src, int n) {
    uint32_t i = 0;
    while(i++ != n && (*dest++ = *src++));
}