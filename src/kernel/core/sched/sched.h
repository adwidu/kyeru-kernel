#ifndef SCHED_H
#define SCHED_H

typedef struct sched_process {
    void* proc_entrypoint_virtual;
    void* proc_entrypoint_physical;
    char* proc_name;
    size_t proc_size; // in pages
    struct sched_task* task;
    struct sched_process* next;
    struct sched_process* prev;
    struct sched_process* last;
} sched_process_t;


enum task_state {
    TASK_RUNNING,
    TASK_DEAD,
    TASK_PAUSED
};

void sched_Initialize();


void sched_AddProc(void* proc_entrypoint, char* proc_name);
size_t sched_hook(void*);
size_t sched_get_call_count_internal();
void sched_CreateTask(sched_process_t*);
void sched_taskTrampoline();
void sched_NoTasksLeftError();
void sched_ZombieCatcher();

char* sched_GetCurrentTaskIDName();
int sched_GetCurrentTaskID();
#endif