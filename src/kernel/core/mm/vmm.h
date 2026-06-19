#ifndef VMM_H
#define VMM_H

void vmm_mmmigrate(void*, size_t);

void vmm_map(size_t, size_t, size_t); // vPage <=> pPage
size_t vmm_get_free(size_t);
void* vmm_mapAlloc(size_t, size_t, size_t); // pPage => ??vPage 
void* vmm_alloc(size_t, size_t); // ?? pPage => ?? vPage
#endif