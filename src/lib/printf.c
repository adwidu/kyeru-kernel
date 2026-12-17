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

#include <lib/stdio.h>
#include <lib/string.h>
#include <lib/syscall.h>


#define MAX_COLUMNS 80
#define MAX_ROWS 25

bool kLogTTY = false;

void put(char c) {
    write(1,&c,1);
}

void print_string(char* string) {
    write(1,string,strlen(string));
}


void vprintf(const char* buffer, __builtin_va_list args) {

    if(buffer == 0x00) {
        return;
    }
    int i = 0;
    for(; buffer[i] != 0x00; i++) {

        void* value = 0x00;
        if(buffer[i] != '%') {
            put(buffer[i]);
        }
        else {
            i++;

            switch (buffer[i])
            {
                case '%': 
                    put('%');
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    put((char)value);
                    break;
                
                case 'i':
                case 'd': 
                case 'u':
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    uint32_t val = (uint32_t)value;
                    char buf[12] = {0};
                    int index =0;
                    do {
                        buf[index++] = (val % 10) + '0';
                        val /= 10;
                    } while (val > 0);

                    for (int i = 0; i < index / 2; i++) {
                        char temp = buf[i];
                        buf[i] = buf[index - 1 - i];
                        buf[index - 1 - i] = temp;
                    }
                    print_string(buf);

                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    char* hexTable = "0123456789ABCDEF";
    
                    char string[9];
                    string[0] = *(char*)((((uint32_t)value >> 28) & 0x0F) + hexTable);     
                    string[1] = *(char*)((((uint32_t)value >> 24) & 0x0F) + hexTable);     
                    string[2] = *(char*)((((uint32_t)value >> 20) & 0x0F) + hexTable);     
                    string[3] = *(char*)((((uint32_t)value >> 16) & 0x0F) + hexTable);     
                    string[4] = *(char*)((((uint32_t)value >> 12) & 0x0F) + hexTable);     
                    string[5] = *(char*)((((uint32_t)value >> 8) & 0x0F) + hexTable);     
                    string[6] = *(char*)((((uint32_t)value >> 4) & 0x0F) + hexTable);     
                    string[7] = *(char*)(((uint32_t)value & 0x0F) + hexTable);     
                    string[8] = 0;     
                    print_string(string);
                    
                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    print_string(str);
                    
                    break;

                default:
                    put(buffer[i]);
                    break;
            }
        }
    }

    

}


void printf(const char* buffer, ...) {

    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    
    vprintf(buffer, args);
    
    __builtin_va_end(args);

}