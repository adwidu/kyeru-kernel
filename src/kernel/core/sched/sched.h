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



void sched_Initialize();
void sched_AddProc(void* proc_entrypoint, char* proc_name);
void sched_hook(void*, void*);
uint32_t sched_get_call_count_internal();
void sched_mem_map_proc(sched_process_t*);
void sched_mem_unmap_proc(sched_process_t*);
void sched_TraverseList();
void sched_CreateTask(sched_process_t*);
#endif