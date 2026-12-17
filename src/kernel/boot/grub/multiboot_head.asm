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

; This part is required by multiboot compliant bootloaders
; Do not touch

MAGIC_NUMBER equ 0x1BADB002
ALIGN_MODULES   equ 0x00000001      ; tell GRUB to align modules
CHECKSUM        equ -(MAGIC_NUMBER + ALIGN_MODULES)

section .multiboot

align 4                         ; the code must be 4 byte aligned
dd MAGIC_NUMBER             ; write the magic number to the machine code,
dd ALIGN_MODULES                    ; the flags,
dd CHECKSUM                 ; and the checksum

