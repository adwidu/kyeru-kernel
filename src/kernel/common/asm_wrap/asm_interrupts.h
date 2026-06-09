#ifndef ASM_INTERRUPTS_H
#define ASM_INTERRUPTS_H

#define cli() __asm__ volatile ("cli");
#define sti() __asm__ volatile ("sti");

#endif