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
    push eax
    push ebx
.for_start: 


    call free_page_noset
    
    invlpg [ebx]

    pop ebx
    add ebx, 0x1000
    pop eax

    cmp ebx,eax
    push eax
    push ebx

    jle .for_start
    add esp, 8


    pop ebp
    mov eax, 0
    ret 