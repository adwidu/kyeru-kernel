#ifndef PORT_IO_H
#define PORT_IO_H
uint8_t inb(uint16_t);
void outb(uint16_t, uint8_t);
uint16_t inw(uint16_t);
void outw(uint16_t, uint16_t);
void io_wait();
#endif