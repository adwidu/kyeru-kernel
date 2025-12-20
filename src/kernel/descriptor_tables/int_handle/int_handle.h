#ifndef GENERIC_INTERRUPT_HANDLER_H
#define GENERIC_INTERRUPT_HANDLER_H

#define PICACK    outb(0xA0, 0x20); \
                                outb(0x20, 0x20); 

struct interrupt_data {
    uint32_t eip;    // Instruction Pointer
    uint32_t ebp;    // Base Pointer
    uint32_t edi;    // Destination Index Register
    uint32_t esi;    // Source Index Register
    uint32_t edx;    // Data Register
    uint32_t ecx;    // Counter Register
    uint32_t ebx;    // Base Register
    uint32_t eax;    // Accumulator Register

    uint32_t interrupt_number; // The interrupt number
}__attribute__((packed));

struct exception_data {
    uint32_t eip;    // Instruction Pointer
    uint32_t ebp;    // Base Pointer
    uint32_t ebx;    // Base Register
    uint32_t edx;    // Data Register
    uint32_t ecx;    // Counter Register
    uint32_t eax;    // Accumulator Register

    uint32_t interrupt_number; // The interrupt number
    uint32_t error_code;       // Error code (0 if no error)
}__attribute__((packed));

typedef void (*int_handle_call)(void*, void*);
void int_hook_call(uint8_t, int_handle_call);

void int_init_call_hook_array();
void int_handle_internal(struct interrupt_data);
void int_err_handle_internal(struct exception_data);
#endif