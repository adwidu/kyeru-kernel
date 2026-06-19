#ifndef BOOT_INIT_H
#define BOOT_INIT_H

#include <kernel/boot/grub/multiboot.h>


void b_init(multiboot_info_t* _mbd, uint32_t _magic);

#endif // BOOT_INIT_H
