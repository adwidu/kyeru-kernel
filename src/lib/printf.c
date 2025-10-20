#include "./stdio.h"

void printf(const char* buffer, ...) { 
    if(buffer == NULL) {
        return;
    }

    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    __builtin_va_list* args_ptr = &args;
    

    __asm__ volatile("mov %0, %%ecx" : : "m"(buffer) : "memory");
    __asm__ volatile("mov %0, %%edx" : : "m"(args_ptr) : "memory");
    __asm__ volatile("int $0x30");
    __builtin_va_end(args);
    return;
    
}
