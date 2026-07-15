#ifndef DEFINES_H
#define DEFINES_H

#define NULL ((void*)0)
#define true 1
#define false 0



typedef unsigned int uint32_t;
typedef unsigned short uint16_t;
typedef unsigned char uint8_t;
typedef struct int64 {
    int high;
    int low;
} __attribute__((packed)) int64_t;
typedef struct uint64 {
    uint32_t high;
    uint32_t low;
} __attribute__((packed)) uint64_t;

#define size_t uint32_t

#define PAGE_TABLE_VIRTUAL 0xFFC00000
#define PAGE_DIRECTORY_VIRTUAL 0xFFFFF000


#define PAGE_PRESENT 0x1
#define PAGE_RW      0x2
#define PAGE_KERNEL  0x0
#define PAGE_FLAGS_KERNEL (PAGE_PRESENT | PAGE_RW | PAGE_KERNEL)

#define PAGE_SIZE   4096


#define SCREEN_ADDRESS (uint8_t*)0x000B8000

extern char KERNEL_PHYSICAL_START[];
extern char KERNEL_PHYSICAL_END[];
extern char KERNEL_VIRTUAL_START[];
extern char KERNEL_VIRTUAL_END[];
extern char KERNEL_VIRTUAL_PHYSICAL_START[];
extern char KERNEL_VIRTUAL_PHYSICAL_END[];
extern char ALIGNED_KERNEL_VIRTUAL_END[];


#ifdef DEBUG

#define DEBUG_STOP for(int i = 0; i < DEBUGWAIT; i++);
#define EMERGENCY_TEST(expr)      \
do {                              \
    __asm__ volatile ("nop");     \
    __asm__ volatile ("nop");     \
    __asm__ volatile ("nop");     \
    __asm__ volatile ("nop");     \
    __asm__ volatile ("nop");     \
    __asm__ volatile ("nop");     \
    __asm__ volatile ("nop");     \
    __asm__ volatile ("nop");     \
    kprintf("Testing expression!\n"); \
    sc_poll_tty_buf();            \
                                  \
    expr;                         \
                                  \
    kprintf("Got it!\n");         \
    sc_poll_tty_buf();            \
                                  \
    cli();                        \
    halt_cpu();                   \
                                  \
    kprintf("Shouldn't be here!\n"); \
    sc_poll_tty_buf();            \
} while (0);
#else

#define DEBUG_STOP __asm__ volatile ("nop");
#define EMERGENCY_TEST(expr) __asm__ volatile ("nop");

#endif
#endif