#ifndef PROCESS_H
#define PROCESS_H

#define FILEDESCRIPTORS 255
enum signals{
    SIGKILL     = 0,
    SIGINT      = 1,
    SIGTRAP     = 2,
    SIGEXC      = 3,
    SIGCLK      = 4, 


    SIGCOUNT

};

typedef struct process {
    size_t entry;
    char* procName;
    size_t procSize; // in pages
    struct processTask* task;
    struct process* next;
    struct process* prev;
    struct process* last;
}__attribute__((packed)) process_t;


enum task_state {
    TASK_RUNNING,
    TASK_DEAD,
    TASK_PAUSED,
    TASK_WAIT
};

typedef struct waitCondition {
    bool (*ready)(void *);
    void *context;
} waitCondition_t;
typedef struct processTask {
    
    waitCondition_t waitCondition;
    
    struct process* proc;
    uint8_t state;

    uint32_t taskID;
    size_t exitCode;
    

    uint16_t signals;
    void* signalTraps[SIGCOUNT];

    void* fds[FILEDESCRIPTORS];
    
    size_t stack;
    struct interruptData* frame;

} processTask_t;

void* process_create(void*, char*);
void process_add_task(process_t*);

void process_task_trampoline();
void* process_create_stdio(process_t*);


#endif
