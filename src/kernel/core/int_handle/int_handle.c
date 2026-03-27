#include <kernel/cpuio.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/core/int_handle/int_handle.h>
#include <kernel/core/sched/sched.h>
#include <kernel/mem/mem.h>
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
    sc_poll_tty_buf();    

    for(uint32_t i = 0xFFFFFFFF; i>0; i--);
    tty_handle_t* current_tty = tty_get_current_handle();
    current_tty->cursor_x = 0;
    current_tty->cursor_y = 0;
    current_tty->current_screen_color = 0x4F; // Red background, white foreground
    kprintf("KERNEL EXCEPTION OCCURED: CODE %x\nINT %x\n", data->err, data->int_no);
    kprintf("REGISTERS:\nEAX:%x, EBX:%x, ECX:%x, EDX:%x\nESI:%x, EDI:%x, EBP:%x\nESP:%x, EIP:%x\n", data->eax, data->ebx, data->ecx, data->edx, data->esi, data->edi, data->ebp, data->esp_dummy, data->eip);

    kprintf("EIP PHYSICAL: %x\n", mem_vir_to_phys(data->eip), ((uint32_t*)data->eip)[1], ((uint32_t*)data->eip)[2], ((uint32_t*)data->eip)[3]);
    kprintf("EIP CONTENTS: %x, %x, %x, %x\n", ((uint32_t*)data->eip)[0], ((uint32_t*)data->eip)[1], ((uint32_t*)data->eip)[2], ((uint32_t*)data->eip)[3]);

    sc_poll_tty_buf();    

    __asm__ __volatile__ (
        "mov %%cr0, %%eax\n"
        "mov %%eax, %0\n"
        : "=r" (data->eax)
    );
    kprintf("CR0: %x, ", data->eax);
    sc_poll_tty_buf();


    __asm__ __volatile__ (
        "mov %%cr2, %%eax\n"
        "mov %%eax, %0\n"
        : "=r" (data->eax)
    );
    kprintf("CR2: %x\n", data->eax);

    char* taskName = sched_GetCurrentTaskIDName();
    int taskID = sched_GetCurrentTaskID();
    if(taskName == 0x00000000)
        taskName = "[[UNKNOWN]]";
    kprintf("TASK: %s (%d) \n", taskName, taskID);
    sc_poll_tty_buf();
    if(HANG_ON_EXCEPTION) {
        while(1);
    }
}
