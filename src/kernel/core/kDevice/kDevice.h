#ifndef KDEVICE_H
#define KDEVICE_H

typedef enum KDEVICE_TYPE {
    KDEVICE_TYPE_INPUT,
    KDEVICE_TYPE_HUB,
    KDEVICE_TYPE_VGA,
    KDEVICE_TYPE_SOFTWARE


}KDEVICE_TYPE_t;

typedef struct kDevice {
    const char* name;
    const char* fileName;
    KDEVICE_TYPE_t type;
    bool (*init)(void*);
    size_t (*read)(void*, void* buf,size_t);
    size_t (*write)(void*, const void* buf,size_t);
    size_t (*control)(void*, size_t, void*);

    void* private;
} kDevice_t;

void kDevice_init();
bool kDevice_register(kDevice_t*);
kDevice_t* kDevice_open_type(size_t);
size_t kDevice_read(kDevice_t*, void*,size_t);
size_t kDevice_write(kDevice_t*, void*,size_t);
size_t kDevice_control(kDevice_t*, size_t, void*);
#endif