
#ifndef PS2KBD_H
#define PS2KBD_H
bool ps2kbd_init(void*);
size_t ps2kbd_read(void* device, void* b, size_t s);
int ps2kbd_write(void*, size_t, uint8_t* buf);
size_t ps2kbd_hook(void*);
void* ps2kbd_scancode_to_keycode();

#endif