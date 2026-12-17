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

#include <kernel/core/syscall/syscall.h>
#include <kernel/core/file/file.h>

#include <kernel/core/sched/sched.h>
#include <kernel/core/sched/process/process.h>

#include <kernel/core/intHnd/intHnd.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/drivers/abstract/tty/tty.h>

void syscall_init() {
    isr_hook_call(0x80, &syscall_hook);
}
size_t syscall_hook(void* data) {
    interruptData_t* intData = data; 
    switch(intData->eax)
    {
        case SYS_WRITE:
            int fd = intData->ebx;
            uint8_t* buffer = (uint8_t*)intData->ecx;
            size_t size = intData->edx;
            
            int write = file_write(((process_t*)sched_get_current_proc())->task->fds[fd], buffer, size);
            intData->eax = write;

            break;
        case SYS_READ:
            fd = intData->ebx;
            buffer = (uint8_t*)intData->ecx;
            size = intData->edx;
            
            int read = file_read(((process_t*)sched_get_current_proc())->task->fds[fd], buffer, size);

            intData->eax = read;
            break;
        case SYS_OPEN:
            break;
        case SYS_CLOSE:
            break;
        
        case SYS_EXIT:
            (((process_t*)sched_get_current_proc())->task)->exitCode = intData->ebx;
            sched_signal(sched_get_current_task_id(), SIGKILL);
            
            break;
        case SYS_KILL: 

            (((process_t*)sched_get_current_proc())->task)->exitCode = 9;
            sched_signal(sched_get_current_task_id(), SIGKILL);
            
            break;

        case SYS_YIELD:
            interrupt(0x20);
        break;

    }

    return 0;
}