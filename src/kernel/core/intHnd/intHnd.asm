; SPDX-FileCopyrightText: 2026 Adwidu
; SPDX-License-Identifier: GPL-2.0-only
;
; This program is free software: you can redistribute it and/or modify
; it under the terms of the GNU General Public License as published by
; the Free Software Foundation, version 2 of the License.
;
; This program is distributed in the hope that it will be useful,
; but WITHOUT ANY WARRANTY; without even the implied warranty of
; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
; GNU General Public License for more details.
;
; You should have received a copy of the GNU General Public License
; along with this program. If not, see <https://www.gnu.org/licenses/>.

extern isr_hnd
extern isr_except_hnd
global except

except:
    push ebp
    mov ebp, esp

    pushfd                      ; EFLAGS
    push cs                     ; CS
    push dword .resume          ; EIP: where iretd will return to
    push dword [ebp+8]          ; "error code" (first argument)
    push dword 0x100            ; vector number
    jmp except_hnd_internal

.resume:                        ; iretd lands here, esp -> saved ebp
    pop ebp
    ret

%macro _err_hnd 1
global int_hnd_%1
int_hnd_%1:
    push dword %1                    ; push the interrupt number
    jmp except_hnd_internal    ; jump to the common handler
%endmacro


%macro _int_hnd 1
global int_hnd_%1
int_hnd_%1:
    push dword 0x00000000   ; push 0 as error code
    push dword %1                    ; push the interrupt number
    jmp int_hnd_internal    ; jump to the common handler
%endmacro


section .text

except_hnd_internal:               ; the common parts of the generic interrupt handler
    ; save the registers
    pushad 
    push esp
    call isr_except_hnd
    add esp, 4

    jmp gen_int_hnd_end


int_hnd_internal:               ; the common parts of the generic interrupt handler
    ; save the registers
    pushad 
    push esp
    call isr_hnd
    add esp, 4

    test eax, eax ; DO WE CHANGE ESP? 
    jz gen_int_hnd_end

    mov esp, eax ; Change esp

    
gen_int_hnd_end:
    popad
    add esp, 8
    iretd

_err_hnd 0
_err_hnd 1
_err_hnd 2
_err_hnd 3
_err_hnd 4
_err_hnd 5
_err_hnd 6
_err_hnd 7
_err_hnd 8
_err_hnd 9
_err_hnd 10
_err_hnd 11
_err_hnd 12
_err_hnd 13
_err_hnd 14
_err_hnd 15
_err_hnd 16
_err_hnd 17
_err_hnd 18
_err_hnd 19
_err_hnd 20
_err_hnd 21
_err_hnd 22
_err_hnd 23
_err_hnd 24
_err_hnd 25
_err_hnd 26
_err_hnd 27
_err_hnd 28
_err_hnd 29
_err_hnd 30
_err_hnd 31
_int_hnd 32
_int_hnd 33
_int_hnd 34
_int_hnd 35
_int_hnd 36
_int_hnd 37
_int_hnd 38
_int_hnd 39
_int_hnd 40
_int_hnd 41
_int_hnd 42
_int_hnd 43
_int_hnd 44
_int_hnd 45
_int_hnd 46
_int_hnd 47
_int_hnd 48
_int_hnd 49
_int_hnd 50
_int_hnd 51
_int_hnd 52
_int_hnd 53
_err_hnd 54
_err_hnd 55
_err_hnd 56
_err_hnd 57
_err_hnd 58
_err_hnd 59
_err_hnd 60
_err_hnd 61
_err_hnd 62
_err_hnd 63
_int_hnd 64
_err_hnd 65
_err_hnd 66
_err_hnd 67
_err_hnd 68
_err_hnd 69
_err_hnd 70
_err_hnd 71
_err_hnd 72
_err_hnd 73
_err_hnd 74
_err_hnd 75
_err_hnd 76
_err_hnd 77
_err_hnd 78
_err_hnd 79
_err_hnd 80
_err_hnd 81
_err_hnd 82
_err_hnd 83
_err_hnd 84
_err_hnd 85
_err_hnd 86
_err_hnd 87
_err_hnd 88
_err_hnd 89
_err_hnd 90
_err_hnd 91
_err_hnd 92
_err_hnd 93
_err_hnd 94
_err_hnd 95
_err_hnd 96
_err_hnd 97
_err_hnd 98
_err_hnd 99
_err_hnd 100
_err_hnd 101
_err_hnd 102
_err_hnd 103
_err_hnd 104
_err_hnd 105
_err_hnd 106
_err_hnd 107
_err_hnd 108
_err_hnd 109
_err_hnd 110
_err_hnd 111
_err_hnd 112
_err_hnd 113
_err_hnd 114
_err_hnd 115
_err_hnd 116
_err_hnd 117
_err_hnd 118
_err_hnd 119
_err_hnd 120
_err_hnd 121
_err_hnd 122
_err_hnd 123
_err_hnd 124
_err_hnd 125
_err_hnd 126
_err_hnd 127
_int_hnd 128
_err_hnd 129
_err_hnd 130
_err_hnd 131
_err_hnd 132
_err_hnd 133
_err_hnd 134
_err_hnd 135
_err_hnd 136
_err_hnd 137
_err_hnd 138
_err_hnd 139
_err_hnd 140
_err_hnd 141
_err_hnd 142
_err_hnd 143
_err_hnd 144
_err_hnd 145
_err_hnd 146
_err_hnd 147
_err_hnd 148
_err_hnd 149
_err_hnd 150
_err_hnd 151
_err_hnd 152
_err_hnd 153
_err_hnd 154
_err_hnd 155
_err_hnd 156
_err_hnd 157
_err_hnd 158
_err_hnd 159
_err_hnd 160
_err_hnd 161
_err_hnd 162
_err_hnd 163
_err_hnd 164
_err_hnd 165
_err_hnd 166
_err_hnd 167
_err_hnd 168
_err_hnd 169
_err_hnd 170
_err_hnd 171
_err_hnd 172
_err_hnd 173
_err_hnd 174
_err_hnd 175
_err_hnd 176
_err_hnd 177
_err_hnd 178
_err_hnd 179
_err_hnd 180
_err_hnd 181
_err_hnd 182
_err_hnd 183
_err_hnd 184
_err_hnd 185
_err_hnd 186
_err_hnd 187
_err_hnd 188
_err_hnd 189
_err_hnd 190
_err_hnd 191
_err_hnd 192
_err_hnd 193
_err_hnd 194
_err_hnd 195
_err_hnd 196
_err_hnd 197
_err_hnd 198
_err_hnd 199
_err_hnd 200
_err_hnd 201
_err_hnd 202
_err_hnd 203
_err_hnd 204
_int_hnd 205
_err_hnd 206
_err_hnd 207
_err_hnd 208
_err_hnd 209
_err_hnd 210
_err_hnd 211
_err_hnd 212
_err_hnd 213
_err_hnd 214
_err_hnd 215
_err_hnd 216
_err_hnd 217
_err_hnd 218
_err_hnd 219
_err_hnd 220
_err_hnd 221
_err_hnd 222
_err_hnd 223
_err_hnd 224
_err_hnd 225
_err_hnd 226
_err_hnd 227
_err_hnd 228
_err_hnd 229
_err_hnd 230
_err_hnd 231
_err_hnd 232
_err_hnd 233
_err_hnd 234
_err_hnd 235
_err_hnd 236
_err_hnd 237
_err_hnd 238
_err_hnd 239
_err_hnd 240
_err_hnd 241
_err_hnd 242
_err_hnd 243
_err_hnd 244
_err_hnd 245
_err_hnd 246
_err_hnd 247
_err_hnd 248
_err_hnd 249
_err_hnd 250
_err_hnd 251
_err_hnd 252
_err_hnd 253
_err_hnd 254
_err_hnd 255
