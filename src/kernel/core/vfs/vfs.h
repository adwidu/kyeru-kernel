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