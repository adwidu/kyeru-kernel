#ifndef GENERIC_INTERRUPT_HANDLER_H
#define GENERIC_INTERRUPT_HANDLER_H

#define PICACK    outb(0xA0, 0x20); \
                                outb(0x20, 0x20); 

struct interrupt_data {
    uint32_t ebp;    // Base Pointer
    uint32_t esp;    // Stack Pointer 
    uint32_t ebx;    // Base Register
    uint32_t edx;    // Data Register
    uint32_t ecx;    // Counter Register
    uint32_t eax;    // Accumulator Register
    uint32_t argument;       // Error code (0 if no error)
    uint32_t interrupt_number; // The interrupt number
}__attribute__((packed));

struct exception_data {
    uint32_t ebp;    // Base Pointer
    uint32_t esp;    // Stack Pointer
    uint32_t ebx;    // Base Register
    uint32_t edx;    // Data Register
    uint32_t ecx;    // Counter Register
    uint32_t eax;    // Accumulator Register
    uint32_t interrupt_number; // The interrupt number
    uint32_t error_code;       // Error code (0 if no error)
}__attribute__((packed));

void interrupt_handler(struct interrupt_data);
void error_handler(struct exception_data);
#endif