[bits 32]

extern kmalloc
extern kMain

global __enable_paging

section .boot
__enable_paging:
    push ebp 
    mov ebp, esp  ; Setup the stack frame

    mov eax, [ebp + 8]  ; Get the address of the page directory
    mov cr3, eax        ; Load the page directory into CR3
    
    mov eax, cr0 ; Load whatever was in CR0 to EAX
    or eax, 0x80000000 ; Set the paging bit (bit 31)
    mov cr0, eax ; Write the modified value back to CR0


    pop ebp ; Restore the base pointer
    ret

