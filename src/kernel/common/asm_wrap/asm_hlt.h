#ifndef ASM_HLT_H
#define ASM_HLT_H

#define halt_cpu() __asm__ volatile ("hlt");

#endif