#ifndef SCHED_H
#define SCHED_H


void sched_init();


void sched_add_proc(void*);
size_t sched_hook(void*);




void sched_no_tasks_left_error();

void sched_zombie_catcher();

char* sched_get_current_task_id_name();

int sched_get_current_task_id();

void sched_signal(size_t, uint16_t);
void* sched_get_current_proc();
void sched_dump();
void sched_set_wait_current(void* context, bool(*callback)(void*) );

#endif