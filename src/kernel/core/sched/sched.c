/*
 * SPDX-FileCopyrightText: 2026 Adwidu
 * SPDX-License-Identifier: GPL-2.0-only
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, version 2 of the License.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <https://www.gnu.org/licenses/>.
 */

#include <kernel/core/sched/sched.h>
#include <kernel/core/sched/process/process.h>

#include <kernel/core/mm/kHeap/kHeap.h>
#include <lib/string.h>

#include <kernel/core/intHnd/intHnd.h>

#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>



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



    if(currentProc && currentProc->task && currentProc->task->state != TASK_RUNNING) {

        process_t* start = currentProc;
        while (currentProc && currentProc->task && currentProc->task->state != TASK_RUNNING) {

            if(currentProc->task->state == TASK_WAIT) {
                if(currentProc->task->waitCondition.ready(currentProc->task->waitCondition.context)) {
                    currentProc->task->state = TASK_RUNNING;
                    return (size_t)currentProc->task->frame;
                }
            }
            currentProc = currentProc->next;
            if (currentProc == start) {
                sched_no_tasks_left_error(); // or idle task
            }
        }
    }

    return (size_t)currentProc->task->frame;
}

void sched_no_tasks_left_error() {
    kLog("[SCHEDULER] No tasks or all idle, halting system");
    sched_dump();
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
                    kfree((void*)pendCleanProc->task->stack);
                    kfree(pendCleanProc->task);
                    kfree(pendCleanProc);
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

            if(iter->task->state != TASK_RUNNING && iter->task->state != TASK_WAIT)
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
            (iter->task->state == TASK_RUNNING ? "RUNNING" : (iter->task->state == TASK_DEAD ? "DEAD" : ( iter->task->state == TASK_WAIT ? "WAITING" : "PAUSED"))));
        iter = iter->next;
        if (iter == procListHead) {
            break;
        }
    }
}
void sched_set_wait_current(void* context, bool(*callback)(void*) ) {
    
    currentProc->task->waitCondition.context = context;
    currentProc->task->waitCondition.ready = callback;
    currentProc->task->state = TASK_WAIT;
    
    interrupt(0x20);
    return;

}