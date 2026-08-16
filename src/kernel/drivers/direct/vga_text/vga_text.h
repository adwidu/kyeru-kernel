#ifndef VGA_TEXT_H
#define VGA_TEXT_H

bool vga_init(void*);
size_t vga_read(void*, void*, size_t);
size_t vga_write(void*, const void*, size_t);
size_t vga_control(void*, size_t, void*);
void vga_set_cursor(void*, size_t x, size_t y);
void vga_sync_terminal(void*,void*);

#endif