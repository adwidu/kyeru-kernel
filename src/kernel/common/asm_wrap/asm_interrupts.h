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

#ifndef ASM_INTERRUPTS_H
#define ASM_INTERRUPTS_H

#define cli() __asm__ volatile ("cli");
#define sti() __asm__ volatile ("sti");
#define int_enabled() ({ \
    unsigned long f; \
    __asm__ volatile ("pushf; pop %0" : "=r"(f)); \
    (f & (1 << 9)) != 0; \
})
#endif