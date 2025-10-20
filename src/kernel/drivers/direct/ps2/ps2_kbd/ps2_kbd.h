#ifndef PS2_KEYBOARD_H
#define PS2_KEYBOARD_H

typedef struct Scancode_t {
    unsigned char set;
    unsigned char scancodeEXT;
    unsigned char scancodeLO;
    bool is_make;
    unsigned char mods; // Modifier keys state
} Scancode_t;

void ps2kb_irq_handler();
void ps2kb_init();
void ps2kb_wait_for_ack();


Scancode_t ps2kb_read();
char ps2kb_scan_char(Scancode_t);
bool ps2kb_scan_is_make(Scancode_t);
void ps2kb_set_last_scan(Scancode_t);
Scancode_t ps2kb_get_last_scan();
char ps2kb_get_mods();

enum KB_VK {
    KB_VK_ESCAPE = 0x1D,
    KB_VK_F1 = 0x3B,
    KB_VK_F2 = 0x3C,
    KB_VK_F3 = 0x3D,
    KB_VK_F4 = 0x3E,
    KB_VK_F5 = 0x3F,
    KB_VK_F6 = 0x40,
    KB_VK_F7 = 0x41,
    KB_VK_F8 = 0x42,
    KB_VK_F9 = 0x43,
    KB_VK_F10 = 0x44,
    KB_VK_F11 = 0x57,
    KB_VK_F12 = 0x58,
    
    KB_VK_DELETE = 0x53,
    KB_VK_LSUPER = 0x5B,

    KB_VK_LEFT_ARROW = 0x4B,
    KB_VK_UP_ARROW = 0x48,
    KB_VK_DOWN_ARROW = 0x50,
    KB_VK_RIGHT_ARROW = 0x4D
};
enum KB_MODS {
    KB_MOD_NUM_LOCK = 0b00000100,
    KB_MOD_SCL_LOCK = 0b00000100,
    KB_MOD_CPS_LOCK = 0b10000000,
    KB_MOD_LSHIFT = 0b01000000,
    KB_MOD_RSHIFT = 0b00100000,
    KB_MOD_CTRL = 0b00010000,
    KB_MOD_ALT = 0b00000100,
};


#endif
