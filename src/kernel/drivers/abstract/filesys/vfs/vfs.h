#ifndef FILESYS_H 
#define FILESYS_H
#include <kernel/drivers/abstract/filesys/filesys.h>
#include <kernel/drivers/direct/sysclock/sysclock.h>
typedef uint64_t filesize_t;
typedef int64_t  fileoff_t;

typedef struct path {
    bool is_absolute;
    bool parse_correct;
    char** parts;
    uint32_t part_count;
} path_t;

enum filetype {
    FILETYPE_FILE = 0,
    FILETYPE_DIRECTORY = 1,
    FILETYPE_DEVICE = 2,
    FILETYPE_SYMLINK = 3,
};

typedef struct inode {
    enum filetype type;


    // 15 - 12: owner (read,write,excecute)
    // 11 - 8: group (read,write,execute)
    // 7 - 4: others (read,write,execute)
    // 3: change owner
    // 2: change permissions
    // 1: copy (applies to move)
    // 0: delete (doesnt affect superuser, cannot have undeletable file)
    uint16_t permissions;
    system_date_t* timestamp;
    uint64_t filesize;
    uint32_t owner;
    uint32_t group;

} inode_t;
typedef struct file {
    inode_t* node;

    uint64_t offset;
    uint32_t flags;

} file_t;
typedef struct dentry {
    char* name;
    inode_t* inode;
    struct dentry* parent;
    struct dentry* children;
    struct dentry* next_sibling;
} dentry_t;
path_t* vfs_parse_path (char* path);
void vfs_free_path (path_t*);
void vfs_init();
void vfs_mount(path_t*);
#endif