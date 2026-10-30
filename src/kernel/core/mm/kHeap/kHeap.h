#ifndef KHEAP_H
#define KHEAP_H

void kHeap_init(size_t);
size_t kHeap_verify_new_pages(void* block, size_t size);
size_t kHeap_convert_size(size_t);
void* kmalloc(size_t);
void kfree(void*);
#endif