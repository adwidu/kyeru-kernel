#include <testTasks/tasks.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
void testTask_1() {
    void* tty = tty_get_new_handle();
    sc_request_show_tty(tty);
    while(1) {
        tty_kprintf(tty,"Task 1\n");
        halt_cpu();
    }
    tty_release_handle(tty);
}
void testTask_2() {
    void* tty = tty_get_new_handle();
    while(1) {
        tty_kprintf(tty,"Task 2");
    }
    tty_release_handle(tty);
}