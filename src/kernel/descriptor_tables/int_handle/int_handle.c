#include <kernel/cpuio.h>
#include <kernel/drivers/abstract/tty/tty.h>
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

    tty_handle_t* current_tty = tty_get_current_handle();
    current_tty->current_screen_color = 0x4F; // Red background, white foreground
    kprintf("KERNEL EXCEPTION OCCURED: CODE %x\nINT %x", data.error_code, data.interrupt_number);

    kprintf("%x", data.error_code, 31,0);
    kprintf("%x", data.interrupt_number, 45,0);
    if(data.interrupt_number == 0x0E) {
        __asm__ __volatile__ (
            "mov %%cr2, %%eax\n"
            "mov %%eax, %0\n"
            : "=r" (data.eax)
        );
        kprintf("cr2: %x", data.eax);
    }

    if(HANG_ON_EXCEPTION) {
        while(1);
    }
    
}