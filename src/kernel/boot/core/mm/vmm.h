#ifndef BVMM_H
#define BVMM_H


void b_vmm_init();
void b_vmm_map(size_t phys_addr, size_t virt_addr, size_t flags);
void b_vmm_enable();
#endif
