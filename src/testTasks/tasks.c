#include <testTasks/tasks.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
void testTask_1() {
    while(1) {
        kprintf("A");
        sc_poll_tty_buf();
    }
}
void testTask_2() {
    while(1) {
        kprintf("B");
        sc_poll_tty_buf();
    }
}