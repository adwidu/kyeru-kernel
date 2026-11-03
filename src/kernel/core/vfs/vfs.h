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
    uint8_t type;
    
    struct vfs_node* parent;
    struct vfs_node* nextSibling;
    struct vfs_node* firstChild;

    struct vfs_node* mountPoint;
    vfs_file_ops_t* filesystemOps;
    void* fileSystemSpecificData;
    
} vfs_node_t;


enum FILETYPE {
    FILETYPEDIR = 0,
    FILETYPEFILE = 0x1,
    FILETYPEKERNEL = 0x2,
    FILETYPEROOT = 0x3
};

void vfs_init(vfs_node_t*);

vfs_node_t* vfs_lookup(vfs_node_t*, const char*);
vfs_node_t* vfs_look_for_child(vfs_node_t*, const char*);


vfs_node_t* vfs_create_file(void*, char name[64], size_t);
int* vfs_remove_file(vfs_node_t* file);

void vfs_write_file(vfs_node_t*, char* buf, size_t length);
void vfs_read_file(vfs_node_t*, char** buf, size_t length);

#endif