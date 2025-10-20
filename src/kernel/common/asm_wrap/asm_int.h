#ifndef ASM_INT_H
#define ASM_INT_H

#define interrupt_error(num, err_code) \
    __asm__ volatile ("pushl %0" : : "i"(err_code) : "memory"); \
    __asm__ volatile ("int %0" : : "i"(num) : "memory");
#define interrupt(num) __asm__ volatile ("int %0" : : "i"(num) : "memory");

#endif