#include <testTasks/tasks.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>
void testTask_1() {
    uint32_t second = get_sysclock()->second;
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