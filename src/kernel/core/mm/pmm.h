#ifndef PMM_H
#define PMM_H

void pmm_alloc(size_t);
void pmm_free(size_t);
bool pmm_is_used(size_t);
void pmm_init(void*, size_t, size_t);
size_t pmm_get_free(size_t);
size_t pmm_available_pages();
void pmm_update_from_vmm();
#endif