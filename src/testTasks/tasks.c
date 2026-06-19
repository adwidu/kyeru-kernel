#include <testTasks/tasks.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>
void test_task_1() {
    for(int i = 20; i > 0; i--) {
        kprintf("A"); 
        sc_poll_tty_buf();
    }
}
void test_task_2() {
    for(int i = 10; i > 0; i--) {
        kprintf("B");
        sc_poll_tty_buf();
    }
}
void test_task_3() {
    for(int i = 50; i > 0; i--) {
        kprintf("C");
        sc_poll_tty_buf();
    }
}
void test_task_4() {
    for(int i = 30; i > 0; i--) {
        kprintf("D");
        sc_poll_tty_buf();
    }
}
void test_task_5() {
    for(int i = 100; i > 0; i--) {
        kprintf("E");
        sc_poll_tty_buf();
    }
}
void test_task_6() {
    for(int i = 5; i > 0; i--) {
        kprintf("F");
        sc_poll_tty_buf();
    }
}
void test_task_7() {
    for(int i = 24; i > 0; i--) {
        kprintf("G");
        sc_poll_tty_buf();
    }
}
void test_task_8() {
    for(int i = 7; i > 0; i--) {
        kprintf("H");
        sc_poll_tty_buf();
    }
}
void test_task_9() {
    for(int i = 100; i > 0; i--) {
        kprintf("I");
        sc_poll_tty_buf();
    }
}
