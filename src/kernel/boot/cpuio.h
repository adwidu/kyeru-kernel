#ifndef PORT_IO_H
#define PORT_IO_H
uint8_t b_inb(uint16_t);
void b_outb(uint16_t, uint8_t);
uint16_t b_inw(uint16_t);
void b_outw(uint16_t, uint16_t);
void b_io_wait();
#endif