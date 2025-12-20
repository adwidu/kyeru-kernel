#include <kernel/core/sched/sched.h>
#include <kernel/mem/kstdmem.h>
#include <kernel/descriptor_tables/int_handle/int_handle.h>
#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#define SCHED_CALLS_THRESHOLD 2

uint32_t sched_last_id = 0;
uint32_t sched_calls = 0;
sched_process_t* proc_list_head = 0;
sched_process_t* current_proc = 0;

void sched_Initialize() {
    pit_init();
    int_hook_call(0x20, &sched_hook);

}

void sched_AddProc(void* proc_entrypoint) {
    if((void*)proc_list_head == 0) {
        proc_list_head = kmalloc(sizeof(sched_process_t));
        proc_list_head->proc_entrypoint = proc_entrypoint;
        proc_list_head->next = 0;
        proc_list_head->task = 0;
        proc_list_head->last = proc_list_head;
        return;
    }
    sched_process_t* newProc = kmalloc(sizeof(sched_process_t));
    newProc->proc_entrypoint = proc_entrypoint;
    newProc->task = 0;
    newProc->next = 0;
    proc_list_head->last->next = newProc;
    proc_list_head->last = newProc;
    current_proc = proc_list_head;
}

void sched_hook(void* irqContext, void* irqDat) {

    struct interrupt_data* irqData = (struct interrupt_data*)irqDat;
    if((void*)proc_list_head == 0) {
        return;
    }
    sched_calls++;
    
   
    if(sched_calls >= SCHED_CALLS_THRESHOLD) {

        sched_calls = 0;
        if (current_proc == 0) {
            current_proc = proc_list_head;
        } else {
            if(current_proc->task != 0) {
                current_proc->task->esi = irqData->esi;
                current_proc->task->edi = irqData->edi;
                current_proc->task->ebp = irqData->ebp;
                current_proc->task->eip = irqData->eip;
                current_proc->task->eax = irqData->eax;
                current_proc->task->ebx = irqData->ebx;
                current_proc->task->ecx = irqData->ecx;
                current_proc->task->edx = irqData->edx;
            }
            if((void*)current_proc->next != 0x0 || (void*)proc_list_head->last != (void*)current_proc) {
                current_proc = current_proc->next;
            } else {
                current_proc = proc_list_head;
            }

            if((void*)current_proc->task == 0x0) {

                current_proc->task = kmalloc(sizeof(sched_task_t));
                current_proc->task->proc = current_proc;
                current_proc->task->tid = sched_last_id++;
                current_proc->task->esi = 0;
                current_proc->task->edi = 0;

                current_proc->task->ebp = 0;

                current_proc->task->eip = (uint32_t)current_proc->proc_entrypoint;
                current_proc->task->eax = 0;
                current_proc->task->ebx = 0;
                current_proc->task->ecx = 0;
                current_proc->task->edx = 0;
            }

            (*irqData).esi = current_proc->task->esi;
            (*irqData).edi = current_proc->task->edi;
            (*irqData).ebp = current_proc->task->ebp;
            (*irqData).eip = current_proc->task->eip;
            (*irqData).eax = current_proc->task->eax;
            (*irqData).ebx = current_proc->task->ebx;
            (*irqData).ecx = current_proc->task->ecx;
            (*irqData).edx = current_proc->task->edx;
//            sc_kprintf("Switching to task ID %i at EIP 0x%x", current_proc->task->tid, current_proc->task->eip);
//            sc_kprintf("task ID %i EIP as dword: 0x%x", current_proc->task->tid,  *((uint32_t*)current_proc->task->eip));
            
        }
        if(current_proc->task == 0) {


            current_proc->task = kmalloc(sizeof(sched_task_t));
            current_proc->task->proc = current_proc;
            current_proc->task->tid = ++sched_last_id;
            current_proc->task->esi = 0;
            current_proc->task->edi = 0;
            current_proc->task->ebp = 0;
            current_proc->task->eip = (uint32_t)current_proc->proc_entrypoint;
            current_proc->task->eax = 0;
            current_proc->task->ebx = 0;
            current_proc->task->ecx = 0;
            current_proc->task->edx = 0;
        }
        
    }
}
uint32_t sched_get_call_count_internal() {
    return sched_calls;
}