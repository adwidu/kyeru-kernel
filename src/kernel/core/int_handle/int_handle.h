#ifndef GENERIC_INTERRUPT_HANDLER_H
#define GENERIC_INTERRUPT_HANDLER_H

struct interrupt_data {
    size_t edi;
    size_t esi;
    size_t esp_dummy;
    size_t ebp;
    size_t ebx;
    size_t edx;
    size_t ecx;
    size_t eax;
    size_t int_no;
    size_t err;
    size_t eip; 
    size_t cs;
    size_t eflags;
}__attribute__((packed));

typedef size_t (*int_handle_call)(void*);
void int_hook_call(uint8_t, int_handle_call);

void int_init_call_hook_array();
size_t int_handle_internal(struct interrupt_data*);
void int_err_handle_internal(struct interrupt_data*);
#endif