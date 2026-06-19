[bits 32]

section .text
global idt_load

idt_load: 
    mov eax, [esp+4]    ; load the address of the IDT into register eax
    lidt [eax]             ; load the IDT
    ret                     ; return to the calling function