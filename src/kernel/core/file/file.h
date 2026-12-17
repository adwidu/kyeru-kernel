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



#ifndef FILE_H
#define FILE_H


#define FILE_OPMODE_R 1
#define FILE_OPMODE_W 2
#define FILE_OPMODE_RW 3 
typedef struct fileOps {
    int (*read)(void*, size_t, uint8_t*);
    int (*write)(void*, size_t, uint8_t*);
} fileOps_t;

#define FILE_BUFFER_MAX 512
typedef struct fileBuffer {
    uint8_t buf[FILE_BUFFER_MAX];
    size_t tail, head, size;
} fileBuffer_t;

#define CONTEXT_TYPE_TTY 0
#define CONTEXT_TYPE_PIPE 1
#define CONTEXT_TYPE_PROCESS 2
typedef struct fileContext {
    uint8_t contextType;
    void* context;
} fileContext_t;

typedef struct file {

    bool open;
    uint8_t mode;
    fileContext_t context;
    fileOps_t fileOps;
    fileBuffer_t buf;

} file_t;


file_t* file_create(uint8_t, fileOps_t);
int file_read(file_t*, uint8_t*, size_t);
int file_write(file_t*, uint8_t*, size_t);
#endif