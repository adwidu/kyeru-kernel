#include "./stdio.h"
void clrscr() {
    __asm__ volatile ("mov $0x00000000, %ecx");
    __asm__ volatile ("int $0x31");
}