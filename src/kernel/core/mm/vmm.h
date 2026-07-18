#ifndef VMM_H
#define VMM_H

void vmm_mmmigrate(void*, size_t, size_t);

void vmm_map(size_t, size_t, size_t); // vPage <=> pPage
void vmm_map_no_alloc(size_t, size_t, size_t); // vPage <=> pPage (NO PMM INTER)
void* vmm_mapAlloc(size_t, size_t, size_t); // pPage => ??vPage 
void* vmm_alloc(size_t, size_t); // ?? pPage => ?? vPage
void* vmm_alloc_many(size_t, size_t, size_t); 
void vmm_free_many(size_t, size_t); 
void vmm_free_id_pages(void);
void vmm_free(size_t);
void vmm_free_no_dealloc(size_t);

size_t vmm_get_free(size_t);
bool vmm_is_free(size_t);
#endif