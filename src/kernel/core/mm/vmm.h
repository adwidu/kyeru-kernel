#ifndef VMM_H
#define VMM_H

void vmm_mmmigrate(void*, size_t);

void vmm_map(size_t, size_t, size_t);
#endif