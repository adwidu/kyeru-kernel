#include <kernel/drivers/abstract/filesys/awrootfs/awrootfs.h>
awrootfs_device_t awrootfs_devices[AWROOTFS_MAX_DEVICES];

void AwRootFS_Init() {
    // Initialize the AWRootFS filesystem
}
void AwRootFS_AddDevice(device_t* device) {
    
}
void AwRootFS_RemoveDevice(char* device_name) {

}
void* AwRootFS_GetDevice(char* device_name) {

}
void AwRootFS_GetFile(char* file) {}
