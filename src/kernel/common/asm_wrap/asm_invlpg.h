#ifndef ASM_INVLPG_H
#define ASM_INVLPG_H

#define invlpg(num) asm volatile("invlpg (%0)" : : "r"(num));;

#endif