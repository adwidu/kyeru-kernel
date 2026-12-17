/*
 * SPDX-FileCopyrightText: 2026 Adwidu
 * SPDX-License-Identifier: GPL-2.0-only
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, version 2 of the License.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <https://www.gnu.org/licenses/>.
 */

// Multiboot header
#include <kernel/boot/grub/multiboot.h>

// Binary flags and common defines
#include <kernel/common/flags.h>
#include <kernel/common/defines.h>

// Asm wrappers
#include <kernel/common/asm_wrap/asm_hlt.h>
#include <kernel/common/asm_wrap/asm_int.h>
#include <kernel/common/asm_wrap/asm_interrupts.h>
#include <kernel/common/asm_wrap/asm_invlpg.h>
