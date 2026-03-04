extern kprintf
extern sc_poll_tty_buf
extern free_page_noset
extern kernel_physical_start
extern kernel_physical_end

section .text
global freeIDPages

freeIDPages:
    push ebp
    mov esp, ebp

    mov eax, kernel_physical_end
    add eax, 0x1000
    and eax, 0xFFFFF000

    mov ebx, kernel_physical_start
    push ebx
    push eax
.for_start: 

    push txt
    call kprintf
    add esp, 4
    call sc_poll_tty_buf

    mov ecx, 0xFFFFF
.delay_start:
    dec ecx
    test ecx,ecx
    jnz .delay_start

    call free_page_noset
    
    invlpg [eax]

    pop eax
    sub eax, 0x1000
    pop ebx

    cmp ebx,eax
    push ebx
    push eax

    jl .for_start
    add esp, 8


    pop ebp
    mov eax, 0
    ret 
section .rodata
txt:
    db "Freeing address: 0x%x, target: 0x%x",0xA, 0