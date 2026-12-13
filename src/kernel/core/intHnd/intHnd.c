#include <kernel/cpuio.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/drivers/direct/vgaText/vgaText.h>
#include <kernel/core/intHnd/intHnd.h>
#include <kernel/core/sched/sched.h>
#include <kernel/core/sched/process/process.h>
//#include <kernel/mem/mem.h>
isr_handle_call hooks[256];
extern void except(uint32_t, uint32_t);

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

size_t isr_hnd(interruptData_t* data) {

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
void isr_except(size_t code, char* errorString) {
    kLog_exception("----------SOFTWARE EXCEPTION----------");
    kLog_exception("SOFTWARE EXCEPTION: %s\n", errorString);
    kLog_exception("CALLED AT 0x%x",__builtin_return_address(1));

    except(code, (uint32_t)__builtin_return_address(1));
    return;
}
size_t isr_except_hnd(interruptData_t* data) {
    kLog_exception("----------EXCEPTION----------");
    kLog_exception("KERNEL EXCEPTION OCCURED: CODE %x\nINT %x\n", data->err, data->int_no);
    kLog_exception("REGISTERS:\nEAX:%x, EBX:%x, ECX:%x, EDX:%x\n", data->eax, data->ebx, data->ecx, data->edx);
    kLog_exception("ESI:%x, EDI:%x, EBP:%x\n", data->esi, data->edi, data->ebp);
    kLog_exception("ESP:%x, EIP:%x\n", data->esp_dummy, data->eip);

    kLog_exception("EIP CONTENTS: %x, %x, %x, %x\n", ((uint32_t*)data->eip)[0], ((uint32_t*)data->eip)[1], ((uint32_t*)data->eip)[2], ((uint32_t*)data->eip)[3]);

    uint32_t cr0;
    uint32_t cr2;

    __asm__ volatile("mov %%cr0, %0" : "=r"(cr0));
    __asm__ volatile("mov %%cr2, %0" : "=r"(cr2));

    kLog_exception("CR0: %x\nCR2: %x\n", cr0, cr2);
    if(sched_get_current_proc() != nullptr) {
        char* taskName = sched_get_current_task_id_name();
        int taskID = sched_get_current_task_id();
        if(taskName == 0x00000000)
            taskName = "[[UNKNOWN]]";
        kLog_exception("TASK: %s (%d) \n", taskName, taskID);

        ((processTask_t*)(((process_t*)sched_get_current_proc())->task))->state = TASK_DEAD;
        kLog_exception("[ERROR HANDLER] TASK: %s (%d) WAS KILLED BY THE KERNEL\n", taskName, taskID);
        sched_dump();
        interrupt(0x20);
        return 0x00;

    } else {
        if(HANG_ON_EXCEPTION) {
            while(1);
        }
    }
}
