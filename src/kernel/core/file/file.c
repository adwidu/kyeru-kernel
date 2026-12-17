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