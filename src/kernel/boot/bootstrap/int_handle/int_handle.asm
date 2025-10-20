extern b_interrupt_handler
extern b_error_handler

%macro b_no_error_code_interrupt_handler 1
global b_interrupt_handler_%1
b_interrupt_handler_%1:
    push dword 0x00000000   ; push 0 as error code
    push dword %1                    ; push the interrupt number
    jmp b_common_interrupt_handler    ; jump to the common handler
%endmacro

b_common_exception_handler:               ; the common parts of the generic interrupt handler
    ; save the registers
    push eax                         ; Save eax (accumulator register)
    push ecx                         ; Save ecx (Counter register)
    push edx                         ; Save edx (Data register)
    push ebx                         ; Save ebx (base register)
    push esp                         ; Save esi (source index register)
    push ebp                         ; Save ebp (base pointer)
    ; call the C function
    call b_error_handler

    ; restore the registers
    pop ebp                         ; Restore ebp (base pointer)
    pop esp                         ; Restore edi (destination index)
    pop ebx                         ; Restore esi (source index)
    pop edx                         ; Restore edx (data register)
    pop ecx                         ; Restore ecx (counter register)
    pop eax                         ; Restore eax (accumulator)

    add esp, 8
    iret

%macro b_error_code_interrupt_handler 1
global b_interrupt_handler_%1
b_interrupt_handler_%1:
    push dword %1                    ; push the interrupt number
    jmp b_common_exception_handler    ; jump to the common handler
%endmacro

b_common_interrupt_handler:               ; the common parts of the generic interrupt handler
    ; save the registers
    sti

    push eax                         ; Save eax (accumulator register)
    push ebx                         ; Save ebx (base register)
    push ecx                         ; Save ecx (counter register)
    push edx                         ; Save edx (data register)
    push esi                         ; Save esi (source index register)
    push edi                         ; Save edi (destination index register)
    push ebp                         ; Save ebp (base pointer)
    ; call the C function
    call b_interrupt_handler

    ; restore the registers
    pop ebp                         ; Restore ebp (base pointer)
    pop edi                         ; Restore edi (destination index)
    pop esi                         ; Restore esi (source index)
    pop edx                         ; Restore edx (data register)
    pop ecx                         ; Restore ecx (counter register)
    pop ebx                         ; Restore ebx (base register)
    pop eax                         ; Restore eax (accumulator)

    add esp, 8

    iret
b_error_code_interrupt_handler 0
b_error_code_interrupt_handler 1
b_error_code_interrupt_handler 2
b_error_code_interrupt_handler 3
b_error_code_interrupt_handler 4
b_error_code_interrupt_handler 5
b_error_code_interrupt_handler 6
b_error_code_interrupt_handler 7
b_error_code_interrupt_handler 8
b_error_code_interrupt_handler 9
b_error_code_interrupt_handler 10
b_error_code_interrupt_handler 11
b_error_code_interrupt_handler 12
b_error_code_interrupt_handler 13
b_error_code_interrupt_handler 14
b_error_code_interrupt_handler 15
b_error_code_interrupt_handler 16
b_error_code_interrupt_handler 17
b_error_code_interrupt_handler 18
b_error_code_interrupt_handler 19
b_error_code_interrupt_handler 20
b_error_code_interrupt_handler 21
b_error_code_interrupt_handler 22
b_error_code_interrupt_handler 23
b_error_code_interrupt_handler 24
b_error_code_interrupt_handler 25
b_error_code_interrupt_handler 26
b_error_code_interrupt_handler 27
b_error_code_interrupt_handler 28
b_error_code_interrupt_handler 29
b_error_code_interrupt_handler 30
b_error_code_interrupt_handler 31
b_no_error_code_interrupt_handler 32
b_no_error_code_interrupt_handler 33
b_no_error_code_interrupt_handler 34
b_no_error_code_interrupt_handler 35
b_no_error_code_interrupt_handler 36
b_no_error_code_interrupt_handler 37
b_no_error_code_interrupt_handler 38
b_no_error_code_interrupt_handler 39
b_no_error_code_interrupt_handler 40
b_no_error_code_interrupt_handler 41
b_no_error_code_interrupt_handler 42
b_no_error_code_interrupt_handler 43
b_no_error_code_interrupt_handler 44
b_no_error_code_interrupt_handler 45
b_no_error_code_interrupt_handler 46
b_no_error_code_interrupt_handler 47
b_no_error_code_interrupt_handler 48
b_no_error_code_interrupt_handler 49
b_no_error_code_interrupt_handler 50
b_no_error_code_interrupt_handler 51
b_no_error_code_interrupt_handler 52
b_no_error_code_interrupt_handler 53
b_error_code_interrupt_handler 54
b_error_code_interrupt_handler 55
b_error_code_interrupt_handler 56
b_error_code_interrupt_handler 57
b_error_code_interrupt_handler 58
b_error_code_interrupt_handler 59
b_error_code_interrupt_handler 60
b_error_code_interrupt_handler 61
b_error_code_interrupt_handler 62
b_error_code_interrupt_handler 63
b_no_error_code_interrupt_handler 64
b_error_code_interrupt_handler 65
b_error_code_interrupt_handler 66
b_error_code_interrupt_handler 67
b_error_code_interrupt_handler 68
b_error_code_interrupt_handler 69
b_error_code_interrupt_handler 70
b_error_code_interrupt_handler 71
b_error_code_interrupt_handler 72
b_error_code_interrupt_handler 73
b_error_code_interrupt_handler 74
b_error_code_interrupt_handler 75
b_error_code_interrupt_handler 76
b_error_code_interrupt_handler 77
b_error_code_interrupt_handler 78
b_error_code_interrupt_handler 79
b_error_code_interrupt_handler 80
b_error_code_interrupt_handler 81
b_error_code_interrupt_handler 82
b_error_code_interrupt_handler 83
b_error_code_interrupt_handler 84
b_error_code_interrupt_handler 85
b_error_code_interrupt_handler 86
b_error_code_interrupt_handler 87
b_error_code_interrupt_handler 88
b_error_code_interrupt_handler 89
b_error_code_interrupt_handler 90
b_error_code_interrupt_handler 91
b_error_code_interrupt_handler 92
b_error_code_interrupt_handler 93
b_error_code_interrupt_handler 94
b_error_code_interrupt_handler 95
b_error_code_interrupt_handler 96
b_error_code_interrupt_handler 97
b_error_code_interrupt_handler 98
b_error_code_interrupt_handler 99
b_error_code_interrupt_handler 100
b_error_code_interrupt_handler 101
b_error_code_interrupt_handler 102
b_error_code_interrupt_handler 103
b_error_code_interrupt_handler 104
b_error_code_interrupt_handler 105
b_error_code_interrupt_handler 106
b_error_code_interrupt_handler 107
b_error_code_interrupt_handler 108
b_error_code_interrupt_handler 109
b_error_code_interrupt_handler 110
b_error_code_interrupt_handler 111
b_error_code_interrupt_handler 112
b_error_code_interrupt_handler 113
b_error_code_interrupt_handler 114
b_error_code_interrupt_handler 115
b_error_code_interrupt_handler 116
b_error_code_interrupt_handler 117
b_error_code_interrupt_handler 118
b_error_code_interrupt_handler 119
b_error_code_interrupt_handler 120
b_error_code_interrupt_handler 121
b_error_code_interrupt_handler 122
b_error_code_interrupt_handler 123
b_error_code_interrupt_handler 124
b_error_code_interrupt_handler 125
b_error_code_interrupt_handler 126
b_error_code_interrupt_handler 127
b_error_code_interrupt_handler 128
b_error_code_interrupt_handler 129
b_error_code_interrupt_handler 130
b_error_code_interrupt_handler 131
b_error_code_interrupt_handler 132
b_error_code_interrupt_handler 133
b_error_code_interrupt_handler 134
b_error_code_interrupt_handler 135
b_error_code_interrupt_handler 136
b_error_code_interrupt_handler 137
b_error_code_interrupt_handler 138
b_error_code_interrupt_handler 139
b_error_code_interrupt_handler 140
b_error_code_interrupt_handler 141
b_error_code_interrupt_handler 142
b_error_code_interrupt_handler 143
b_error_code_interrupt_handler 144
b_error_code_interrupt_handler 145
b_error_code_interrupt_handler 146
b_error_code_interrupt_handler 147
b_error_code_interrupt_handler 148
b_error_code_interrupt_handler 149
b_error_code_interrupt_handler 150
b_error_code_interrupt_handler 151
b_error_code_interrupt_handler 152
b_error_code_interrupt_handler 153
b_error_code_interrupt_handler 154
b_error_code_interrupt_handler 155
b_error_code_interrupt_handler 156
b_error_code_interrupt_handler 157
b_error_code_interrupt_handler 158
b_error_code_interrupt_handler 159
b_error_code_interrupt_handler 160
b_error_code_interrupt_handler 161
b_error_code_interrupt_handler 162
b_error_code_interrupt_handler 163
b_error_code_interrupt_handler 164
b_error_code_interrupt_handler 165
b_error_code_interrupt_handler 166
b_error_code_interrupt_handler 167
b_error_code_interrupt_handler 168
b_error_code_interrupt_handler 169
b_error_code_interrupt_handler 170
b_error_code_interrupt_handler 171
b_error_code_interrupt_handler 172
b_error_code_interrupt_handler 173
b_error_code_interrupt_handler 174
b_error_code_interrupt_handler 175
b_error_code_interrupt_handler 176
b_error_code_interrupt_handler 177
b_error_code_interrupt_handler 178
b_error_code_interrupt_handler 179
b_error_code_interrupt_handler 180
b_error_code_interrupt_handler 181
b_error_code_interrupt_handler 182
b_error_code_interrupt_handler 183
b_error_code_interrupt_handler 184
b_error_code_interrupt_handler 185
b_error_code_interrupt_handler 186
b_error_code_interrupt_handler 187
b_error_code_interrupt_handler 188
b_error_code_interrupt_handler 189
b_error_code_interrupt_handler 190
b_error_code_interrupt_handler 191
b_error_code_interrupt_handler 192
b_error_code_interrupt_handler 193
b_error_code_interrupt_handler 194
b_error_code_interrupt_handler 195
b_error_code_interrupt_handler 196
b_error_code_interrupt_handler 197
b_error_code_interrupt_handler 198
b_error_code_interrupt_handler 199
b_error_code_interrupt_handler 200
b_error_code_interrupt_handler 201
b_error_code_interrupt_handler 202
b_error_code_interrupt_handler 203
b_error_code_interrupt_handler 204
b_no_error_code_interrupt_handler 205
b_error_code_interrupt_handler 206
b_error_code_interrupt_handler 207
b_error_code_interrupt_handler 208
b_error_code_interrupt_handler 209
b_error_code_interrupt_handler 210
b_error_code_interrupt_handler 211
b_error_code_interrupt_handler 212
b_error_code_interrupt_handler 213
b_error_code_interrupt_handler 214
b_error_code_interrupt_handler 215
b_error_code_interrupt_handler 216
b_error_code_interrupt_handler 217
b_error_code_interrupt_handler 218
b_error_code_interrupt_handler 219
b_error_code_interrupt_handler 220
b_error_code_interrupt_handler 221
b_error_code_interrupt_handler 222
b_error_code_interrupt_handler 223
b_error_code_interrupt_handler 224
b_error_code_interrupt_handler 225
b_error_code_interrupt_handler 226
b_error_code_interrupt_handler 227
b_error_code_interrupt_handler 228
b_error_code_interrupt_handler 229
b_error_code_interrupt_handler 230
b_error_code_interrupt_handler 231
b_error_code_interrupt_handler 232
b_error_code_interrupt_handler 233
b_error_code_interrupt_handler 234
b_error_code_interrupt_handler 235
b_error_code_interrupt_handler 236
b_error_code_interrupt_handler 237
b_error_code_interrupt_handler 238
b_error_code_interrupt_handler 239
b_error_code_interrupt_handler 240
b_error_code_interrupt_handler 241
b_error_code_interrupt_handler 242
b_error_code_interrupt_handler 243
b_error_code_interrupt_handler 244
b_error_code_interrupt_handler 245
b_error_code_interrupt_handler 246
b_error_code_interrupt_handler 247
b_error_code_interrupt_handler 248
b_error_code_interrupt_handler 249
b_error_code_interrupt_handler 250
b_error_code_interrupt_handler 251
b_error_code_interrupt_handler 252
b_error_code_interrupt_handler 253
b_error_code_interrupt_handler 254
b_error_code_interrupt_handler 255


