#include <kernel/drivers/abstract/kDevice/kDevice.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/boot/drivers/vgaText/vgaText.h>
#include <kernel/core/mm/kHeap/kHeap.h>

typedef struct kDeviceList {
    kDevice_t* dev;
    struct kDeviceList* next;
} kDeviceList_t;

kDeviceList_t kDevices;
void kDevice_init(){
    kLog("[KDEVICE] Initializing kDevice Subsystem");
    kDevices.dev = nullptr;
    kDevices.next = nullptr;
    return;
}
bool kDevice_register(kDevice_t* newKDevice) {
    kLog("[KDEVICE] Adding device \"%s\" @ 0x%x", newKDevice->name, newKDevice);

    kDeviceList_t* iter = &kDevices;
    while(iter->next) iter = iter->next;

    iter->next = kmalloc(sizeof(kDeviceList_t));
    iter->dev = newKDevice;

    if(newKDevice->init != nullptr)
        return newKDevice->init(newKDevice);
    return 0;
}
kDevice_t* kDevice_open_type(size_t type) {
    kDeviceList_t* iter = &kDevices;
    while(true) {
        if(iter->dev->type == type)
            return iter->dev;

        iter=iter->next;
    }
}
size_t kDevice_read(kDevice_t* device, void* b, size_t size) {
    return device->read(device,b, size);
}
size_t kDevice_write(kDevice_t* device, void* b, size_t size) {
    return device->write(device,b, size);
}
size_t kDevice_control(kDevice_t* device, size_t op, void* args) {
    return device->control(device,op, args);
}