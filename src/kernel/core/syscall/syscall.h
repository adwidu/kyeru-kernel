#ifndef SYSCALL_H
#define SYSCALL_H

enum SYSCALLS {
    
    SYS_WRITE = 0,
    SYS_READ = 1,
    SYS_OPEN = 2,
    SYS_CLOSE = 3,    
    SYS_EXIT = 4,
    SYS_KILL = 5,
    SYS_YIELD 
};
void syscall_init();
size_t syscall_hook(void*);


#endif