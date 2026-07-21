#ifndef PS2_H
#define PS2_H

bool ps2_init (void* kDevice); 
bool ps2_self_test();
void ps2_cmd_write(uint8_t);
uint8_t ps2_cmd_read();
void ps2_dat_write(uint8_t);
uint8_t ps2_dat_read();
void ps2_wait_read();
void ps2_wait_write();

void ps2_disable_devices();
#endif
