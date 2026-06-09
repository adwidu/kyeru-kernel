// Multiboot header
#include <kernel/boot/grub/multiboot.h>

// Binary flags and common defines
#include <kernel/common/flags.h>
#include <kernel/common/defines.h>

// Asm wrappers
#include <kernel/common/asm_wrap/asm_hlt.h>
#include <kernel/common/asm_wrap/asm_int.h>
#include <kernel/common/asm_wrap/asm_interrupts.h>
#include <kernel/common/asm_wrap/asm_invlpg.h>
