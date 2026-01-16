#include <testTasks/tasks.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>
void testTask_1() {
    for(int i = 20; i > 0; i--) {
        kprintf("A"); 
        sc_poll_tty_buf();
    }
}
void testTask_2() {
    for(int i = 10; i > 0; i--) {
        kprintf("B");
        sc_poll_tty_buf();
    }
}
void testTask_3() {
    for(int i = 50; i > 0; i--) {
        kprintf("C");
        sc_poll_tty_buf();
    }
}
void testTask_4() {
    for(int i = 30; i > 0; i--) {
        kprintf("D");
        sc_poll_tty_buf();
    }
}