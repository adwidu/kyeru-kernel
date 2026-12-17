/*
 * SPDX-FileCopyrightText: 2026 Adwidu
 * SPDX-License-Identifier: GPL-2.0-only
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, version 2 of the License.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <https://www.gnu.org/licenses/>.
 */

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

#if size_t == uint32_t
#define MAX_UINT 0xFFFFFFFF
#elif size_t == uint64
#define MAX_UINT 0xFFFFFFFFFFFFFFFF
#endif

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
extern char KERNEL_BBSS[];

#ifdef DEBUG

#define DEBUG_STOP for(int i = 0; i < DEBUGWAIT; i++);
#define DEBUG_FSTOP for(int i = 0; i < DEBUGWAIT/0xFFF; i++);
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
    kLog("Testing expression!"); \
                                  \
    expr;                         \
                                  \
    kLog("Got it!");         \
                                  \
                                  \
} while (0);
#else

#define DEBUG_STOP __asm__ volatile ("nop");
#define EMERGENCY_TEST(expr) __asm__ volatile ("nop");

#endif
#endif