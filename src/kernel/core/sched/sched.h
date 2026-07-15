#ifndef SCHED_H
#define SCHED_H

typedef struct sched_process {
    size_t procEntryPoint;
    char* procName;
    size_t procSize; // in pages
    struct sched_task* task;
    struct sched_process* next;
    struct sched_process* prev;
    struct sched_process* last;
}__attribute__((packed)) sched_process_t;


enum task_state {
    TASK_RUNNING,
    TASK_DEAD,
    TASK_PAUSED
};

void sched_init();


void sched_add_proc(void* proc_entrypoint, char* proc_name);
size_t sched_hook(void*);
void sched_dump();
size_t sched_get_call_count_internal();
void sched_create_task(sched_process_t*);
void sched_task_trampoline();
void sched_no_tasks_left_error();
void sched_zombie_catcher();

char* sched_get_current_task_id_name();
int sched_get_current_task_id();
#endif