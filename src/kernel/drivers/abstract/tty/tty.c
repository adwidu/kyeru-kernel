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


#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/core/sched/sched.h>
#include <kernel/core/mm/kHeap/kHeap.h>

#include <kernel/core/sched/process/process.h>
#include <kernel/core/deviceRecon/kDevice/kDevice.h>
#include <kernel/core/file/file.h>

static const fileOps_t ttyFileOps = { 
    .read = &tty_read,
    .write = &tty_write
};

void tty_hook_stdio(void* tty, void* p) {
    process_t* proc = p;
    
    file_t* stdin = file_create(FILE_OPMODE_R, ttyFileOps);
    stdin->context.contextType = CONTEXT_TYPE_TTY;
    stdin->context.context = tty;
    
    file_t* stdout = file_create(FILE_OPMODE_W, ttyFileOps);
    stdout->context.contextType = CONTEXT_TYPE_TTY;
    stdout->context.context = tty;
    
    file_t* stderr = file_create(FILE_OPMODE_W, ttyFileOps);
    stderr->context.contextType = CONTEXT_TYPE_TTY;
    stderr->context.context = tty;
    
    proc->task->fds[0] = stdin;
    proc->task->fds[1] = stdout;
    proc->task->fds[2] = stderr;
}
bool tty_init (void* kDevice){
    kDevice_t* tty = kDevice;   
    terminalState_t* state = kmalloc(sizeof(terminalState_t));
    state->x = 0; 
    state->y = 0; 
    state->color = 0x0F; 
    tty->private = state;
    return 1;
}

int tty_read(void* file, size_t count, uint8_t* buf) {
    kLog("[Process] Waiting for input");
    sched_set_wait_current(file, &tty_has_input);
    kLog("[Process] Got Input!");
    return 0;
}
int tty_write(void* f, size_t count, uint8_t* buf) {
    file_t* file = f;
    kDevice_t* tty = file->context.context;
    
    terminalState_t* state = tty->private;
    kDevice_control(state->OutputBackend,0,state);
    size_t returnval = kDevice_write(state->OutputBackend,buf,count);
    kDevice_control(state->OutputBackend,1,state);

    return returnval;
}
void tty_set_backend(void* ttyD, void* backendD) {
    kDevice_t* tty = ttyD;
    kDevice_t* backend = backendD;

    terminalState_t* state = tty->private;
    state->OutputBackend = backend;
    kDevice_read(state->OutputBackend,state,0);
}
bool tty_has_input(void* file) {
    int returnVal = 0;

    return false;
}