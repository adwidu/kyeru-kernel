#include <kernel/core/sched/sched.h>
#include <kernel/core/mem/kstdmem.h>
#include <kernel/boot/init/mem/mem.h>
#include <kernel/core/int_handle/int_handle.h>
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



typedef struct sched_task {

    struct sched_process* proc;
    uint32_t stack;
    struct interrupt_data dat;

} sched_task_t;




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
    newProc->last = proc_list_head->last;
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
    if(sched_calls >= SCHED_CALLS_THRESHOLD) {
        sched_calls = 0;
        bool first_call = false;
        if(current_proc == nullptr) {
            current_proc = proc_list_head->last;
            first_call = true;
        }
        struct interrupt_data* frame = irqDat;

        if (current_proc != nullptr && current_proc->task != nullptr) {
            
            kmemcpy(&current_proc->task->dat, irqDat, sizeof(current_proc->task->dat));
            
            kprintf("Current found esp: 0x%x\n", current_proc->task->dat.esp_dummy);
            sc_poll_tty_buf();

        }
        if((void*)current_proc->task == 0x0) {
            current_proc->task = kmalloc(sizeof(sched_task_t));

            current_proc->task->stack = (uint32_t)kmalloc(0x1000);
            uint32_t stack_top = (uint32_t)current_proc->task->stack + 0x1000;
            if(first_call) {
                kmemset(&current_proc->task->dat, 0x00, sizeof(current_proc->task->dat));
            }
            current_proc->task->dat.eip = (uint32_t)current_proc->proc_entrypoint_virtual;
            current_proc->task->dat.esp_dummy = stack_top;
            current_proc->task->dat.ebp = stack_top;
            current_proc->task->dat.eflags = default_eflags | (1<<9);
            current_proc->task->dat.cs = default_cs;
        }   
        
        
        current_proc = current_proc->next;



        if((void*)current_proc->task == 0x0) {
            current_proc->task = kmalloc(sizeof(sched_task_t));

            current_proc->task->stack = (uint32_t)kmalloc(0x1000);
            uint32_t stack_top = (uint32_t)current_proc->task->stack + 0x1000;
            if(first_call) {
                kmemset(&current_proc->task->dat, 0x00, sizeof(current_proc->task->dat));
            }
            current_proc->task->dat.eip = (uint32_t)current_proc->proc_entrypoint_virtual;
            current_proc->task->dat.esp_dummy = stack_top;
            current_proc->task->dat.ebp = stack_top;
            current_proc->task->dat.eflags = default_eflags | (1<<9);
            current_proc->task->dat.cs = default_cs;

        }
        else {
            kmemcpy(irqDat, &current_proc->task->dat,sizeof(struct interrupt_data));
        }
        kprintf("Moving to: 0x%x (Int frame 0x%x, stack 0x%x)\n", current_proc->task->dat.eip, &current_proc->task->dat, current_proc->task->dat.ebp);
        kprintf("Current expected esp: 0x%x\n", current_proc->task->dat.esp_dummy);
        sc_poll_tty_buf();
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