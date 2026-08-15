

#ifndef FILE_H
#define FILE_H


#define FILE_OPMODE_R 1
#define FILE_OPMODE_W 2
#define FILE_OPMODE_RW 3 
#define FILE_BUFFER_MAX 512
typedef struct file_ops {
    int (*read)(void*, size_t, uint8_t*);
    int (*write)(void*, size_t, uint8_t*);
} file_ops_t;

typedef struct file_buffer {
    uint8_t* buf;
    size_t tail, head, size;
} file_buffer_t;

typedef struct file {

    bool open;
    uint32_t openBy;
    uint8_t mode;
    file_ops_t fileOps;
    file_buffer_t buf;
} file_t;


int file_read(file_t*, uint8_t*, size_t);
file_t* file_create(uint8_t, file_ops_t);
#endif