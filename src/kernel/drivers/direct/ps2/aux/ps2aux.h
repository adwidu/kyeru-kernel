
#ifndef PS2AUX_H
#define PS2AUX_H

bool ps2aux_init(void*);
size_t ps2aux_read(void*, void* buf,size_t);
size_t ps2aux_write(void*, const void* buf,size_t);
#endif