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

section .text
global idt_load

idt_load: 
    mov eax, [esp+4]    ; load the address of the IDT into register eax
    lidt [eax]             ; load the IDT
    ret                     ; return to the calling function