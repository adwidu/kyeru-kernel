#ifndef ASM_INT_H
#define ASM_INT_H

#define interrupt(num) __asm__ volatile ("int %0" : : "i"(num) : "memory");

#endif