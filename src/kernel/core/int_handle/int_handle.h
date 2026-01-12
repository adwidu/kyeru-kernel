#ifndef GENERIC_INTERRUPT_HANDLER_H
#define GENERIC_INTERRUPT_HANDLER_H

struct interrupt_data {
    uint32_t edi;
    uint32_t esi;
    uint32_t esp_dummy;
    uint32_t ebp;
    uint32_t ebx;
    uint32_t edx;
    uint32_t ecx;
    uint32_t eax;
    uint32_t int_no;
    uint32_t err;
    uint32_t eip; 
    uint32_t cs;
    uint32_t eflags;
}__attribute__((packed));

typedef uint32_t (*int_handle_call)(void*);
void int_hook_call(uint8_t, int_handle_call);

void int_init_call_hook_array();
void _testFunc();
uint32_t int_handle_internal(struct interrupt_data*);
void int_err_handle_internal(struct interrupt_data*);
#endif