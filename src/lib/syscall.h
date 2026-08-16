#ifndef SYSCALL_USR_H
#define SYSCALL_USR_H
void exit(size_t);
int read(int, void*, size_t);
int write(int, void*, size_t);
#endif