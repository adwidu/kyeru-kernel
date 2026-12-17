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

#include <kernel/boot/drivers/mem/bstdmem.h>
bool b_memcomp(void* block1, void* block2, size_t compareSize) {
	uint8_t* ptr1 = (void*)block1;
	uint8_t* ptr2 = (void*)block2;
	for(uint32_t i = 0; i < compareSize; i++) {
		if(ptr1[i] != ptr2[i])
			return false;
	}
	return true;
}
void b_memset(void* block, char value, size_t size) {
	uint8_t* ptr = (void*)block;
	for(uint32_t i = 0; i < size; i++) {
		ptr[i] = value;
	}
}