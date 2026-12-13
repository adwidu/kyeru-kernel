#include <kernel/cpuio.h>

uint8_t inb(uint16_t port) {
    unsigned char result;
    __asm__ ("in %%dx, %%al" : "=a" (result) : "d" (port));
    return result;
}
void outb(uint16_t port, uint8_t data) {
    __asm__ ("out %%al, %%dx" : :"a" (data), "d" (port));
}

uint16_t inw(uint16_t port) {
    unsigned short result;
    __asm__ ("in %%dx, %%ax" : "=a" (result) : "d" (port));
    return result;
}
void outw(uint16_t port, uint16_t data) {
    __asm__ ("out %%ax, %%dx" : :"a" (data), "d" (port));
}

uint32_t ind(uint16_t port) {
    uint32_t result;
    __asm__ ("in %%dx, %%eax" : "=a" (result) : "d" (port));
    return result;
}
void outd(uint16_t port, uint32_t data) {
    __asm__ ("out %%eax, %%dx" : :"a" (data), "d" (port));
}
void io_wait() {
    outb(0x80, 0);  
}