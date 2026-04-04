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


extern char kernel_physical_start[];
extern char kernel_physical_end[];
extern char kernel_virtual_start[];
extern char kernel_virtual_end[];
extern char kernel_virtual_physical_start[];
extern char kernel_virtual_physical_end[];
extern char aligned_kernel_virtual_end[];


#ifdef DEBUG

#define DEBUG_STOP for(int i = 0; i < 0xFFFFFFFF; i++);

#else

#define DEBUG_STOP __asm__ volatile ("nop");

#endif
#endif