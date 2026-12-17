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