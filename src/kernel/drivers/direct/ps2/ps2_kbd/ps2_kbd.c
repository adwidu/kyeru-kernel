#include <kernel/cpuio.h>
#include <kernel/drivers/direct/ps2/ps2_kbd/ps2_kbd.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>


#define KEYBOARD_PORT 0x60
#define KEYBOARD_COMMAND_PORT 0x64

char* ASCII_Table = "\0001234567890-=\b\0qwertyuiop[]\n\0asdfghjkl;'\\\0\0zxcvbnm,./\0\0\0 \0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0";
char LEDS = 0;
Scancode_t last_scan = {0x00,0x00,0x00,0x00};

void ps2kb_init() {
    // Check if keyboard is translating Set1 to Set2
    outb(KEYBOARD_COMMAND_PORT, 0x20); // Get current state
    io_wait();
    unsigned char status = inb(KEYBOARD_PORT);
    if ((status & 0b00100000) == 0b00100000) {
        outb(KEYBOARD_COMMAND_PORT, 0x60); // Disable translation
        io_wait();
        outb(KEYBOARD_PORT, status ^ 0b00100000); // Set translation off
        io_wait();
    }

    // Check set 1
    outb(KEYBOARD_PORT, 0xF0);
    outb(KEYBOARD_PORT, 0x01); // Try to set Set1
    io_wait();
    unsigned char response = inb(KEYBOARD_PORT);
    unsigned char responseArg = inb(KEYBOARD_PORT);
    if(response != 0xFA && responseArg != 0xFE) {
        sc_print_string("Error setting keyboard to Set1", 0, 0, SCR_CB_BLACK, SCR_CF_RED);
        return;
    }
    else {
        outb(KEYBOARD_PORT, 0xF0); // Get Set1
        io_wait();
        outb(KEYBOARD_PORT, 0x00); // Get Set1
        io_wait();

        response = inb(KEYBOARD_PORT);
        ps2kb_wait_for_ack();
        sc_print_string("Keyboard Set1 initialized", 0, 0, SCR_CB_BLACK, SCR_CF_GREEN);
        responseArg = inb(KEYBOARD_PORT);
        if(responseArg != 0x43) {
            sc_print_string("Set1 is not supported", 0, 0, SCR_CB_BLACK, SCR_CF_RED);
        }
        else {
            sc_print_string("Keyboard Set1 is supported", 0, 0, SCR_CB_BLACK, SCR_CF_GREEN);
            last_scan.set = 0x01; // Initialize last scan set to 0x00
        }
    }
    // Check set 2
    outb(KEYBOARD_PORT, 0xF0);
    outb(KEYBOARD_PORT, 0x02); // Try to set Set3
    io_wait();
    response = inb(KEYBOARD_PORT);
    responseArg = inb(KEYBOARD_PORT);
    if(response != 0xFA && responseArg != 0xFE) {
        sc_print_string("Error setting keyboard to Set2", 0, 0, SCR_CB_BLACK, SCR_CF_RED);
    }
    else {
        outb(KEYBOARD_PORT, 0xF0); // Get Set2
        io_wait();
        outb(KEYBOARD_PORT, 0x00); // Get Set2
        io_wait();

        ps2kb_wait_for_ack();
        sc_print_string("Keyboard Set2 initialized", 0, 0, SCR_CB_BLACK, SCR_CF_GREEN);
        response = inb(KEYBOARD_PORT);
        if(response != 0x41) {
            sc_print_string("Set2 is not supported", 0, 0, SCR_CB_BLACK, SCR_CF_RED);
        }
        else {
            sc_print_string("Keyboard Setw is supported", 0, 0, SCR_CB_BLACK, SCR_CF_GREEN);
            last_scan.set = 0x02; // Initialize last scan set to 0x00
        }
    }
    // Check set 3
    outb(KEYBOARD_PORT, 0xF0);
    outb(KEYBOARD_PORT, 0x03); // Try to set Set3
    io_wait();
    response = inb(KEYBOARD_PORT);
    responseArg = inb(KEYBOARD_PORT);
    if(response != 0xFA && responseArg != 0xFE) {
        sc_print_string("Error setting keyboard to Set3", 0, 0, SCR_CB_BLACK, SCR_CF_RED);
    }
    else {
        outb(KEYBOARD_PORT, 0xF0); // Get Set3
        io_wait();
        outb(KEYBOARD_PORT, 0x00); // Get Set3
        io_wait();

        response = inb(KEYBOARD_PORT);
        ps2kb_wait_for_ack();
        sc_print_string("Keyboard Set3 initialized", 0, 0, SCR_CB_BLACK, SCR_CF_GREEN);
        responseArg = inb(KEYBOARD_PORT);
        if(responseArg != 0x3f) {
            sc_print_string("Set3 is not supported", 0, 0, SCR_CB_BLACK, SCR_CF_RED);
        }
        else {
            sc_print_string("Keyboard Set3 is supported", 0, 0, SCR_CB_BLACK, SCR_CF_GREEN);
            last_scan.set = 0x03; // Initialize last scan set to 0x00
        }
    }
    sc_print_string("Keyboard Set", 0, 2, SCR_CB_BLACK, SCR_CF_GREEN);
    sc_print_hex(last_scan.set, 14, 2, SCR_CB_BLACK, SCR_CF_GREEN);
    // Enable keyboard interrupts
    outb(KEYBOARD_COMMAND_PORT, 0xAE); // Enable keyboard interrupts
    io_wait();

}

void ps2kb_irq_handler() {
    return; 
    sc_printf("PS2 Keyboard IRQ Handler\n", 0x00);
    Scancode_t scancode;
    scancode.set = ps2kb_get_last_scan().set;
    scancode.is_make = ps2kb_scan_is_make(scancode);
    ps2kb_set_last_scan(scancode);
    
}

Scancode_t ps2kb_read() {
}

bool ps2kb_scan_is_make(Scancode_t scancode) {
    switch (scancode.set)
    {

    case 0x01:
        if((scancode.scancodeLO & 0b10000000) == 0b10000000) {
            return false;
        }
        return true;
    break;
    case 0x02:
        if(scancode.scancodeLO == 0xF0) {
            return false;
        }
        return true;

    case 0x03:
        if(scancode.scancodeLO == 0xF0) {
            return false;
        }
        return true;

    default:
        return false;
    }

}

char ps2kb_scan_char(Scancode_t scancode) {
}
void ps2kb_set_last_scan(Scancode_t ch) {
    last_scan = ch;
}
Scancode_t ps2kb_get_last_scan()
{
    Scancode_t ls = last_scan;
    return ls;
}
void ps2kb_wait_for_ack() {
    unsigned char ack = 0;
    while(ack != 0xFA) {
        ack = inb(KEYBOARD_PORT);
        io_wait();
    }
}