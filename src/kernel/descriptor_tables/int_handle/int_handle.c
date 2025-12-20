#include <kernel/cpuio.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/descriptor_tables/int_handle/int_handle.h>
#include <kernel/core/sched/sched.h>
int_handle_call hooks[256];

void int_init_call_hook_array() 
{
    for(int i = 0; i < 256; i++) {
        hooks[i] = 0;
    }
}


void int_hook_call(uint8_t int_num, int_handle_call call) {
    hooks[int_num] = call;
}

void int_handle_internal(struct interrupt_data data) {
    if(hooks[data.interrupt_number] != 0)
    {
        hooks[data.interrupt_number]((void*)0 ,&data);
    }
    
    PICACK
    return;
}
void int_err_handle_internal(struct exception_data data) {

    
    sc_print_string("KERNEL EXCEPTION OCCURED: CODE           INT ", 0, 0, SCR_CB_BLACK, SCR_CF_RED);

    sc_print_hex(data.error_code, 31,0,SCR_CB_BLACK, SCR_CF_RED);
    sc_print_hex(data.interrupt_number, 45,0,SCR_CB_BLACK, SCR_CF_RED);
    
}