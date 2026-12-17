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