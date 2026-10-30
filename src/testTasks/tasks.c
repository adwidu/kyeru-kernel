#include <testTasks/tasks.h>
#include <lib/stdio.h>
#include <lib/syscall.h>

void test_task_1() {
    uint8_t* buf;
    read(0,buf,0);
    for(int i = 0; i < 10; i++) {
        printf("Hello World!:D"); 
    }
    printf("\nHI!"); 

}