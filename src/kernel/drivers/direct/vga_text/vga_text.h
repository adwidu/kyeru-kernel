#ifndef VGA_TEXT_H
#define VGA_TEXT_H

void sc_set_cursor_pos(int x, int y);
bool sc_request_show_tty(void* handle);
void sc_poll_tty_buf();
#endif