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

#include <kernel/core/mm/vmm.h>

#include <kernel/core/mm/kHeap/kHeap.h>
#include <lib/string.h>

#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/boot/drivers/vgaText/vgaText.h>

#define KHEAP_USED 0x1
#define KHEAP_PREVALLOC 0x2
#define KHEAP_SPECIAL 0x4

#define KHEAP_FLAGS_MASK (KHEAP_USED | KHEAP_PREVALLOC | KHEAP_SPECIAL)
#define KHEAP_SIZE_MASK (~KHEAP_FLAGS_MASK)


static size_t heapMappedEnd;   // page-aligned, first unmapped heap address
typedef struct heapBlock {

    size_t size; // <-- Flags here
    struct heapBlock* next;

} __attribute__((packed)) heapBlock_t;

heapBlock_t* startPoint;
size_t lastPage = 0;
size_t lastOffset = 0;

void kHeap_init(size_t memSize) {
	startPoint = vmm_alloc((size_t)KERNEL_VIRTUAL_START, PAGE_FLAGS_KERNEL);
	lastPage = (size_t)startPoint / PAGE_SIZE;
	lastOffset = (size_t)startPoint;
	startPoint->next = nullptr;
	startPoint->size = ((size_t)((size_t)PAGE_TABLE_VIRTUAL - (PAGE_SIZE * ((memSize / PAGE_SIZE) / 8))) - (size_t)startPoint) & KHEAP_SIZE_MASK;
	b_sc_kprintf("[KHEAP] starting at 0x%x with size 0x%x", startPoint, startPoint->size);
	heapMappedEnd = (size_t)startPoint;
}

size_t kHeap_verify_new_pages(void* block, size_t size) {
	size_t end = (size_t)block + sizeof(heapBlock_t) + size + sizeof(heapBlock_t);

    if (end <= heapMappedEnd)
        return 0;                       // already mapped (also covers reusing an old free block)

    return (end - heapMappedEnd + PAGE_SIZE - 1) / PAGE_SIZE;
}

size_t kHeap_convert_size(size_t size) {
	return (size & KHEAP_SIZE_MASK);
}

void* kmalloc(size_t size) {
    if (size == 0) return nullptr;
    size = (size + KHEAP_FLAGS_MASK) & KHEAP_SIZE_MASK;

    heapBlock_t* bestFit = nullptr;
    for (heapBlock_t* iter = startPoint; iter != nullptr; iter = iter->next) {
        if (iter->size & KHEAP_USED)
			continue;
        size_t blockSize = kHeap_convert_size(iter->size);

        if (blockSize < size)
			continue;

        if (bestFit == nullptr || blockSize < kHeap_convert_size(bestFit->size))
            bestFit = iter;
    }
    if (bestFit == nullptr)
		return nullptr;

    heapBlock_t* block = bestFit;
    size_t blockSize = kHeap_convert_size(block->size);
    heapBlock_t* oldNext = block->next;

	// Do we have to split the block?
	bool split = blockSize >= size + sizeof(heapBlock_t);


    size_t pages = kHeap_verify_new_pages(block, size);
    if (pages) {
        vmm_alloc_many(pages, heapMappedEnd, PAGE_FLAGS_KERNEL);  // first UNMAPPED page
        heapMappedEnd += pages * PAGE_SIZE;
    }

    if (split) {
        heapBlock_t* rem = (heapBlock_t*)((size_t)block + sizeof(heapBlock_t) + size);
        rem->size = blockSize - size - sizeof(heapBlock_t);
        rem->next = oldNext;                       // nullptr if block was the tail
        block->next = rem;
        block->size = size | KHEAP_USED;
    } else {
        block->size = blockSize | KHEAP_USED;      // hand out the whole block
    }

    void* ret = (void*)((size_t)block + sizeof(heapBlock_t));
    memset(ret, 0, kHeap_convert_size(block->size));
    return ret;
}

void kfree(void* p) {
    if (p == nullptr) return;
    heapBlock_t* header = (heapBlock_t*)((size_t)p - sizeof(heapBlock_t));

    heapBlock_t* prev = nullptr;
    heapBlock_t* iter = startPoint;
    while (iter != nullptr && iter != header) {
		prev = iter;
		iter = iter->next;
	}

    if (iter == nullptr) {
		#if DEBUG_LEVEL >= 2
		kLog("[KFREE] Invalid block");
		#endif
		return;
	}
    if (!(header->size & KHEAP_USED)) {
		#if DEBUG_LEVEL >= 2
		kLog("[KFREE] Double free");
		#endif
		return;
	}

    header->size = kHeap_convert_size(header->size);   // clear USED

    // merge with next
    heapBlock_t* next = header->next;
    if (next != nullptr && !(next->size & KHEAP_USED)) {
        header->size += sizeof(heapBlock_t) + kHeap_convert_size(next->size);
        header->next  = next->next;
    }

    // merge into prev
    if (prev != nullptr && !(prev->size & KHEAP_USED)) {
        prev->size += sizeof(heapBlock_t) + kHeap_convert_size(header->size);
        prev->next  = header->next;
    }
}