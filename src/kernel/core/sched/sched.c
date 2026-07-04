#include <kernel/boot/drivers/vga_text/vga_text.h>
#include <kernel/core/sched/sched.h>
#include <kernel/core/mem/kstdmem.h>
#include <kernel/core/int_handle/int_handle.h>
#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <testTasks/tasks.h>


size_t schedLastID = 0;
size_t schedCalls = 0;
size_t defaultEFlags = 0x00200246;
size_t defaultCS = 0x00000008;
sched_process_t* procListHead = nullptr;
sched_process_t* currentProc = nullptr;
sched_process_t* pendCleanProc = nullptr;


typedef struct sched_task {
    uint32_t taskID;
    struct sched_process* proc;
    size_t stack;
    uint8_t state;
    struct interrupt_data* frame;

} sched_task_t;




void sched_init() {
    pit_init();
    isr_hook_call(0x20, &sched_hook);

}

void sched_add_proc(void* procEntryPoint, char* procName) {
    cli();
    b_sc_kprintf("Creating a new process");
    sched_process_t* newProc = kmalloc(sizeof(sched_process_t));
    
    if(procListHead == nullptr) {
        procListHead = newProc;
        newProc->next = procListHead;
        newProc->prev = procListHead;
        newProc->last = procListHead;
    }
    
    newProc->next = procListHead;
    newProc->prev = procListHead->last;
    procListHead->last->next = newProc;
    procListHead->last = newProc;
    

    
    newProc->procEntryPoint = procEntryPoint;
    newProc->procName = procName;
    newProc->task = 0;

    sched_create_task(newProc);


}

size_t sched_hook(void* irqDat) {

    if((void*)procListHead == nullptr) {
        return 0;
    }
    schedCalls++;

    schedCalls = 0;
    bool firstCall = false;


    if(currentProc == nullptr) {
        currentProc = procListHead->last;
        firstCall = true;
    }
    struct interrupt_data* frame = irqDat;

    if (currentProc != nullptr && currentProc->task != nullptr && !firstCall) {
        currentProc->task->frame = irqDat;
    }
    currentProc = currentProc->next;
    
    sched_process_t *start = currentProc;
    while (currentProc && currentProc->task && currentProc->task->state == TASK_PAUSED) {
        currentProc = currentProc->next;
        if (currentProc == start) {
            sched_no_tasks_left_error(); // or idle task
        }
    }

    return (size_t)currentProc->task->frame;        
}
size_t sched_get_call_count_internal() {
    return schedCalls;
}

void sched_create_task(sched_process_t* proc) {
    if((void*)proc->task == 0x0) {
        proc->task = kmalloc(sizeof(sched_task_t));

        proc->task->stack = (size_t)kmalloc(0x1000);

        kmemset(&proc->task->frame, 0x00, sizeof(proc->task->frame));
        size_t stack_top = proc->task->stack + 0x1000;

        size_t* sp = (size_t*)stack_top;
        *(--sp) = (size_t)proc->procEntryPoint;
        struct interrupt_data* frame = (struct interrupt_data*)(sp - 1 - sizeof(struct interrupt_data));

        kmemset(frame, 0, sizeof(*frame));

        frame->eip      = (size_t)&sched_task_trampoline;
        frame->cs       = defaultCS;
        frame->eflags   = defaultEFlags | (1 << 9); // IF
        frame->int_no   = 0;
        frame->err = 0;

        frame->esp_dummy = stack_top;
        frame->ebp       = stack_top;

        proc->task->frame = frame;
        proc->task->state = TASK_RUNNING;
        proc->task->taskID = schedLastID++;

    }
}
void sched_task_trampoline() {
    cli();
    void (*entry)();
    entry = (void (*)())currentProc->procEntryPoint;
    sti();
    entry();
    cli();
    currentProc->task->state = TASK_DEAD;
    sti();
    while(1) {halt_cpu()};
}
void sched_no_tasks_left_error() {
    ((tty_handle_t*)tty_get_current_handle())->cursorX = 0;
    ((tty_handle_t*)tty_get_current_handle())->cursorY = 24;
    ((tty_handle_t*)tty_get_current_handle())->currentScreenColor = 0x4F;
    kprintf("No tasks or all idle, halting system");
    sc_poll_tty_buf();
    cli();
    halt_cpu();
}
void sched_zombie_catcher() {


    while(1) {
        cli();

        sched_process_t* proc = currentProc->next;

        while(proc != 0x0000 && proc->task != 0x0000 && proc != currentProc) {
            sched_process_t* next = proc->next;        

            if(proc->task->state == TASK_DEAD) {

                if(pendCleanProc != nullptr) {        
                    kfree(pendCleanProc->task->stack, 0x1000);
                    kfree((size_t)pendCleanProc, 0x1000);
                    pendCleanProc = nullptr;
                }

                pendCleanProc = proc;
                


                bool wasLast = (pendCleanProc == procListHead->last);

                if(proc == procListHead)
                    procListHead = next;

                proc->prev->next = proc->next;
                proc->next->prev = proc->prev;


                if (wasLast)
                    procListHead->last = pendCleanProc->prev;

            }
            proc = next;
        }

        sched_process_t* iter = procListHead;
        sched_process_t* zombieCatcher;
        int count = 0;
        int deadCount = 0;

        do {
            if(iter->procName == "zombieCatcher") {
                zombieCatcher = iter;
            }

            if(iter->task->state != TASK_RUNNING)
                deadCount++;

            iter = iter->next;
            count++;
        } while((void*)iter != (void*)procListHead);
    
        if(deadCount == count - 1)
            sched_no_tasks_left_error();
        

        sti();
    }
}

char* sched_get_current_task_id_name() {
    return currentProc->procName;
} 
int sched_get_current_task_id() {
    return currentProc->task->taskID;
}
