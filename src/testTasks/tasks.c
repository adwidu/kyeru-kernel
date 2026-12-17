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

#include <testTasks/tasks.h>
#include <lib/stdio.h>
#include <lib/string.h>
#include <lib/syscall.h>

#include <kernel/core/vfs/vfs.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#include <kernel/core/mm/kHeap/kHeap.h>



void test_task_1() {
    
    char* fileBuf = kmalloc(512);
    vfs_node_t* dev = vfs_lookup(nullptr, "/dev");
    vfs_node_t* ps2kbd = vfs_lookup(nullptr, "/dev/ps2kbd");
    printf("/dev @ 0x%x\n", dev);
    printf("/dev/ps2kbd @ 0x%x\n", ps2kbd);
    printf("-------------------------\n");

    vfs_node_t* iter = dev->firstChild;
    while(iter != nullptr) {
        printf("/dev/%s @ 0x%x\n", iter->name, iter);
        iter = iter->nextSibling;
    }
    printf("-------------------------\n");

    printf("NOW READING /dev/ps2kbd\n");
    printf("BUFFER AT 0x%x\n", fileBuf);
    
    while(1) {    
        memset(fileBuf, 0x0, 4);
        vfs_read_file(ps2kbd, &fileBuf, 4);
        if(((uint32_t*)fileBuf)[0] != 0x00)
            printf("KEY!: 0x%x\n", ((uint32_t*)fileBuf)[0]);
    }
    

}