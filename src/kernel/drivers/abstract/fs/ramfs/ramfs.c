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


#include <kernel/drivers/abstract/fs/ramfs/ramfs.h>

#include <kernel/core/file/file.h>

#include <kernel/core/vfs/vfs.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <lib/string.h>
vfs_file_ops_t ramfsOps = {
    nullptr,
    &ramfs_write_file,
    &ramfs_read_file,
    &ramfs_create_file,
    &ramfs_remove_file
};

typedef struct ramfsSpecificData {
    size_t offset;
    size_t size;
} ramfsSpecificData_t;

void* ramfs_init_partition(size_t size) {
    vfs_node_t* tree=kmalloc(sizeof(vfs_node_t));

    void* buf=kmalloc(size);
    #if DEBUG_LEVEL >= 1
    kLog("[RAMFS] New buffer at 0x%x", buf);
    #endif
    tree->mountPoint = nullptr;
    tree->firstChild = nullptr;
    tree->nextSibling = nullptr;
    memset(tree->name, 0x0, 64);
    tree->parent = buf;
    tree->filesystemOps = &ramfsOps;
    tree->fileSystemSpecificData = kmalloc(sizeof(ramfsSpecificData_t));
    ((ramfsSpecificData_t*)tree->fileSystemSpecificData)->size = size;
    ((ramfsSpecificData_t*)tree->fileSystemSpecificData)->offset = 0x00;

    ((size_t*)buf)[0] = 0;
    ((size_t*)buf)[1] = size;
    return tree;
}


bool ramfs_remove_partition(void* treeRoot) {

    vfs_node_t* root = treeRoot;

    if(root->flags != FILE_FLAGS_KERNEL_FILESYSTEM_ROOT)
        return 0;
    
    if(strcmp(root->name, "") != 0) 
        return 0;
    
    kfree(root->parent);
    ramfs_remove_file(treeRoot);
    return 1;
}
void ramfs_remove_file(void* treeRoot) {
    if(treeRoot == nullptr)
        return;

    static void* currentRoot = nullptr;

    if(currentRoot == nullptr)
        currentRoot = treeRoot;

    vfs_node_t* root = treeRoot;
    #if DEBUG_LEVEL >= 1
    kLog("[RAMFS] removing \"%s\"", root->name);
    #endif

    while(root->firstChild != nullptr) {
        ramfs_remove_file(root->firstChild);
    }
    
    if(root->firstChild == nullptr) {
        root->parent->firstChild = root->nextSibling;
        size_t size = ((ramfsSpecificData_t*)root->fileSystemSpecificData)->size;
        ((ramfsSpecificData_t*)root->fileSystemSpecificData)->size= 0x00;
        ((ramfsSpecificData_t*)root->fileSystemSpecificData)->offset = size;
        kfree(root);
    }


    if(currentRoot == treeRoot) {
        currentRoot = nullptr;
    }

}
void* ramfs_create_file(void* parent, char name[64], size_t size, size_t flags) {

    
    #if DEBUG_LEVEL >= 1
    kLog("[RAMFS] Looking for block buffer!");
    #endif
    
    vfs_node_t* root = parent;

    #if DEBUG_LEVEL >= 1
    kLog("[RAMFS] Starting to look from node at 0x%x, parent = 0x%x", parent, root->parent);
    #endif

    while(!(root->flags & FILE_FLAGS_KERNEL_FILESYSTEM_ROOT)) root = root->parent;



    uint8_t* buf = (void*)root->parent;

    #if DEBUG_LEVEL >= 1
    kLog("[RAMFS] Got block buffer at 0x%x", buf);
    #endif

    int i = 0;
    while((((size_t*)buf+i)[0] != 0x00)) i += ((size_t*)buf+i)[0];

    #if DEBUG_LEVEL >= 1
    kLog("[RAMFS] Got block at offset %i and size 0x%x", i, ((size_t*)buf+i)[0]);
    #endif
    
    ((size_t*)buf+i)[0] = size;
    ((size_t*)buf+i)[1] = i;
    ((size_t*)buf+i+size)[0] = 0x00;
    ((size_t*)buf+i+size)[1] = ((ramfsSpecificData_t*)root->fileSystemSpecificData)->size - (i + size);



    vfs_node_t* this = kmalloc(sizeof(vfs_node_t)); 
    this->fileSystemSpecificData = kmalloc(sizeof(ramfsSpecificData_t));
    ((ramfsSpecificData_t*)this->fileSystemSpecificData)->size = size;
    ((ramfsSpecificData_t*)this->fileSystemSpecificData)->offset = i;
    
    this->flags = flags;

    #if DEBUG_LEVEL >= 1
    kLog("[RAMFS] Hey! New file! ");
    #endif
    
    vfs_node_t* p = parent;
    this->parent = p;
    this->filesystemOps = &ramfsOps;
    #if DEBUG_LEVEL >= 1
    kLog("[RAMFS] Parents first child: 0x%x ", p->firstChild);
    #endif
    strcpy(this->name, (const char*)name);

    if(p->firstChild != nullptr) {
        vfs_node_t* s = p->firstChild;
        
        while(s->nextSibling != nullptr) 
            s=s->nextSibling;
        
        #if DEBUG_LEVEL >= 1
        kLog("[RAMFS] Sibling of: 0x%x ", s);
        #endif
        s->nextSibling = this;
    
    } else {
        p->firstChild = this;
    }

    return this;
}

void ramfs_read_file(void* f, char** buf, size_t length) {
    vfs_node_t* file = f;
    vfs_node_t* root = f;

    while(root->flags != FILE_FLAGS_KERNEL_FILESYSTEM_ROOT) root = root->parent;

    uint8_t* b = (uint8_t*)root->parent;
    #if DEBUG_LEVEL >= 1

    kLog("[RAMFS] RamFS buffer @ 0x%x", b);
    kLog("[RAMFS] RamFS file @ 0x%x", f);
    kLog("[RAMFS] RamFS root @ 0x%x", root);
    kLog("[RAMFS] Recieving buffer @ 0x%x -> 0x%x", buf, *buf);
    #endif

    // file = The file we are using
    // root = The filesystem root
    // b = The buffer of which the data is contained

    
    for(int i = 0; i < ((ramfsSpecificData_t*)file->fileSystemSpecificData)->size && i < length; i++) {
        #if DEBUG_LEVEL >= 1
        kLog("[RAMFS] RamFS reading data @ 0x%x, writing to 0x%x", b+(((ramfsSpecificData_t*)file->fileSystemSpecificData)->offset) + i, *(buf) + i);
        #endif
        (*buf)[i] = b[(((ramfsSpecificData_t*)file->fileSystemSpecificData)->offset) + i];
    }



}


void ramfs_write_file(void* f, char* buf, size_t length) {
    vfs_node_t* file = f;
    vfs_node_t* root = f;

    while(root->flags != FILE_FLAGS_KERNEL_FILESYSTEM_ROOT) root = root->parent;

    uint8_t* b = (uint8_t*)root->parent;

    #if DEBUG_LEVEL >= 1

    kLog("[RAMFS] Writing!");
    kLog("[RAMFS] RamFS buffer @ 0x%x", b);
    kLog("[RAMFS] RamFS file @ 0x%x", f);
    kLog("[RAMFS] RamFS root @ 0x%x", root);
    kLog("[RAMFS] Content = %s", buf);
    #endif


    // file = The file we are using
    // root = The filesystem root
    // b = The buffer of which the data is contained
    for(int i = 0; i < ((ramfsSpecificData_t*)file->fileSystemSpecificData)->size && i < length; i++) {
        b[(((ramfsSpecificData_t*)file->fileSystemSpecificData)->offset) + i] = buf[i];
        
        #if DEBUG_LEVEL >= 1
        kLog("[RAMFS] Wrote char to file: '%c' to 0x%x", b[(((ramfsSpecificData_t*)file->fileSystemSpecificData)->offset) + i], b + (((ramfsSpecificData_t*)file->fileSystemSpecificData)->offset) + i);
        #endif
    }




}
void* ramfs_open_file(void* node) {
    vfs_node_t* fnode = node;

    file_t* f = kmalloc(sizeof(file_t));
    f->open = true;
    f->fileOps.write = &ramfs_write_fileOBJ; 
    f->fileOps.read = &ramfs_read_fileOBJ; 
    return f;
}

int ramfs_write_fileOBJ(void*, size_t, uint8_t*) {
    return 0;
}
int ramfs_read_fileOBJ(void*, size_t, uint8_t*) {
    return 0;
}
