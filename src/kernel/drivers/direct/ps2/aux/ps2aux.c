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

#include <kernel/drivers/direct/ps2/aux/ps2aux.h>
#include <kernel/core/deviceRecon/kDevice/kDevice.h>
bool ps2aux_init(void*) {return 0;}
size_t ps2aux_read(void*, void* buf, size_t size) {return 0x00;}
size_t ps2aux_write(void*, const void* buf,size_t size) {return 0x00;}