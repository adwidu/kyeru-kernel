#include <kernel/core/sched/process/process.h>
#include <kernel/core/sched/sched.h>

#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/core/mm/memUtils/memUtils.h>

#include <kernel/core/int_handle/int_handle.h>

#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/drivers/direct/pit/pit.h>

#include <kernel/core/file/file.h>

#define defaultEFlags 0x00200246
#define defaultCS 0x00000008
size_t procLastID = 0;

static const file_ops_t stdioFileOps = { 
    .read = &stdio_read,
    .write = &stdio_write
};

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
    proc->task = kmalloc(sizeof(process_task_t));

    proc->task->stack = (size_t)kmalloc(PAGE_SIZE);
    process_create_stdio(proc);
    
    kmemset(&proc->task->frame, 0x00, sizeof(proc->task->frame));
    size_t stack_top = proc->task->stack + PAGE_SIZE;

    struct interrupt_data *frame = (struct interrupt_data *)(stack_top - sizeof(struct interrupt_data));

    kmemset(frame, 0, sizeof(*frame));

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
        halt_cpu()
    };
}
void* process_create_stdio(process_t* proc) {
    file_t* stdin = file_create(FILE_OPMODE_R, stdioFileOps);
    stdin->openBy = proc->task->taskID;
    

    file_t* stdout = file_create(FILE_OPMODE_W, stdioFileOps);
    stdout->openBy = proc->task->taskID;

    file_t* stderr = file_create(FILE_OPMODE_W, stdioFileOps);
    stderr->openBy = proc->task->taskID;
    
    proc->task->fds[0] = stdin;
    proc->task->fds[1] = stdout;
    proc->task->fds[2] = stderr;

}

int stdio_read(void *f, size_t count, uint8_t *buffer)
{
    file_t *file = f;
    size_t i = 0;

    while (i < count && file->buf.size > 0) {
        buffer[i] = file->buf.buf[file->buf.tail];

        file->buf.tail =
            (file->buf.tail + 1) % FILE_BUFFER_MAX;

        file->buf.size--;
        i++;
    }

    return i;
}
int stdio_write(void *f, size_t count, uint8_t *buffer)
{
    file_t *file = f;
    size_t i = 0;

    while (i < count && file->buf.size < FILE_BUFFER_MAX) {
        file->buf.buf[file->buf.head] = buffer[i];

        file->buf.head =
            (file->buf.head + 1) % FILE_BUFFER_MAX;

        file->buf.size++;
        i++;
    }

    return i;
}