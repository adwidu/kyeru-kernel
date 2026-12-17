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

[bits 32]


global __enable_paging

section .boot
__enable_paging:
    push ebp 
    mov ebp, esp  ; Setup the stack frame

    mov eax, [ebp + 8]  ; Get the address of the page directory
    mov cr3, eax        ; Load the page directory into CR3
    
    mov eax, cr0 ; Load whatever was in CR0 to EAX
    or eax, 0x80000000 ; Set the paging bit (bit 31)
    mov cr0, eax ; Write the modified value back to CR0


    pop ebp ; Restore the base pointer
    ret

