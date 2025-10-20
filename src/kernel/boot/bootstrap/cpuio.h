#ifndef PORT_IO_H
#define PORT_IO_H
__attribute__((section(".boot")))
uint8_t b_inb(uint16_t);
__attribute__((section(".boot")))
void b_outb(uint16_t, uint8_t);
__attribute__((section(".boot")))
uint16_t b_inw(uint16_t);
__attribute__((section(".boot")))
void b_outw(uint16_t, uint16_t);
__attribute__((section(".boot")))
void b_io_wait();
#endif