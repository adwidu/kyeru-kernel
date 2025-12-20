extern int_handle_internal
extern int_err_handle_internal

%macro no_error_code_interrupt_handler 1
global interrupt_handler_%1
interrupt_handler_%1:
    push dword 0x00000000   ; push 0 as error code
    push dword %1                    ; push the interrupt number
    jmp common_int_handle_internal    ; jump to the common handler
%endmacro

common_exception_handler:               ; the common parts of the generic interrupt handler
    ; save the registers
    push eax                         ; Save eax (accumulator register)
    push ecx                         ; Save ecx (Counter register)
    push edx                         ; Save edx (Data register)
    push ebx                         ; Save ebx (base register)
    push esp                         ; Save esi (source index register)
    push ebp                         ; Save ebp (base pointer)
    push [esp-4]

    ; call the C function
    call int_err_handle_internal

    ; restore the registers
    add esp, 4                         ; Restore eip
    pop ebp                         ; Restore ebp (base pointer)
    pop esp                         ; Restore edi (destination index)
    pop ebx                         ; Restore esi (source index)
    pop edx                         ; Restore edx (data register)
    pop ecx                         ; Restore ecx (counter register)
    pop eax                         ; Restore eax (accumulator)

    add esp, 8
    iret

%macro error_code_interrupt_handler 1
global interrupt_handler_%1
interrupt_handler_%1:
    push dword %1                    ; push the interrupt number
    jmp common_exception_handler    ; jump to the common handler
%endmacro

common_int_handle_internal:               ; the common parts of the generic interrupt handler
    ; save the registers
    sti
    
    push eax                         ; Save eax (accumulator register)
    push ebx                         ; Save ebx (base register)
    push ecx                         ; Save ecx (counter register)
    push edx                         ; Save edx (data register)
    push esi                         ; Save esi (source index register)
    push edi                         ; Save edi (destination index register)
    push ebp                         ; Save ebp (base pointer)
    push [esp+36]           ; Save eip
    
    
    ; call the C function
    call int_handle_internal


    ; restore the registers
    pop eax
    mov [esp+36], eax                  ; Restore eip

    pop ebp                         ; Restore ebp (base pointer)
    pop edi                         ; Restore edi (destination index)
    pop esi                         ; Restore esi (source index)
    pop edx                         ; Restore edx (data register)
    pop ecx                         ; Restore ecx (counter register)
    pop ebx                         ; Restore ebx (base register)
    pop eax                         ; Restore eax (accumulator)

    add esp, 8
    
    iret
error_code_interrupt_handler 0
error_code_interrupt_handler 1
error_code_interrupt_handler 2
error_code_interrupt_handler 3
error_code_interrupt_handler 4
error_code_interrupt_handler 5
error_code_interrupt_handler 6
error_code_interrupt_handler 7
error_code_interrupt_handler 8
error_code_interrupt_handler 9
error_code_interrupt_handler 10
error_code_interrupt_handler 11
error_code_interrupt_handler 12
error_code_interrupt_handler 13
error_code_interrupt_handler 14
error_code_interrupt_handler 15
error_code_interrupt_handler 16
error_code_interrupt_handler 17
error_code_interrupt_handler 18
error_code_interrupt_handler 19
error_code_interrupt_handler 20
error_code_interrupt_handler 21
error_code_interrupt_handler 22
error_code_interrupt_handler 23
error_code_interrupt_handler 24
error_code_interrupt_handler 25
error_code_interrupt_handler 26
error_code_interrupt_handler 27
error_code_interrupt_handler 28
error_code_interrupt_handler 29
error_code_interrupt_handler 30
error_code_interrupt_handler 31
no_error_code_interrupt_handler 32
no_error_code_interrupt_handler 33
no_error_code_interrupt_handler 34
no_error_code_interrupt_handler 35
no_error_code_interrupt_handler 36
no_error_code_interrupt_handler 37
no_error_code_interrupt_handler 38
no_error_code_interrupt_handler 39
no_error_code_interrupt_handler 40
no_error_code_interrupt_handler 41
no_error_code_interrupt_handler 42
no_error_code_interrupt_handler 43
no_error_code_interrupt_handler 44
no_error_code_interrupt_handler 45
no_error_code_interrupt_handler 46
no_error_code_interrupt_handler 47
no_error_code_interrupt_handler 48
no_error_code_interrupt_handler 49
no_error_code_interrupt_handler 50
no_error_code_interrupt_handler 51
no_error_code_interrupt_handler 52
no_error_code_interrupt_handler 53
error_code_interrupt_handler 54
error_code_interrupt_handler 55
error_code_interrupt_handler 56
error_code_interrupt_handler 57
error_code_interrupt_handler 58
error_code_interrupt_handler 59
error_code_interrupt_handler 60
error_code_interrupt_handler 61
error_code_interrupt_handler 62
error_code_interrupt_handler 63
no_error_code_interrupt_handler 64
error_code_interrupt_handler 65
error_code_interrupt_handler 66
error_code_interrupt_handler 67
error_code_interrupt_handler 68
error_code_interrupt_handler 69
error_code_interrupt_handler 70
error_code_interrupt_handler 71
error_code_interrupt_handler 72
error_code_interrupt_handler 73
error_code_interrupt_handler 74
error_code_interrupt_handler 75
error_code_interrupt_handler 76
error_code_interrupt_handler 77
error_code_interrupt_handler 78
error_code_interrupt_handler 79
error_code_interrupt_handler 80
error_code_interrupt_handler 81
error_code_interrupt_handler 82
error_code_interrupt_handler 83
error_code_interrupt_handler 84
error_code_interrupt_handler 85
error_code_interrupt_handler 86
error_code_interrupt_handler 87
error_code_interrupt_handler 88
error_code_interrupt_handler 89
error_code_interrupt_handler 90
error_code_interrupt_handler 91
error_code_interrupt_handler 92
error_code_interrupt_handler 93
error_code_interrupt_handler 94
error_code_interrupt_handler 95
error_code_interrupt_handler 96
error_code_interrupt_handler 97
error_code_interrupt_handler 98
error_code_interrupt_handler 99
error_code_interrupt_handler 100
error_code_interrupt_handler 101
error_code_interrupt_handler 102
error_code_interrupt_handler 103
error_code_interrupt_handler 104
error_code_interrupt_handler 105
error_code_interrupt_handler 106
error_code_interrupt_handler 107
error_code_interrupt_handler 108
error_code_interrupt_handler 109
error_code_interrupt_handler 110
error_code_interrupt_handler 111
error_code_interrupt_handler 112
error_code_interrupt_handler 113
error_code_interrupt_handler 114
error_code_interrupt_handler 115
error_code_interrupt_handler 116
error_code_interrupt_handler 117
error_code_interrupt_handler 118
error_code_interrupt_handler 119
error_code_interrupt_handler 120
error_code_interrupt_handler 121
error_code_interrupt_handler 122
error_code_interrupt_handler 123
error_code_interrupt_handler 124
error_code_interrupt_handler 125
error_code_interrupt_handler 126
error_code_interrupt_handler 127
error_code_interrupt_handler 128
error_code_interrupt_handler 129
error_code_interrupt_handler 130
error_code_interrupt_handler 131
error_code_interrupt_handler 132
error_code_interrupt_handler 133
error_code_interrupt_handler 134
error_code_interrupt_handler 135
error_code_interrupt_handler 136
error_code_interrupt_handler 137
error_code_interrupt_handler 138
error_code_interrupt_handler 139
error_code_interrupt_handler 140
error_code_interrupt_handler 141
error_code_interrupt_handler 142
error_code_interrupt_handler 143
error_code_interrupt_handler 144
error_code_interrupt_handler 145
error_code_interrupt_handler 146
error_code_interrupt_handler 147
error_code_interrupt_handler 148
error_code_interrupt_handler 149
error_code_interrupt_handler 150
error_code_interrupt_handler 151
error_code_interrupt_handler 152
error_code_interrupt_handler 153
error_code_interrupt_handler 154
error_code_interrupt_handler 155
error_code_interrupt_handler 156
error_code_interrupt_handler 157
error_code_interrupt_handler 158
error_code_interrupt_handler 159
error_code_interrupt_handler 160
error_code_interrupt_handler 161
error_code_interrupt_handler 162
error_code_interrupt_handler 163
error_code_interrupt_handler 164
error_code_interrupt_handler 165
error_code_interrupt_handler 166
error_code_interrupt_handler 167
error_code_interrupt_handler 168
error_code_interrupt_handler 169
error_code_interrupt_handler 170
error_code_interrupt_handler 171
error_code_interrupt_handler 172
error_code_interrupt_handler 173
error_code_interrupt_handler 174
error_code_interrupt_handler 175
error_code_interrupt_handler 176
error_code_interrupt_handler 177
error_code_interrupt_handler 178
error_code_interrupt_handler 179
error_code_interrupt_handler 180
error_code_interrupt_handler 181
error_code_interrupt_handler 182
error_code_interrupt_handler 183
error_code_interrupt_handler 184
error_code_interrupt_handler 185
error_code_interrupt_handler 186
error_code_interrupt_handler 187
error_code_interrupt_handler 188
error_code_interrupt_handler 189
error_code_interrupt_handler 190
error_code_interrupt_handler 191
error_code_interrupt_handler 192
error_code_interrupt_handler 193
error_code_interrupt_handler 194
error_code_interrupt_handler 195
error_code_interrupt_handler 196
error_code_interrupt_handler 197
error_code_interrupt_handler 198
error_code_interrupt_handler 199
error_code_interrupt_handler 200
error_code_interrupt_handler 201
error_code_interrupt_handler 202
error_code_interrupt_handler 203
error_code_interrupt_handler 204
no_error_code_interrupt_handler 205
error_code_interrupt_handler 206
error_code_interrupt_handler 207
error_code_interrupt_handler 208
error_code_interrupt_handler 209
error_code_interrupt_handler 210
error_code_interrupt_handler 211
error_code_interrupt_handler 212
error_code_interrupt_handler 213
error_code_interrupt_handler 214
error_code_interrupt_handler 215
error_code_interrupt_handler 216
error_code_interrupt_handler 217
error_code_interrupt_handler 218
error_code_interrupt_handler 219
error_code_interrupt_handler 220
error_code_interrupt_handler 221
error_code_interrupt_handler 222
error_code_interrupt_handler 223
error_code_interrupt_handler 224
error_code_interrupt_handler 225
error_code_interrupt_handler 226
error_code_interrupt_handler 227
error_code_interrupt_handler 228
error_code_interrupt_handler 229
error_code_interrupt_handler 230
error_code_interrupt_handler 231
error_code_interrupt_handler 232
error_code_interrupt_handler 233
error_code_interrupt_handler 234
error_code_interrupt_handler 235
error_code_interrupt_handler 236
error_code_interrupt_handler 237
error_code_interrupt_handler 238
error_code_interrupt_handler 239
error_code_interrupt_handler 240
error_code_interrupt_handler 241
error_code_interrupt_handler 242
error_code_interrupt_handler 243
error_code_interrupt_handler 244
error_code_interrupt_handler 245
error_code_interrupt_handler 246
error_code_interrupt_handler 247
error_code_interrupt_handler 248
error_code_interrupt_handler 249
error_code_interrupt_handler 250
error_code_interrupt_handler 251
error_code_interrupt_handler 252
error_code_interrupt_handler 253
error_code_interrupt_handler 254
error_code_interrupt_handler 255


