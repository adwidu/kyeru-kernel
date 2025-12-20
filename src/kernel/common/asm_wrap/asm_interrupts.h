#ifndef ASM_INTERRUPTS_H
#define ASM_INTERRUPTS_H

#define disable_interrupts() __asm__ volatile ("cli");
#define enable_interrupts() __asm__ volatile ("sti");

#endif