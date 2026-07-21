#include <kernel/boot/drivers/vga_text/vga_text.h>
#include <kernel/core/sched/sched.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/core/mm/memUtils/memUtils.h>
#include <kernel/core/int_handle/int_handle.h>
#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <testTasks/tasks.h>


size_t schedLastID = 0;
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
    pit_init(0x0A00);
    isr_hook_call(0x20, &sched_hook);

}

void sched_add_proc(void* procEntryPoint, char* procName) {
    bool ints = int_enabled();
    cli();

    sched_process_t* newProc = kmalloc(sizeof(sched_process_t));

    newProc->procEntryPoint = (size_t)procEntryPoint;
    newProc->procName = procName;
    newProc->next = procListHead;
    newProc->task = 0;
    
    if(procListHead == nullptr) {
        procListHead = newProc;
        procListHead->prev = procListHead;
        procListHead->last = procListHead;

    } else {
        newProc->prev = procListHead->last;
        
        procListHead->last->next = newProc;
        procListHead->last = newProc;

    }
    sched_create_task(newProc);
    if(ints)
        sti();
}

size_t sched_hook(void* irqDat) {
    if((void*)procListHead == nullptr) {
        return 0;
    }
    if(currentProc == nullptr) {
        currentProc = procListHead;
    }

    if (currentProc != nullptr && currentProc->task != nullptr) {
        currentProc->task->frame = irqDat;
    }

    currentProc = currentProc->next;
    
        
    if(currentProc && currentProc->task && (currentProc->task->state == TASK_PAUSED || currentProc->task->state == TASK_DEAD)) {

        sched_process_t* start = currentProc;
        while (currentProc && currentProc->task && (currentProc->task->state == TASK_PAUSED || currentProc->task->state == TASK_DEAD)) {
            currentProc = currentProc->next;
            if (currentProc == start) {
                sched_no_tasks_left_error(); // or idle task
            }
        }
    }
    return (size_t)currentProc->task->frame;
}

void sched_create_task(sched_process_t* proc) {

    if((void*)proc->task == 0x0) {
        cli();
        proc->task = kmalloc(sizeof(sched_task_t));

        proc->task->stack = (size_t)kmalloc(0x1000);


        kmemset(&proc->task->frame, 0x00, sizeof(proc->task->frame));
        size_t stack_top = proc->task->stack + PAGE_SIZE;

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
    void (*entry)() = 0;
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
    kLog("No tasks or all idle, halting system");
    cli();
    halt_cpu();
}
void sched_zombie_catcher() {
    kLog("[ZombieCatcher] Starting!");

    while(1) {
        cli();

        sched_process_t* proc = currentProc->next;

        while(proc != nullptr && proc->task != nullptr && proc != currentProc) {
            sched_process_t* next = proc->next;        

            if(proc->task->state == TASK_DEAD || proc->procName == "dummyTask") {
                if(pendCleanProc != nullptr) {        
                    kfree(pendCleanProc->task->stack);
                    kfree((size_t)pendCleanProc->task);
                    kfree((size_t)pendCleanProc);
                    pendCleanProc = nullptr;
                }

                pendCleanProc = proc;

                bool wasLast = (pendCleanProc == procListHead->last);

                if(proc == procListHead)
                    procListHead = next;    



                if (wasLast)
                    procListHead->last = pendCleanProc->prev;

                proc->prev->next = proc->next;
                proc->next->prev = proc->prev;
            }
            
            proc = next;
            
        }

        sched_process_t* iter = procListHead;
        int count = 0;
        int deadCount = 0;

        do {

            if(iter->task->state != TASK_RUNNING)
                deadCount++;

            iter = iter->next;
            count++;
        } while((void*)iter != (void*)procListHead);
    
        if(deadCount >= count - 2)
            sched_no_tasks_left_error();
        sti();
        

    }
}
void sched_dump() {

    sched_process_t* iter = procListHead;
    while (iter && iter->task) {
        kLog("[SCHEDULER DUMP] Task %d%s@ 0x%x\n\tTASK = 0x%x\n\tStack = 0x%x\n\tEIP = 0x%x\n\tProcName = \"%s\"\n\tEntry point = 0x%x\n\tNext = 0x%x\n\tPrev = 0x%x\n\tState = %s",
            iter->task->taskID,
            (iter == currentProc ? " * ": " "),
            iter,
            iter->task,
            iter->task->stack,
            iter->task->frame->eip,
            iter->procName,
            iter->procEntryPoint,
            iter->next,iter->prev,
            (iter->task->state == TASK_RUNNING ? "RUNNING" : (iter->task->state == TASK_DEAD ? "DEAD" : "PAUSED")));
        iter = iter->next;
        if (iter == procListHead) {
            break;
        }
    }
}

char* sched_get_current_task_id_name() {
    return currentProc->procName;
} 
int sched_get_current_task_id() {
    return currentProc->task->taskID;
}
