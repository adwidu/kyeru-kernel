#ifndef BPMM_H
#define BPMM_H


void b_pmm_init(void*, size_t, size_t);
void b_pmm_alloc(size_t);
size_t b_pmm_get_base_addr();
void b_pmm_dump();
#endif