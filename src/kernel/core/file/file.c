#include <kernel/core/file/file.h>
#include <lib/string.h>
#include <kernel/core/mm/kHeap/kHeap.h>

#include <kernel/drivers/abstract/kLogger/kLogger.h>


file_t* file_create(uint8_t mode, fileOps_t ops) {
    file_t* f = kmalloc(sizeof(file_t));

    f->open = true;
    f->mode = mode;
    f->fileOps = ops;
    f->buf.tail = 0;
    f->buf.head = 0;
    f->buf.size = 0;
    memset(f->buf.buf, 0, FILE_BUFFER_MAX);
    return f;
}
int file_read(file_t* f, uint8_t* buf, size_t count) {
    if(!f || !(f->fileOps.read))
        return -0xEBADF;
    return f->fileOps.read(f, count, buf);   
}


int file_write(file_t* f, uint8_t* buf, size_t count) {

    if(!f || !(f->fileOps.write))
        return -0xEBADF;

    return f->fileOps.write(f, count, buf);   
}