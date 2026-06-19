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

typedef size_t (*isr_handle_call)(void*);
void isr_hook_call(uint8_t, isr_handle_call);

void isr_init_call_hook_array();
size_t isr_hnd(struct interrupt_data*);
void isr_except_hnd(struct interrupt_data*);
#endif