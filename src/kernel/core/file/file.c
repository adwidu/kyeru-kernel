#include <kernel/core/file/file.h>
#include <kernel/core/mm/memUtils/memUtils.h>
#include <kernel/core/mm/kHeap/kHeap.h>


int file_read(file_t* f, uint8_t* buf, size_t count) {
    if(!f || !(f->fileOps.read))
        return -0xEBADF;
    return f->fileOps.read(f, count, buf);   
}

file_t* file_create(uint8_t mode, file_ops_t ops) {
    file_t* f = kmalloc(sizeof(file_t));

    f->open = true;
    f->mode = mode;
    f->fileOps = ops;
    f->buf.buf = kmalloc(sizeof(f->buf.buf));
    f->buf.tail = 0;
    f->buf.head = 0;
    f->buf.size = 0;
    kmemset(f->buf.buf, 0, FILE_BUFFER_MAX);
    return f;
}