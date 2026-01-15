#include <kernel/cpuio.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/core/int_handle/int_handle.h>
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

size_t int_handle_internal(struct interrupt_data* data) {

    // pic ack

    if(data->int_no >= 0x20 && data->int_no < 0x30) {
        if(data->int_no >= 0x28) {
            outb(0xA0, 0x20); 
        }
        outb(0x20, 0x20);
        
    }
    size_t ret_val = 0;
    if(hooks[data->int_no] != 0)
    {
        ret_val = hooks[data->int_no](data);
    }


    return ret_val;
}
void int_err_handle_internal(struct interrupt_data* data) {

    tty_handle_t* current_tty = tty_get_current_handle();
    current_tty->current_screen_color = 0x4F; // Red background, white foreground
    kprintf("KERNEL EXCEPTION OCCURED: CODE %x\nINT %x\n", data->err, data->int_no);
    if(data->int_no == 0x0D || data->int_no == 0x06) {
        kprintf("EIP: %x", data->eip);
    }
    if(data-> int_no == 0x0E) {
        __asm__ __volatile__ (
            "mov %%cr2, %%eax\n"
            "mov %%eax, %0\n"
            : "=r" (data->eax)
        );
        kprintf("cr2: %x", data->eax);
        sc_poll_tty_buf();
        interrupt(0x8);
    
    }
    if(data->int_no = 0x8) {
        interrupt(0x8);
    }

    if(HANG_ON_EXCEPTION) {
        __asm__ volatile ("push 0x00000000");
        interrupt(0x8);
        while(1);
    }
}
