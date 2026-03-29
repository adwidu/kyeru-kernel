
#include <kernel/boot/cpuio.h>

// Pretty standard huh
// Just basic C wrappers for in and out instructions,
// Both as words and bytes
 
uint8_t b_inb(uint16_t port) {
    uint8_t result;
    __asm__ ("in %%dx, %%al" : "=a" (result) : "d" (port));
    return result;
}
void b_outb(uint16_t port, uint8_t data) {
    __asm__ ("out %%al, %%dx" : :"a" (data), "d" (port));
}

uint16_t b_inw(uint16_t port) {
    uint16_t result;
    __asm__ ("in %%dx, %%ax" : "=a" (result) : "d" (port));
    return result;
}
void b_outw(uint16_t port, uint16_t data) {
    __asm__ ("out %%ax, %%dx" : :"a" (data), "d" (port));
}
void b_io_wait() {
    b_outb(0x80, 0);  
}