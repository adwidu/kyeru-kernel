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

#include <kernel/core/sched/process/process.h>
#include <kernel/core/sched/sched.h>

#include <kernel/core/mm/kHeap/kHeap.h>
#include <lib/string.h>

#include <kernel/core/intHnd/intHnd.h>

#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/drivers/direct/pit/pit.h>

#include <kernel/core/file/file.h>

#define defaultEFlags 0x00200246
#define defaultCS 0x00000008
size_t procLastID = 0;

void *process_create(void *procEntry, char *procName)
{
    process_t *newProc = kmalloc(sizeof(process_t));
    newProc->procName = procName;
    newProc->entry = (size_t)procEntry;

    process_add_task(newProc);

    return newProc;
}

void process_add_task(process_t *proc)
{

    cli();
    proc->task = kmalloc(sizeof(processTask_t));

    proc->task->stack = (size_t)kmalloc(PAGE_SIZE);
    
    memset(&proc->task->frame, 0x00, sizeof(proc->task->frame));
    size_t stack_top = proc->task->stack + PAGE_SIZE;

    interruptData_t *frame = (interruptData_t*)(stack_top - sizeof(interruptData_t));

    memset(frame, 0, sizeof(*frame));

    frame->eip = (size_t)&process_task_trampoline;
    frame->cs = defaultCS;
    frame->eflags = defaultEFlags | (1 << 9); // IF
    frame->int_no = 0;
    frame->err = 0;

    frame->esp_dummy = stack_top;
    frame->ebp = stack_top;

    proc->task->frame = frame;
    proc->task->state = TASK_RUNNING;
    proc->task->taskID = procLastID++;
}

void process_task_trampoline()
{
    cli();
    process_t *v = (process_t *)sched_get_current_proc();
    void (*entry)() = (void *)v->entry;

    sti();

    entry();
    cli();
    sched_signal(sched_get_current_task_id(), SIGKILL);
    sti();
    while (1)
    {
        halt_cpu();
    };
}

