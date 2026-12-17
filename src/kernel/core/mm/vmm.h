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

#ifndef VMM_H
#define VMM_H

void vmm_mmmigrate(void*, size_t, size_t);

void vmm_map(size_t, size_t, size_t); // vPage <=> pPage
void vmm_map_no_alloc(size_t, size_t, size_t); // vPage <=> pPage (NO PMM INTER)
void* vmm_mapAlloc(size_t, size_t, size_t); // pPage => ??vPage 
void* vmm_alloc(size_t, size_t); // ?? pPage => ?? vPage
void* vmm_alloc_many(size_t, size_t, size_t); 
void vmm_free_many(size_t, size_t); 
void vmm_free_id_pages(void);
void vmm_free(size_t);
void vmm_free_no_dealloc(size_t);

size_t vmm_get_free(size_t);
bool vmm_is_free(size_t);
#endif