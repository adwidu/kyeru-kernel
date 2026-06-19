
extern b_init

section .text

    KERNEL_STACK_SIZE equ 4096                  ; size of stack in bytes

global b_loader

b_loader:
    cli

    mov esp, kernelStack + KERNEL_STACK_SIZE  ; point esp to the start of the
                                                ; stack (end of memory area)

    push eax    ; multiboot info ptr (passed by GRUB)
    push ebx    ; magic number (also passed by GRUB)

    call b_init
    jmp $

    
section .bss
align 16                         ; align at 16 bytes
kernelStack:                   ; label for the kernel stack
    resb KERNEL_STACK_SIZE                  ; reserve stack for the kernel
