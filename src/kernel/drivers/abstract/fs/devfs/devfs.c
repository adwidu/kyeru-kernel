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

#include <kernel/drivers/abstract/fs/devfs/devfs.h>

#include <kernel/core/vfs/vfs.h>
#include <kernel/core/file/file.h>

#include <kernel/core/deviceRecon/kDevice/kDevice.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <lib/string.h>
vfs_file_ops_t devfsOps = {
    nullptr,
    &devfs_write_file,
    &devfs_read_file,
    &devfs_create_file,
    &devfs_remove_file
};

void* devfs_init() {
    vfs_node_t* devRoot = kmalloc(sizeof(vfs_node_t));
    devRoot->flags = FILE_FLAGS_KERNEL_OWNED | FILE_FLAGS_DIRECTORY | FILE_FLAGS_KERNEL_FILESYSTEM_ROOT;
    devRoot->filesystemOps = &devfsOps;

    kLog("[DEVFS] Starting KDevice subsystem");
    kDevice_init();

    return devRoot;
}

void* devfs_create_file(void* parent, char name[64], size_t size, size_t flags) {
    vfs_node_t* dev = kmalloc(sizeof(vfs_node_t));
    dev->parent = parent;

    strcpy(dev->name, name);
    dev->flags = flags;
    
    if( ((vfs_node_t*)parent)->firstChild == nullptr)
        ((vfs_node_t*)parent)->firstChild = dev;
    else {
        vfs_node_t* lastSibling = ((vfs_node_t*)parent)->firstChild;
        while(lastSibling->nextSibling != nullptr) lastSibling = lastSibling->nextSibling;
        lastSibling->nextSibling = dev;
    }
    dev->fileSystemSpecificData = (void*)size;
    dev->filesystemOps = &devfsOps;

    return dev;


}   
void devfs_remove_file(void* treeRoot) {
    if(treeRoot == nullptr)
        return;

    static void* currentRoot = nullptr;

    if(currentRoot == nullptr)
        currentRoot = treeRoot;

    vfs_node_t* root = treeRoot;

    while(root->firstChild != nullptr) {
        devfs_remove_file(root->firstChild);
    }
    
    if(root->firstChild == nullptr) {
        root->parent->firstChild = root->nextSibling;
        kfree(root);
    }


    if(currentRoot == treeRoot) {
        currentRoot = nullptr;
    }
}

void devfs_read_file(void* f, char** buf, size_t length) {

    vfs_node_t* file = f;
    ((kDevice_t*)file->fileSystemSpecificData)->read(((kDevice_t*)file->fileSystemSpecificData), *buf, length);
}
void devfs_write_file(void* f, char* buf, size_t length) {
    vfs_node_t* file = f;
    if(buf[0] == 0x1)
        ((kDevice_t*)file->fileSystemSpecificData)->control(((kDevice_t*)file->fileSystemSpecificData), (size_t)buf+1, (void*)length);
    else
        ((kDevice_t*)file->fileSystemSpecificData)->write(((kDevice_t*)file->fileSystemSpecificData), buf, length);
}