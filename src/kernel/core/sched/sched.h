#ifndef SCHED_H
#define SCHED_H

typedef struct sched_process {
    void* proc_entrypoint;
    struct sched_task* task;
    struct sched_process* next;
    struct sched_process* last;
} sched_process_t;

typedef struct sched_task {

    struct sched_process* proc;
    uint32_t tid; // Task ID
    uint32_t eip;    // Instruction Pointer
    uint32_t ebp;    // Base Pointer
    uint32_t edi;    // Destination Index Register
    uint32_t esi;    // Source Index Register
    uint32_t ebx;    // Base Register
    uint32_t edx;    // Data Register
    uint32_t ecx;    // Counter Register
    uint32_t eax;    // Accumulator Register
    uint32_t size; // in pages
    uint32_t physical_address;
    uint32_t virtual_address;
} sched_task_t;




void sched_Initialize();
void sched_AddProc(void* proc_entrypoint);
void sched_hook(void*, void*);
uint32_t sched_get_call_count_internal();

#endif