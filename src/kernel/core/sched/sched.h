#ifndef SCHED_H
#define SCHED_H

typedef struct sched_process {
    void* proc_entrypoint_virtual;
    void* proc_entrypoint_physical;
    char* proc_name;
    uint32_t proc_size; // in pages
    struct sched_task* task;
    struct sched_process* next;
    struct sched_process* last;
} sched_process_t;

typedef struct sched_task {

    struct sched_process* proc;
    uint32_t tid; // Task ID
    uint32_t eflags;
    uint32_t stack;
    uint32_t cs;
    uint32_t eip;    // Instruction Pointer
    uint32_t ebp;    // Base Pointer
    uint32_t esp;    // stack Pointer
    uint32_t edi;    // Destination Index Register
    uint32_t esi;    // Source Index Register
    uint32_t ebx;    // Base Register
    uint32_t edx;    // Data Register
    uint32_t ecx;    // Counter Register
    uint32_t eax;    // Accumulator Register

} sched_task_t;




void sched_Initialize();
void sched_AddProc(void* proc_entrypoint, char* proc_name);
void sched_hook(void*, void*);
uint32_t sched_get_call_count_internal();
void sched_mem_map_proc(sched_process_t*);
void sched_mem_unmap_proc(sched_process_t*);
void sched_TraverseList();
#endif