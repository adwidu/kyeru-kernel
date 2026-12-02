#ifndef DEVFS_H
#define DEVFS_H

void* devfs_init();
void* devfs_create_file(void* parent, char name[64], size_t size, size_t flags);
void devfs_remove_file(void* file);
void devfs_read_file(void* f, char** buf, size_t length);
void devfs_write_file(void* f, char* buf, size_t length);
#endif