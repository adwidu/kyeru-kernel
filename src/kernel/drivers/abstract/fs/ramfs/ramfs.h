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

#ifndef RAMFS_DRIVER_H
#define RAMFS_DRIVER_H


void* ramfs_init_partition(size_t size);
void ramfs_remove_file(void* treeRoot);
void* ramfs_create_file(void* parent, char name[64], size_t size, size_t flags);
bool ramfs_remove_partition(void* tree);
void ramfs_read_file(void* f, char** buf, size_t length);
void ramfs_write_file(void* f, char* buf, size_t length);
void* ramfs_open_file(void*);
int ramfs_write_fileOBJ(void*, size_t, uint8_t*);
int ramfs_read_fileOBJ(void*, size_t, uint8_t*);


#endif