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


extern b_init

section .text

    KERNEL_STACK_SIZE equ 4096                  ; size of stack in bytes

global b_loader

b_loader:
    cli

    mov esp, kernelStack + KERNEL_STACK_SIZE  ; point esp to the start of the
                                                ; stack (end of memory area)

    push eax    ; multiboot info ptr (passed by GRUB)
    push ebx    ; magic number (also passed by GRUB)

    call b_init
    jmp $

    
section .bss
align 16                         ; align at 16 bytes
kernelStack:                   ; label for the kernel stack
    resb KERNEL_STACK_SIZE                  ; reserve stack for the kernel
