[bits 32]
section .text
global gdt_load
gdt_load:
    push ebp
    mov ebp, esp

    mov eax, [ebp + 8]  ; GDTR descriptor pointer

    lgdt [eax]

    mov esp, ebp
    pop ebp
    ret