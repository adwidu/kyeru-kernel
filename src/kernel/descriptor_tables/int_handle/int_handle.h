#ifndef GENERIC_INTERRUPT_HANDLER_H
#define GENERIC_INTERRUPT_HANDLER_H

struct interrupt_data {
    uint32_t edi, esi, ebp, esp_dummy, ebx, edx, ecx, eax;
    uint32_t int_no, err;
    uint32_t eip, cs, eflags;
}__attribute__((packed));

typedef void (*int_handle_call)(void*, void*);
void int_hook_call(uint8_t, int_handle_call);

void int_init_call_hook_array();
void _testFunc();
void int_handle_internal(struct interrupt_data*);
void int_err_handle_internal(struct interrupt_data*);
#endif