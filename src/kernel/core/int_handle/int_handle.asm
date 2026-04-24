extern int_hnd
extern except_hnd
extern kprintf

%macro err_hnd 1
global int_hnd_%1
int_hnd_%1:
    push dword %1                    ; push the interrupt number
    jmp except_hnd_internal    ; jump to the common handler
%endmacro


%macro int_hnd 1
global int_hnd_%1
int_hnd_%1:
    push dword 0x00000000   ; push 0 as error code
    push dword %1                    ; push the interrupt number
    jmp int_hnd_internal    ; jump to the common handler
%endmacro

except_hnd_internal:               ; the common parts of the generic interrupt handler
    ; save the registers
    pushad 
    push esp
    call except_hnd
    add esp, 4

    jmp gen_int_hnd_end


int_hnd_internal:               ; the common parts of the generic interrupt handler
    ; save the registers
    pushad 
    push esp
    call int_hnd
    add esp, 4

    test eax, eax ; DO WE CHANGE ESP? 
    jz gen_int_hnd_end

    mov esp, eax ; Change esp

    
gen_int_hnd_end:
    popad
    add esp, 8
    iretd

err_hnd 0
err_hnd 1
err_hnd 2
err_hnd 3
err_hnd 4
err_hnd 5
err_hnd 6
err_hnd 7
err_hnd 8
err_hnd 9
err_hnd 10
err_hnd 11
err_hnd 12
err_hnd 13
err_hnd 14
err_hnd 15
err_hnd 16
err_hnd 17
err_hnd 18
err_hnd 19
err_hnd 20
err_hnd 21
err_hnd 22
err_hnd 23
err_hnd 24
err_hnd 25
err_hnd 26
err_hnd 27
err_hnd 28
err_hnd 29
err_hnd 30
err_hnd 31
int_hnd 32
int_hnd 33
int_hnd 34
int_hnd 35
int_hnd 36
int_hnd 37
int_hnd 38
int_hnd 39
int_hnd 40
int_hnd 41
int_hnd 42
int_hnd 43
int_hnd 44
int_hnd 45
int_hnd 46
int_hnd 47
int_hnd 48
int_hnd 49
int_hnd 50
int_hnd 51
int_hnd 52
int_hnd 53
err_hnd 54
err_hnd 55
err_hnd 56
err_hnd 57
err_hnd 58
err_hnd 59
err_hnd 60
err_hnd 61
err_hnd 62
err_hnd 63
int_hnd 64
err_hnd 65
err_hnd 66
err_hnd 67
err_hnd 68
err_hnd 69
err_hnd 70
err_hnd 71
err_hnd 72
err_hnd 73
err_hnd 74
err_hnd 75
err_hnd 76
err_hnd 77
err_hnd 78
err_hnd 79
err_hnd 80
err_hnd 81
err_hnd 82
err_hnd 83
err_hnd 84
err_hnd 85
err_hnd 86
err_hnd 87
err_hnd 88
err_hnd 89
err_hnd 90
err_hnd 91
err_hnd 92
err_hnd 93
err_hnd 94
err_hnd 95
err_hnd 96
err_hnd 97
err_hnd 98
err_hnd 99
err_hnd 100
err_hnd 101
err_hnd 102
err_hnd 103
err_hnd 104
err_hnd 105
err_hnd 106
err_hnd 107
err_hnd 108
err_hnd 109
err_hnd 110
err_hnd 111
err_hnd 112
err_hnd 113
err_hnd 114
err_hnd 115
err_hnd 116
err_hnd 117
err_hnd 118
err_hnd 119
err_hnd 120
err_hnd 121
err_hnd 122
err_hnd 123
err_hnd 124
err_hnd 125
err_hnd 126
err_hnd 127
err_hnd 128
err_hnd 129
err_hnd 130
err_hnd 131
err_hnd 132
err_hnd 133
err_hnd 134
err_hnd 135
err_hnd 136
err_hnd 137
err_hnd 138
err_hnd 139
err_hnd 140
err_hnd 141
err_hnd 142
err_hnd 143
err_hnd 144
err_hnd 145
err_hnd 146
err_hnd 147
err_hnd 148
err_hnd 149
err_hnd 150
err_hnd 151
err_hnd 152
err_hnd 153
err_hnd 154
err_hnd 155
err_hnd 156
err_hnd 157
err_hnd 158
err_hnd 159
err_hnd 160
err_hnd 161
err_hnd 162
err_hnd 163
err_hnd 164
err_hnd 165
err_hnd 166
err_hnd 167
err_hnd 168
err_hnd 169
err_hnd 170
err_hnd 171
err_hnd 172
err_hnd 173
err_hnd 174
err_hnd 175
err_hnd 176
err_hnd 177
err_hnd 178
err_hnd 179
err_hnd 180
err_hnd 181
err_hnd 182
err_hnd 183
err_hnd 184
err_hnd 185
err_hnd 186
err_hnd 187
err_hnd 188
err_hnd 189
err_hnd 190
err_hnd 191
err_hnd 192
err_hnd 193
err_hnd 194
err_hnd 195
err_hnd 196
err_hnd 197
err_hnd 198
err_hnd 199
err_hnd 200
err_hnd 201
err_hnd 202
err_hnd 203
err_hnd 204
int_hnd 205
err_hnd 206
err_hnd 207
err_hnd 208
err_hnd 209
err_hnd 210
err_hnd 211
err_hnd 212
err_hnd 213
err_hnd 214
err_hnd 215
err_hnd 216
err_hnd 217
err_hnd 218
err_hnd 219
err_hnd 220
err_hnd 221
err_hnd 222
err_hnd 223
err_hnd 224
err_hnd 225
err_hnd 226
err_hnd 227
err_hnd 228
err_hnd 229
err_hnd 230
err_hnd 231
err_hnd 232
err_hnd 233
err_hnd 234
err_hnd 235
err_hnd 236
err_hnd 237
err_hnd 238
err_hnd 239
err_hnd 240
err_hnd 241
err_hnd 242
err_hnd 243
err_hnd 244
err_hnd 245
err_hnd 246
err_hnd 247
err_hnd 248
err_hnd 249
err_hnd 250
err_hnd 251
err_hnd 252
err_hnd 253
err_hnd 254
err_hnd 255