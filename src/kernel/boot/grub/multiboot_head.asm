; This part is required by multiboot compliant bootloaders
; Do not touch

MAGIC_NUMBER equ 0x1BADB002
ALIGN_MODULES   equ 0x00000001      ; tell GRUB to align modules
CHECKSUM        equ -(MAGIC_NUMBER + ALIGN_MODULES)

section .multiboot

align 4                         ; the code must be 4 byte aligned
dd MAGIC_NUMBER             ; write the magic number to the machine code,
dd ALIGN_MODULES                    ; the flags,
dd CHECKSUM                 ; and the checksum

