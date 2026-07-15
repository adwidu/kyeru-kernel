#include <kernel/cpuio.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/core/int_handle/int_handle.h>
#include <kernel/core/sched/sched.h>
//#include <kernel/mem/mem.h>
isr_handle_call hooks[256];

void isr_init_call_hook_array() 
{
    for(int i = 0; i < 256; i++) {
        hooks[i] = 0;
    }
}


void isr_hook_call(uint8_t intNum, isr_handle_call call) {
    hooks[intNum] = call;
    kLog("[ISS] Hooking interrupt %i to function at %x", intNum, call);
}

size_t isr_hnd(struct interrupt_data* data) {

    // pic ack
    if(data->int_no >= 0x20 && data->int_no < 0x30) {
        if(data->int_no >= 0x28) {
            outb(0xA0, 0x20); 
        }
        outb(0x20, 0x20);
        
    }
    size_t ret_val = 0;
    if(hooks[data->int_no] != 0) 
        ret_val = hooks[data->int_no](data);
    
    return ret_val;
}
void isr_except_hnd(struct interrupt_data* data) {

    tty_log_kprintf(true);
    tty_handle_t* currentTTY = tty_get_current_handle();
    currentTTY->cursorX = 0;
    currentTTY->cursorY = 0;
    currentTTY->currentScreenColor = 0x4F; // Red background, white foreground
    kprintf("KERNEL EXCEPTION OCCURED: CODE %x\nINT %x\n", data->err, data->int_no);
    kprintf("REGISTERS:\nEAX:%x, EBX:%x, ECX:%x, EDX:%x\n", data->eax, data->ebx, data->ecx, data->edx);
    kprintf("ESI:%x, EDI:%x, EBP:%x\n", data->esi, data->edi, data->ebp);
    kprintf("ESP:%x, EIP:%x\n", data->esp_dummy, data->eip);

    kprintf("EIP CONTENTS: %x, %x, %x, %x\n", ((uint32_t*)data->eip)[0], ((uint32_t*)data->eip)[1], ((uint32_t*)data->eip)[2], ((uint32_t*)data->eip)[3]);


    __asm__ __volatile__ (
        "mov %%cr0, %%eax\n"
        "mov %%eax, %0\n"
        : "=r" (data->eax)
    );
    kprintf("CR0: %x, ", data->eax);


    __asm__ __volatile__ (
        "mov %%cr2, %%eax\n"
        "mov %%eax, %0\n"
        : "=r" (data->eax)
    );
    kprintf("CR2: %x\n", data->eax);

    char* taskName = sched_get_current_task_id_name();
    int taskID = sched_get_current_task_id();
    if(taskName == 0x00000000)
        taskName = "[[UNKNOWN]]";
    kprintf("TASK: %s (%d) \n", taskName, taskID);
    if(HANG_ON_EXCEPTION) {
        while(1);
    }
}
