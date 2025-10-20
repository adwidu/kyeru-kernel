#ifndef AWROOTFS_H
#define AWROOTFS_H

#include <kernel/drivers/abstract/filesys/vfs/vfs.h>
#include <kernel/drivers/abstract/devmap/devmap.h>

#define AWROOTFS_MAX_DEVICES 100

typedef struct awrootfs_device {
    char* name;
    device_t device;
} awrootfs_device_t;



void AwRootFS_Init();
void AwRootFS_AddDevice(device_t* device);
void AwRootFS_RemoveDevice(char* device_name);
void* AwRootFS_GetDevice(char* device_name);
void AwRootFS_GetFile(char* file);


#endif