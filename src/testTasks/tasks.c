#include <testTasks/tasks.h>
#include <lib/syscall.h>
#include <kernel/core/sched/sched.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/abstract/kDevice/kDevice.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>

void test_task_1() {
    uint8_t buf[255];
    while (1)
    {
        size_t n = read(0,buf,255);
        if (n > 0) {
            for(int i = 0; i < n; i++) {
                kprintf("%s", buf); 
            }
        }
    }

}
/*
void test_task_1() {

    uint8_t buf[256];
    kDevice_t* keyboard = kDevice_open_type(KDEVICE_TYPE_KEYBOARD);
    while(true) {
        
        size_t iLim = kDevice_read(keyboard,buf);
        cli();
        for(uint16_t i = 0; i < iLim; i++) {
            kprintf("%d\n", buf[i++]); 
        }
        sti();
        
    }
}
*/