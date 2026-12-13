#include <testTasks/tasks.h>
#include <lib/stdio.h>
#include <lib/string.h>
#include <lib/syscall.h>

#include <kernel/core/vfs/vfs.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/core/mm/kHeap/kHeap.h>



void test_task_1() {
    
    char* fileBuf = kmalloc(512);
    vfs_node_t* dev = vfs_lookup(nullptr, "/dev");
    vfs_node_t* ps2kbd = vfs_lookup(nullptr, "/dev/ps2kbd");
    printf("/dev @ 0x%x\n", dev);
    printf("/dev/ps2kbd @ 0x%x\n", ps2kbd);
    printf("-------------------------\n");

    vfs_node_t* iter = dev->firstChild;
    while(iter != nullptr) {
        printf("/dev/%s @ 0x%x\n", iter->name, iter);
        iter = iter->nextSibling;
    }
    printf("-------------------------\n");

    printf("NOW READING /dev/ps2kbd\n");
    printf("BUFFER AT 0x%x\n", fileBuf);
    
    while(1) {    
        memset(fileBuf, 0x0, 4);
        vfs_read_file(ps2kbd, &fileBuf, 4);
        if(((uint32_t*)fileBuf)[0] != 0x00)
            printf("KEY!: 0x%x\n", ((uint32_t*)fileBuf)[0]);
    }
    

}