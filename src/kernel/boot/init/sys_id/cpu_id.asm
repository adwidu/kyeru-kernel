global get_cpu_info
global testString



get_cpu_info:
    ;; INITIALIZE STACK FRAME


    push ebp
    mov ebp, esp

    mov eax, 0 
    

    push ebx
    push ecx
    push edx

    ;; CHECK IF CPUID INSTRUCTION IS AVAILABLE
    pushfd                               ;Save EFLAGS
    pushfd                               ;Store EFLAGS
    xor dword [esp],0x00200000           ;Invert the ID bit in stored EFLAGS
    popfd                                ;Load stored EFLAGS (with ID bit inverted)
    pushfd                               ;Store EFLAGS again (ID bit may or may not be inverted)
    pop eax                              ;eax = modified EFLAGS (ID bit may or may not be inverted)
    xor eax,[esp]                        ;eax = whichever bits were changed
    popfd                                ;Restore original EFLAGS
    and eax,0x00200000                   ;eax = zero if ID bit can't be changed, else non-zero
    cmp eax, 0
    je cant_use_CPUID_instruction ; jump if CPUID not supported
    
    ;; CPUID SUPPORTED

    ; Get Vendor string
    mov eax, 0          ; set eax = 0 to get vendor string
 
    cpuid               ; call CPUID
    mov [cpu_vendor_string], ebx      ; copy EBX (first part of vendor string)
    mov [cpu_vendor_string + 4], edx  ; copy EDX (second part of vendor string)
    mov [cpu_vendor_string + 8], ecx  ; copy ECX (third part of vendor string)
    mov byte [cpu_vendor_string + 12], 0x00 ; null-terminate the string

    ; Get CPU features
    mov eax,1
    push ecx
    cpuid
    mov [cpu_features], edx
    pop edx
    cmp ecx, edx
    je .skip_ext_features
    mov [cpu_features_ext], ecx
    .skip_ext_features:

        ; Get CPU features
    mov eax,0x80000001
    cpuid
    mov [cpu_ext_signature], eax
    mov [cpu_ext_brand_specific], ebx
    mov [cpu_ext_features], ecx
    mov [cpu_ext_features_ext], edx
    
    ;; RESTORE GENERAL REGISTERS
    pop edx
    pop ecx
    pop ebx

    ;; CLEANUP AND RETURN
    pop ebp
    mov eax, cpuid_data          ; Indicate success
    ret

cant_use_CPUID_instruction:
    ;; CPUID is not supported, return zeros
    mov dword [cpu_vendor_string], "Gene"
    mov dword [cpu_vendor_string + 4], "ricC"
    mov dword [cpu_vendor_string + 8], "PUID"
    mov byte [cpu_vendor_string + 12], 0x00 ; Indicate error (could use a defined constant here)
    
    pop edx
    pop ecx
    pop ebx
    pop eax
    pop edi
    pop ebp
    mov eax, 0          ; Indicate failure
    ret

cpuid_data:
cpu_vendor_string: 
db "GenuineIntel", 0x00
cpu_features:
db 0x00000000
cpu_features_ext:
db 0x00000000
cpu_ext_signature:
db 0x00000000
cpu_ext_brand_specific:
db 0x00000000
cpu_ext_features:
db 0x00000000
cpu_ext_features_ext:
db 0x00000000
