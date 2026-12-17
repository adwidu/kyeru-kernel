/*
 * SPDX-FileCopyrightText: 2026 Adwidu
 * SPDX-License-Identifier: GPL-2.0-only
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, version 2 of the License.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <https://www.gnu.org/licenses/>.
 */

#include <kernel/drivers/abstract/kLogger/kLogger.h>

#include <kernel/drivers/abstract/fs/devfs/devfs.h>
#include <kernel/core/vfs/vfs.h>


#include <kernel/core/mm/kHeap/kHeap.h>
#include <kernel/core/deviceRecon/kDevice/kDevice.h>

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

    kDeviceList_t* iter = &kDevices;
    while(iter->next) iter = iter->next;

    iter->next = kmalloc(sizeof(kDeviceList_t));
    iter->dev = newKDevice;

    
    if(newKDevice->init != nullptr) {
        return newKDevice->init(newKDevice); 
    
    }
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