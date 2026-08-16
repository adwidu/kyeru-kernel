#include <testTasks/tasks.h>
#include <lib/stdio.h>

void test_task_1() {
    for(int i = 0; i < 10; i++) {
        printf("Hello %s\n :D 0x%x\n", "World!", 0xDEADBEEF); 
    }
}