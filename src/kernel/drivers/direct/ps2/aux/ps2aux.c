#include <kernel/drivers/direct/ps2/aux/ps2aux.h>
#include <kernel/drivers/abstract/kDevice/kDevice.h>
bool ps2aux_init(void*) {return 0;}
size_t ps2aux_read(void*, void* buf) {return 0x00;}
size_t ps2aux_write(void*, const void* buf) {return 0x00;}