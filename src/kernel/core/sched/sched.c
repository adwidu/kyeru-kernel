#include <kernel/core/sched/sched.h>
#include <kernel/core/mem/kstdmem.h>
#include <kernel/mem/mem.h>
#include <kernel/core/int_handle/int_handle.h>
#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <testTasks/tasks.h>

extern void freeIDPages(void);

size_t sched_last_id = 0;
size_t sched_calls = 0;
size_t default_eflags = 0x00200246;
size_t default_cs = 0x00000008;
sched_process_t* proc_list_head = nullptr;
sched_process_t* current_proc = nullptr;
sched_process_t* pend_clean_proc = nullptr;



typedef struct sched_task {
    uint32_t taskID;
    struct sched_process* proc;
    size_t stack;
    uint8_t state;
    struct interrupt_data* frame;

} sched_task_t;




void sched_Initialize() {
    pit_init();
    int_hook_call(0x20, &sched_hook);

}

void sched_AddProc(void* proc_entrypoint_physical, char* proc_name) {
    disable_interrupts();

    if(proc_list_head == nullptr) {
        proc_list_head = kmalloc(sizeof(sched_process_t));
        proc_list_head->proc_entrypoint_physical = proc_entrypoint_physical;
        proc_list_head->proc_entrypoint_virtual = proc_entrypoint_physical;
        proc_list_head->proc_name = proc_name;
        proc_list_head->next = proc_list_head;
        proc_list_head->prev = proc_list_head;
        proc_list_head->last = proc_list_head;
        proc_list_head->task = 0;

        sched_CreateTask(proc_list_head);
        return;
    }
    sched_process_t* newProc = kmalloc(sizeof(sched_process_t));
    newProc->proc_entrypoint_physical = proc_entrypoint_physical;
    newProc->proc_entrypoint_virtual = proc_entrypoint_physical;
    newProc->proc_name = proc_name;
    newProc->task = 0;
    newProc->next = proc_list_head;
    newProc->prev = proc_list_head->last;
    proc_list_head->last->next = newProc;
    proc_list_head->last = newProc;
    sched_CreateTask(newProc);


}

size_t sched_hook(void* irqDat) {

    if((void*)proc_list_head == nullptr) {
        return 0;
    }
    sched_calls++;

    sched_calls = 0;
    bool first_call = false;


    if(current_proc == nullptr) {
        current_proc = proc_list_head->last;
        first_call = true;
    }
    struct interrupt_data* frame = irqDat;

    if (current_proc != nullptr && current_proc->task != nullptr && !first_call) {
        current_proc->task->frame = irqDat;
    }
    current_proc = current_proc->next;
    
    sched_process_t *start = current_proc;
    while (current_proc && current_proc->task && current_proc->task->state == TASK_PAUSED) {
        current_proc = current_proc->next;
        if (current_proc == start) {
            sched_NoTasksLeftError(); // or idle task
        }
    }

    return (size_t)current_proc->task->frame;        
}
size_t sched_get_call_count_internal() {
    return sched_calls;
}

void sched_CreateTask(sched_process_t* proc) {
    if((void*)proc->task == 0x0) {
        proc->task = kmalloc(sizeof(sched_task_t));

        proc->task->stack = (size_t)kmalloc(0x1000);

        kmemset(&proc->task->frame, 0x00, sizeof(proc->task->frame));
        size_t stack_top = proc->task->stack + 0x1000;

        size_t* sp = (size_t*)stack_top;
        *(--sp) = (size_t)proc->proc_entrypoint_virtual;
        struct interrupt_data* frame = (struct interrupt_data*)(sp - 1 - sizeof(struct interrupt_data));

        kmemset(frame, 0, sizeof(*frame));

        frame->eip      = (size_t)&sched_taskTrampoline;
        frame->cs       = default_cs;
        frame->eflags   = default_eflags | (1 << 9); // IF
        frame->int_no   = 0;
        frame->err = 0;

        frame->esp_dummy = stack_top;
        frame->ebp       = stack_top;

        proc->task->frame = frame;
        proc->task->state = TASK_RUNNING;
        proc->task->taskID = sched_last_id++;

    }
}
void sched_taskTrampoline() {
    disable_interrupts();
    void (*entry)();
    entry = (void (*)())current_proc->proc_entrypoint_virtual;
    enable_interrupts();
    entry();
    disable_interrupts();
    current_proc->task->state = TASK_DEAD;
    enable_interrupts();
    while(1) {halt_cpu()};
}
void sched_NoTasksLeftError() {
    ((tty_handle_t*)tty_get_current_handle())->cursor_x = 0;
    ((tty_handle_t*)tty_get_current_handle())->cursor_y = 24;
    ((tty_handle_t*)tty_get_current_handle())->scroll_offset = 0;
    ((tty_handle_t*)tty_get_current_handle())->current_screen_color = 0x4F;
    kprintf("No tasks or all idle, halting system");
    sc_poll_tty_buf();
    disable_interrupts();
    halt_cpu();
}
void sched_ZombieCatcher() {


    while(1) {
        disable_interrupts();
        sched_process_t* proc = current_proc->next;

        while(proc != 0x0000 && proc->task != 0x0000 && proc != current_proc) {
            sched_process_t* next = proc->next;        

            if(proc->task->state == TASK_DEAD) {

                if(pend_clean_proc != nullptr) {        
                    kfree(pend_clean_proc->task->stack, 0x1000);
                    kfree((size_t)pend_clean_proc, 0x1000);
                    pend_clean_proc = nullptr;
                }

                pend_clean_proc = proc;
                


                bool was_last = (pend_clean_proc == proc_list_head->last);

                if(proc == proc_list_head)
                    proc_list_head = next;

                proc->prev->next = proc->next;
                proc->next->prev = proc->prev;


                if (was_last)
                    proc_list_head->last = pend_clean_proc->prev;

            }
            proc = next;
        }

        sched_process_t* iter = proc_list_head;
        sched_process_t* zombieCatcher;
        int count = 0;
        int dead_count = 0;

        do {
            if(iter->proc_name == "zombieCatcher") {
                zombieCatcher = iter;
            }

            if(iter->task->state != TASK_RUNNING)
                dead_count++;

            iter = iter->next;
            count++;
        } while((void*)iter != (void*)proc_list_head);
    
        if(dead_count == count - 1)
            sched_NoTasksLeftError();
        

        enable_interrupts();
    }
}

char* sched_GetCurrentTaskIDName() {
    return current_proc->proc_name;
} 
int sched_GetCurrentTaskID() {
    return current_proc->task->taskID;
}
