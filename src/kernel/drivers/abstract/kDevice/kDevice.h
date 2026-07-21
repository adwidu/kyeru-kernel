#ifndef KDEVICE_H
#define KDEVICE_H

#define KDEVICE_TYPE_PS2_CONTROLLER 1
#define KDEVICE_TYPE_KEYBOARD 2
#define KDEVICE_TYPE_MOUSE 3
typedef struct kDevice {
    const char* name;
    size_t type;
    bool (*init)(void*);
    size_t (*read)(void*, void* buf);
    size_t (*write)(void*, const void* buf);

    void* private;
} kDevice_t;

void kDevice_init();
bool kDevice_register(kDevice_t*);
kDevice_t* kDevice_open_type(size_t);
size_t kDevice_read(kDevice_t*, void*);
#endif