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

#include <kernel/core/vfs/vfs.h>
#include <kernel/core/file/file.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/core/intHnd/intHnd.h>

#include <kernel/drivers/abstract/kLogger/kLogger.h>

#include <lib/string.h>

vfs_node_t* rootDir;

void vfs_init(vfs_node_t* root) {
    kLog("[VFS] Initializing '/' to graph at 0x%x", root);
    root->flags = FILE_FLAGS_DIRECTORY | FILE_FLAGS_KERNEL_OWNED | FILE_FLAGS_KERNEL_ROOT | FILE_FLAGS_KERNEL_FILESYSTEM_ROOT;
    rootDir = root;
}

vfs_node_t* vfs_lookup(vfs_node_t* root, const char* name) {

    size_t strSize = strlen(name);
    
    char* nameDup = kstrdup(name);
    char* tokenSave;
    char* token = strtok_r(nameDup, "/", &tokenSave);
    
    

    vfs_node_t* node = root;
    if(node == nullptr)
        node = rootDir;
    
    #if DEBUG_LEVEL >= 1
    kLog("[VFS] Root at: 0x%x", node);
    #endif

    bool good = false;
    if(strcmp(name, "/") == 0) {
        good = true;
    }
    while(token) {
    #if DEBUG_LEVEL >= 1
        kLog("[VFS] looking for '%s' in '%s'", token, node->name);
    #endif
        node = vfs_look_for_child(node, token);
        
        if(node == nullptr) {
            good = false;
            break;
        }

        if(strcmp(node->name, token) == 0) good = true;
        else good = false;


        if(node->mountPoint != nullptr)
            node = node->mountPoint;

        token = strtok_r(nullptr, "/", &tokenSave);

    }
    kfree(nameDup);

    
    #if DEBUG_LEVEL >= 1
        kLog("[VFS] Good: %i, node @ 0x%x", good, node);
    #endif
    if(good) return node;
    
    return nullptr;
}
vfs_node_t* vfs_look_for_child(vfs_node_t* parent, const char* name) {
    vfs_node_t* node = parent->firstChild;

    while(node != nullptr) {
    #if DEBUG_LEVEL >= 1
    kLog("[VFS] looking in '%s': '%s'", parent->name, node->name);
    #endif
        if(strcmp(node->name, name) == 0)
            return node;

        node = node->nextSibling;
    }

    return nullptr;
}

vfs_node_t* vfs_create_file(void* parent, char name[64], size_t size, size_t flags) {
    vfs_node_t* p = parent;

    #if DEBUG_LEVEL >= 1
    kLog("[VFS] FileSystem OPs at 0x%x ", p->filesystemOps->create);
    kLog("[VFS] Creating \"%s\" with a size of: %i at 0x%x ", name, size, parent);
    #endif
    void* result = ((void*(*)(void*, char [64], size_t, size_t))p->filesystemOps->create)(parent, name, size, flags);
    
    return result;
}
void vfs_mount(vfs_node_t* mountPoint, vfs_node_t* mountee) {
    mountPoint->mountPoint = mountee;
    
}

int* vfs_remove_file(vfs_node_t* file) {

    #if DEBUG_LEVEL >= 1
    kLog("[VFS] Removing \"%s\"", file->name);
    kLog("[VFS] FileSystem OPs at 0x%x ", file->filesystemOps->create);
    #endif
    if(file->flags & FILE_FLAGS_KERNEL_ROOT)
        isr_except(0x1,"CANT REMOVE DIRECTORY \"/\"");

    void* result = ((void*(*)(void*))file->filesystemOps->remove)(file);
    
    return result;
}



void vfs_read_file(vfs_node_t* file, char** buf, size_t length) {

    #if DEBUG_LEVEL >= 1
    kLog("[VFS] Read \"%s\"", file->name);
    kLog("[VFS] FileSystem OPs at 0x%x ", file->filesystemOps->create);
    kLog("[VFS] Returning to buffer @ 0x%x -> 0x%x", buf, *buf);
    #endif

    ((void*(*)(void*, char**, size_t))file->filesystemOps->read)(file, buf, length);
}

void vfs_write_file(vfs_node_t* file, char* buf, size_t length) {

    #if DEBUG_LEVEL >= 1
    kLog("[VFS] Read \"%s\"", file->name);
    kLog("[VFS] FileSystem OPs at 0x%x ", file->filesystemOps->create);
    #endif

    ((void*(*)(void*, char*, size_t))file->filesystemOps->write)(file, buf, length);
}
void* vfs_open_file(vfs_node_t* node) {
    #if DEBUG_LEVEL >= 1
    kLog("[VFS] Opening \"%s\"", node->name);
    kLog("[VFS] FileSystem OPs at 0x%x ", node->filesystemOps->create);
    #endif

    return ((void*(*)(void*))node->filesystemOps->open)(node);
    
}