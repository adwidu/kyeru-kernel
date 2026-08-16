
#ifndef PS2KBD_H
#define PS2KBD_H
bool ps2kbd_init(void*);
size_t ps2kbd_read(void*, void* buf, size_t);
size_t ps2kbd_write(void*, const void* buf, size_t);
size_t ps2kbd_hook(void*);

#endif