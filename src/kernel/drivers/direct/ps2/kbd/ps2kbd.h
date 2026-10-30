
#ifndef PS2KBD_H
#define PS2KBD_H
bool ps2kbd_init(void*);
int ps2kbd_read(void*, size_t, uint8_t* buf);
int ps2kbd_write(void*, size_t, uint8_t* buf);
size_t ps2kbd_hook(void*);

#endif