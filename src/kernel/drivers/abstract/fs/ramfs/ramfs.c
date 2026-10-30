
#include <kernel/drivers/abstract/fs/ramfs/ramfs.h>

#include <kernel/core/vfs/vfs.h>
#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <lib/string.h>
vfs_file_ops_t ramfs_ops = {
    nullptr,
    nullptr,
    nullptr,
    &ramfs_create_file,
    &ramfs_remove_file
};

void* ramfs_init_partition(size_t size) {
    vfs_node_t* tree=kmalloc(sizeof(vfs_node_t));

    void* buf=kmalloc(size);
    tree->mountPoint = nullptr;
    tree->firstChild = nullptr;
    tree->nextSibling = nullptr;
    memset(tree->name, 0x0, 64);
    tree->type = FILETYPEROOT;
    tree->parent = buf;
    tree->filesystemOps = &ramfs_ops;


}


bool ramfs_remove_partition(void* treeRoot) {

    vfs_node_t* root = treeRoot;

    if(root->type != FILETYPEROOT)
        return 0;
    
    if(strcmp(root->name, "") != 0) 
        return 0;
    
    kfree(root->parent);
    ramfs_remove_file(treeRoot);

}
void ramfs_remove_file(void* treeRoot) {
    if(treeRoot == nullptr)
        return;

    static void* currentRoot = nullptr;

    if(currentRoot == nullptr)
        currentRoot = treeRoot;

    vfs_node_t* root = treeRoot;
    kLog("[RAMFS] removing \"%s\"", root->name);


    while(root->firstChild != nullptr) {
        ramfs_remove_file(root->firstChild);
    }
    
    if(root->firstChild == nullptr) {
        root->parent->firstChild = root->nextSibling;
        kfree(root);
    }


    if(currentRoot == treeRoot) {
        currentRoot = nullptr;
    }

}
void* ramfs_create_file(void* parent, char name[64], size_t size) {
    kLog("[RAMFS] Hey! New file! ");
    vfs_node_t* this = kmalloc(sizeof(vfs_node_t)); 
    this->filesystemOps = &ramfs_ops;
    
    vfs_node_t* p = parent;
    kLog("[RAMFS] Parents first child: 0x%x ", p->firstChild);
    strcpy(this->name, (const char*)name);
    
    this->parent = p;
    
    if(p->firstChild != nullptr) {
        vfs_node_t* s = p->firstChild;
        
        while(s->nextSibling != nullptr) 
            s=s->nextSibling;
        
        kLog("[RAMFS] Sibling of: 0x%x ", s);

        s->nextSibling = this;
    
    } else {
        p->firstChild = this;
    }

    return this;
}