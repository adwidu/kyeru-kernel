#include "./stdio.h"


int scanf(short argSize, char* buf) {


    unsigned int ecx;
    for(int i = 0; i < argSize; i++) {
        __asm__ volatile("int $0x32");
        __asm__ volatile("mov %%ecx, %0" : : "m"(ecx) : "memory");
        __asm__ volatile ("int $0x33");

        if(ecx == '\b') {
            if(i!=1)
                i -= 2;
            else {
                i = 0;
            }
        }

        if(ecx == '\n')
        {
            while(i < argSize) {
                buf[i] = 0;
                i++;
            }
            break;
        }

        buf[i] = ecx;

    }
    __asm__ volatile("mov $0x0A, %ecx");
    __asm__ volatile ("int $0x33");

    return 0;
}

