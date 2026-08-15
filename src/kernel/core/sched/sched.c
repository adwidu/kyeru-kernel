#include <kernel/core/sched/sched.h>
#include <kernel/core/sched/process/process.h>

#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/core/mm/memUtils/memUtils.h>

#include <kernel/core/int_handle/int_handle.h>

#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/drivers/abstract/tty/tty.h>



process_t* procListHead = nullptr;
process_t* currentProc = nullptr;
process_t* pendCleanProc = nullptr;




void sched_init() {
    pit_init(0x0A00);
    isr_hook_call(0x20, &sched_hook);

}

void sched_add_proc(void* proc) {
    bool ints = int_enabled();
    cli();
    process_t* newProc = (process_t*)proc;

    
    if(procListHead == nullptr) {
        procListHead = newProc;
        procListHead->prev = procListHead;
        procListHead->last = procListHead;

    } else {
        newProc->prev = procListHead->last;
        
        procListHead->last->next = newProc;
        procListHead->last = newProc;
    }
    newProc->next = procListHead;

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

        process_t* start = currentProc;
        while (currentProc && currentProc->task && (currentProc->task->state == TASK_PAUSED || currentProc->task->state == TASK_DEAD)) {
            currentProc = currentProc->next;
            if (currentProc == start) {
                sched_no_tasks_left_error(); // or idle task
            }
        }
    }

    return (size_t)currentProc->task->frame;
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

    while(1) {
        cli();

        process_t* proc = currentProc->next;

        while(proc != nullptr && proc->task != nullptr && proc != currentProc) {
            process_t* next = proc->next;        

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

        process_t* iter = procListHead;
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

char* sched_get_current_task_id_name() {
    return currentProc->procName;
} 
int sched_get_current_task_id() {
    return currentProc->task->taskID;
}
void sched_signal(size_t task, uint16_t signal) {
    process_t* iter = procListHead;
    do {
        if(iter->task->taskID == task) 
        {
            switch(signal) {
                case SIGKILL:
                    iter->task->state = TASK_DEAD;
                break;
                default:
                    iter->task->signals |= (1 << signal); 
                break;
            }
        }
        iter = iter->next;
    } while(iter != procListHead);
}
void* sched_get_current_proc() {
    return currentProc;
}


void sched_dump() {

    process_t* iter = procListHead;
    while (iter && iter->task) {
        kLog("[SCHEDULER DUMP] Task %d%s@ 0x%x\n\tTASK = 0x%x\n\tStack = 0x%x\n\tEIP = 0x%x\n\tProcName = \"%s\"\n\tEntry point = 0x%x\n\tNext = 0x%x\n\tPrev = 0x%x\n\tState = %s",
            iter->task->taskID,
            (iter == currentProc ? " * ": " "),
            iter,
            iter->task,
            iter->task->stack,
            iter->task->frame->eip,
            iter->procName,
            iter->entry,
            iter->next,iter->prev,
            (iter->task->state == TASK_RUNNING ? "RUNNING" : (iter->task->state == TASK_DEAD ? "DEAD" : "PAUSED")));
        iter = iter->next;
        if (iter == procListHead) {
            break;
        }
    }
}