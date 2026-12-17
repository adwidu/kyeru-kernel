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

#ifndef VFS_H
#define VFS_H

typedef struct vfs_file_ops {

    void* open;    
    void* write;    
    void* read;    
    void* create;    
    void* remove;    

    
} vfs_file_ops_t;


typedef struct vfs_node {
    
    char name[64];
    
    struct vfs_node* parent;
    struct vfs_node* nextSibling;
    struct vfs_node* firstChild;

    struct vfs_node* mountPoint;
    vfs_file_ops_t* filesystemOps;
    void* fileSystemSpecificData;
    size_t flags;
    
} vfs_node_t;


enum FILE_FLAGS {
    FILE_FLAGS_DIRECTORY = 0x1,
    FILE_FLAGS_KERNEL_OWNED = 0x2,
    FILE_FLAGS_KERNEL_ROOT = 0x4,
    FILE_FLAGS_KERNEL_FILESYSTEM_ROOT = 0x8
};

void vfs_init(vfs_node_t*);

vfs_node_t* vfs_lookup(vfs_node_t*, const char*);
vfs_node_t* vfs_look_for_child(vfs_node_t*, const char*);


vfs_node_t* vfs_create_file(void*, char name[64], size_t, size_t);
void vfs_mount(vfs_node_t* mountPoint, vfs_node_t* mountee);
int* vfs_remove_file(vfs_node_t* file);

void vfs_write_file(vfs_node_t*, char* buf, size_t length);
void vfs_read_file(vfs_node_t*, char** buf, size_t length);
void* vfs_get_file(vfs_node_t*);
#endif