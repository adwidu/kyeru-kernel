#include <kernel/core/mm/vmm.h>

#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/core/mm/memUtils/memUtils.h>

#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/boot/drivers/vga_text/vga_text.h>

#define KHEAP_USED 0x1
#define KHEAP_PREVALLOC 0x2
#define KHEAP_SPECIAL 0x4

#define KHEAP_FLAGS_MASK (KHEAP_USED | KHEAP_PREVALLOC | KHEAP_SPECIAL)
#define KHEAP_SIZE_MASK (~KHEAP_FLAGS_MASK)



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
	b_sc_kprintf("[HEAP] starting at 0x%x with size 0x%x", startPoint, startPoint->size);

}

size_t kHeap_verify_new_pages(size_t size) {
	heapBlock_t* iter = startPoint;
	heapBlock_t* bestFit = nullptr;

	while(iter != nullptr) {

	
		if(kHeap_convert_size(iter->size) >= size && !(iter->size & KHEAP_USED)) {

			if(bestFit == nullptr) {
				bestFit = iter;
			}
			if(kHeap_convert_size(bestFit->size) - size > kHeap_convert_size(iter->size) - size) {
				bestFit = iter;
			}

		}
		if(iter->next == nullptr) break;
		iter = iter->next;
	}
	if(bestFit != nullptr && bestFit != iter) {
		kLog("[KHEAP] Best fit @ 0x%x\nSize = 0x%x\nNext = 0x%x",bestFit, bestFit->size, bestFit->next);
		return 0;
	}
	if((size_t)bestFit <(size_t)lastPage) {
		return 0;
	}
	
	

	uint32_t newLastOffset = (lastOffset + kHeap_convert_size(size) + sizeof(heapBlock_t));
	uint32_t newLastPage = newLastOffset / PAGE_SIZE;
	#if DEBUG_LEVEL >= 2
		kLog("[KHEAP] lastOffset = 0x%x, lastPage = 0x%x, newLastOffset = 0x%x, newLastPage = 0x%x",lastOffset, lastPage, newLastOffset, newLastPage);
	#endif
	return newLastPage - lastPage;
}

size_t kHeap_convert_size(size_t size) {
	return (size & KHEAP_SIZE_MASK);
}


void* kmalloc(size_t size) {

	if(size == 0)
		return 0x00;


	#if DEBUG_LEVEL >= 2
    	kLog("[KMALLOC] Allocating new block of size 0x%x (0x%x)", size, (size + (KHEAP_FLAGS_MASK)) & KHEAP_SIZE_MASK);
	#endif
	
	size = (size + (KHEAP_FLAGS_MASK)) & KHEAP_SIZE_MASK;
 
	heapBlock_t* iter = startPoint;
	heapBlock_t* bestFit = nullptr;

	while(iter != nullptr) {
		if(kHeap_convert_size(iter->size) >= size && !(iter->size & KHEAP_USED)) {
			if(bestFit == nullptr) {
				bestFit = iter;
			}
			if(kHeap_convert_size(bestFit->size) - size > kHeap_convert_size(iter->size) - size) {
				bestFit = iter;
			}

		}
		if(iter->next == nullptr) break;
		iter = iter->next;
	}

	#if DEBUG_LEVEL >= 2
    	kLog("[KMALLOC] Got a fit!!! Heap block at @ 0x%x : Size = 0x%x , next @ 0x%x", iter, kHeap_convert_size(iter->size), iter->next);
	#endif
	size_t pages = kHeap_verify_new_pages(size);
	#if DEBUG_LEVEL >= 2
	kLog("[KMALLOC] New Block!!! 0x%x (header at 0x%x). Size of heapBlock_t=0x%x", (size_t)iter + sizeof(heapBlock_t), iter, sizeof(heapBlock_t));
	kLog("[KMALLOC] We need %i pages!", pages);
	#endif
	if(pages) {
		vmm_alloc_many(pages, (size_t)iter, PAGE_FLAGS_KERNEL);
	#if DEBUG_LEVEL >= 2
		kLog("[KMALLOC] Allocated %d pages!", pages);
	#endif
	}

	size_t prevSize = iter->size;

	iter->size = size | KHEAP_USED;
	iter->next = (void*)(((size_t)iter+sizeof(heapBlock_t)+size));
	
	prevSize -= size+kHeap_convert_size(iter->size)+sizeof(heapBlock_t); 
	iter->next->size = prevSize;

	lastOffset = (size_t)iter->next;
	lastPage = lastOffset / PAGE_SIZE;
	#if DEBUG_LEVEL >= 2

	kLog("[KMALLOC] Returning 0x%x", ((size_t)iter + sizeof(heapBlock_t)));
	kLog("[KMALLOC] Next memory block at 0x%x", (size_t)iter->next);
	#endif

	kmemset((void*)((size_t)iter + sizeof(heapBlock_t)), 0x00, size);
	#if DEBUG_LEVEL >= 2
    kLog("[KMALLOC] Memory block ready!");
	#endif

	return (void*)((size_t)iter + sizeof(heapBlock_t));
}

void kfree(size_t ptr) {
	if(ptr == 0)
		return;
	#if DEBUG_LEVEL >= 2
		kLog("[KFREE] Freeing Block @ 0x%x", ptr-sizeof(heapBlock_t));
	#endif
	heapBlock_t* header = (heapBlock_t*)(ptr-sizeof(heapBlock_t));
	
	heapBlock_t* iter = startPoint;
	heapBlock_t* prev_iter = startPoint;
	
	while(true) {
		if(iter->next == header) {
			prev_iter = iter;
			iter = iter->next;
			break;

		}
		iter = iter->next;
	}

	if(iter != header) {
		kLog("[KFREE] Invalid block");
		return;
	}

	if(((size_t)iter->next->size & KHEAP_USED) == false) {
		iter->size = iter->next->size + kHeap_convert_size(iter->size) + sizeof(heapBlock_t);
	}

	if(((size_t)prev_iter & KHEAP_USED) == false) {
		prev_iter->size = prev_iter->size + kHeap_convert_size(iter->size) + sizeof(heapBlock_t);
	}

	header->size &= ~(KHEAP_USED);

}
