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