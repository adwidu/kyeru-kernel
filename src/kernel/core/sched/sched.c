#include <kernel/core/sched/sched.h>
#include <kernel/mem/kstdmem.h>
#include <kernel/boot/init/mem/mem.h>
#include <kernel/descriptor_tables/int_handle/int_handle.h>
#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/boot/boot_drivers/vga_text/vga_text.h>
#include <testTasks/tasks.h>

#define SCHED_CALLS_THRESHOLD 50


uint32_t sched_last_id = 0;
uint32_t sched_calls = 0;
uint32_t default_eflags;
uint32_t default_cs = 0x8;
sched_process_t* proc_list_head = nullptr;
sched_process_t* current_proc = nullptr;

void sched_Initialize() {
    pit_init();
    int_hook_call(0x20, &sched_hook);
    
    if(default_eflags == 0) {
        __asm__ __volatile__ (
            "pushf\n"
            "pop %0\n"
            : "=r" (default_eflags)
        );
        default_eflags |= (1<<9);
    
        kprintf("Default eflags: %x\n", default_eflags);
        kprintf("Default CS register: %x\n", default_cs);
    
    }

    kprintf("Initialized scheduler\n");
    sc_poll_tty_buf();
}

void sched_AddProc(void* proc_entrypoint_physical, char* proc_name) {
    if(proc_list_head == nullptr) {
        proc_list_head = kmalloc(sizeof(sched_process_t));
        proc_list_head->proc_entrypoint_physical = proc_entrypoint_physical;
        proc_list_head->proc_entrypoint_virtual = proc_entrypoint_physical;
        proc_list_head->next = proc_list_head;
        proc_list_head->last = proc_list_head;
        proc_list_head->task = 0;
        kprintf("Added process '%s' at physical address 0x%x | Created proc list\n", proc_name, (uint32_t)proc_entrypoint_physical);
        sc_poll_tty_buf();
        return;
    }
    sched_process_t* newProc = kmalloc(sizeof(sched_process_t));
    newProc->proc_entrypoint_physical = proc_entrypoint_physical;
    newProc->proc_entrypoint_virtual = proc_entrypoint_physical;
    newProc->task = 0;
    newProc->next = proc_list_head;
    proc_list_head->last->next = newProc;
    proc_list_head->last = newProc;
    kprintf("Added process '%s' at physical address 0x%x\n", proc_name, (uint32_t)proc_entrypoint_physical);
    sc_poll_tty_buf();
}

void sched_hook(void* irqContext, void* irqDat) {
    
    struct interrupt_data* irqData = (struct interrupt_data*)irqDat;
    if((void*)proc_list_head == nullptr) {
        return;
    }
    sched_calls++;

         if(current_proc != nullptr) {
            kprintf("Current Task: %s at %x\n", current_proc->proc_name, current_proc->task->eip);
            sc_poll_tty_buf();
        }
    if(sched_calls >= SCHED_CALLS_THRESHOLD) {
       
        if(current_proc == nullptr) {
            current_proc = proc_list_head;
        }
        sched_calls = 0;
        
        struct interrupt_data* frame = irqDat;
        if (current_proc != nullptr && current_proc->task != nullptr) {
            current_proc->task->esp = (uint32_t)irqDat;
        }

        current_proc = current_proc->next;
        
        
        if((void*)current_proc->task == 0x0) {

            current_proc->task = kmalloc(sizeof(sched_task_t));

            current_proc->task->stack = (uint32_t)kmalloc(0x1000);
            uint32_t stack_top = (uint32_t)current_proc->task->stack + 0x1000;
            uint32_t* stk = (uint32_t*)stack_top;

            current_proc->task->eax = 0;
            current_proc->task->ebx = 0;
            current_proc->task->ecx = 0;
            current_proc->task->edx = 0;
            current_proc->task->esi = 0;
            current_proc->task->edi = 0;

            current_proc->task->ebp = stack_top;
            current_proc->task->eip = (uint32_t)current_proc->proc_entrypoint_virtual;
            current_proc->task->cs = default_cs;
            current_proc->task->eflags = default_eflags;
            /* CPU return frame */
            *(--stk) = current_proc->task->eflags;   // EFLAGS
            *(--stk) = current_proc->task->cs;       // CS
            *(--stk) = current_proc->task->eip;      // EIP

            /* Fake error + int */
            *(--stk) = 0;
            *(--stk) = 0x20;

            /* pusha frame */
            *(--stk) = current_proc->task->eax;
            *(--stk) = current_proc->task->ecx;
            *(--stk) = current_proc->task->edx;
            *(--stk) = current_proc->task->ebx;
            *(--stk) = 0;              // dummy ESP
            *(--stk) = current_proc->task->ebp;
            *(--stk) = current_proc->task->esi;
            *(--stk) = current_proc->task->edi;

            current_proc->task->esp = (uint32_t)stk;

        }


        frame->esp_dummy = current_proc->task->esp;
        
    }
    
    return;
}
uint32_t sched_get_call_count_internal() {
    return sched_calls;
}

void sched_mem_map_proc(sched_process_t* proc) {
    for(int i = 0; i < proc->proc_size; i++) {
        map_page_noset(((uint32_t)proc->proc_entrypoint_physical) + (i * 0x1000), (i * 0x1000), 0x03);
        kprintf("Mapped page %i for process at virtual address %x | First dword: %x", i, (i * 0x1000), *((uint32_t*)((i * 0x1000))));
    }
}
void sched_mem_unmap_proc(sched_process_t* proc) {
    for(int i = 0; i < proc->proc_size; i++) {
        free_page_noset((i * 0x1000));
    }
}
void sched_TraverseList() {
    if((void*)proc_list_head == 0) {
        kprintf("Process list is empty\n");
        return;
    }
    sched_process_t* iter = proc_list_head;
    int count = 0;
    kprintf("Traversing process list:\n");
    do {
        kprintf("Process %i at physical address %x\n", count, (uint32_t)iter->proc_entrypoint_physical);
        sc_poll_tty_buf();
        iter = iter->next;
        count++;
    } while((void*)iter != (void*)proc_list_head);
}