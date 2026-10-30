global exit, yield, read, write

exit: 
    ; Mark process as terminated

    mov eax, [esp+4]
    mov ebx, eax
    mov eax, 4
    int 0x80

yield:
    ; Yield
    mov eax, 6
    int 0x80
    
    ret


read:
    push ebp
    mov ebp, esp

    mov eax, 1
    mov ebx, [esp+8]
    mov ecx, [esp+12]
    mov edx, [esp+16]
    int 0x80

    pop ebp
    ret




write:
    push ebp
    mov ebp, esp

    mov eax, 0
    mov ebx, [esp+8]
    mov ecx, [esp+12]
    mov edx, [esp+16]
    int 0x80

    pop ebp
    ret