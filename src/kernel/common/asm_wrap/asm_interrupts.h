#ifndef ASM_INTERRUPTS_H
#define ASM_INTERRUPTS_H

#define cli() __asm__ volatile ("cli");
#define sti() __asm__ volatile ("sti");
#define int_enabled() ({ \
    unsigned long f; \
    __asm__ volatile ("pushf; pop %0" : "=r"(f)); \
    (f & (1 << 9)) != 0; \
})
#endif