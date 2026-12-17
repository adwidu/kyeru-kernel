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

#include <kernel/drivers/direct/com0/com0.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>
#ifdef DEBUG

char* loggerName;

void kLogger_init() {
    com0_init();
    loggerName = "DefaultLogger";
}
void kLogger_set_logger(char* logger) {
    loggerName = logger;
}
void kLogger_put_char(char c){
    com0_send(c);
}

void kLog(char* buffer, ...) {

    bool ints = int_enabled();
    cli();



    kLog_head();
    

    if(buffer == 0x00) {
        return;
    }
    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    int i = 0;
    for( ; buffer[i] != 0x00; i++) {

        void* value = 0x00;
        if(buffer[i] != '%') {

            switch (buffer[i])
            {
                case '\n':
                    if(buffer[i+1] != 0x00) {
                        kLogger_put_char('\n');
                        kLogger_put_char('\t');
                    }

                break;

                case '\b':
                    continue;
                break;
                default:

                    kLogger_put_char(buffer[i]);
                break;
            }

        }
        else {
            i++;

            switch (buffer[i])
            {
                case '%': 
                    kLogger_put_char('%');
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                    kLogger_put_char((char)value);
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
                    kLogger_put_string(buf);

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
                    kLogger_put_string(string);
                    
                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    kLogger_put_string(str);
                    
                    break;

                default:
                    kLogger_put_char(buffer[i]);
                    break;
            }
        }
    }
        kLogger_put_char('\n');    

    __builtin_va_end(args);
    if(ints)
        sti();
}
void kLogger_put_string(char* string) {

    while(string[0] != 0x00) {
        com0_send(string[0]);
        string++;
    }
}
void kLog_head(void) {


    char* logMsg = "<<<LOG>>> ";
    
    for(size_t i = 0; logMsg[i] != 0x00; i++)
        com0_send(logMsg[i]);
    

    com0_send('[');
    for(size_t i = 0; loggerName[i] != 0x00; i++) {
        com0_send(loggerName[i]);        
    }    
    com0_send(']');
    com0_send(' ');
}
#else
void kLogger_init() {return;}
void kLogger_set_logger(char*) {return;}
void kLogger_put_char(char) {return;}
void kLogger_put_string(char*) {return;}

void kLog(char*, ...) {return;}
void kLog_head() {return;}

#endif

void kLog_exception(char* buffer, ...) {

    bool ints = int_enabled();
    cli();



    char* logMsg = "<<<EXCEPTION>>> ";
    


    for(int i = 0; logMsg[i] != 0x00; i++) {
        com0_send(logMsg[i]);
    }

    

    if(buffer == 0x00) {
        return;
    }
    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    int i = 0;
    for( ; buffer[i] != 0x00; i++) {

        void* value = 0x00;
        if(buffer[i] != '%') {

            switch (buffer[i])
            {
                case '\n':
                    if(buffer[i+1] != 0x00) {
                        com0_send('\n');
                        com0_send('\t');
                    }

                break;

                case '\b':
                    continue;
                break;
                default:

                    com0_send(buffer[i]);
                break;
            }

        }
        else {
            i++;

            switch (buffer[i])
            {
                case '%': 
                    com0_send((char)value);
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, int);
                        com0_send((char)value);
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
                    for(int j = 0; buf[j] != 0x00; j++) {
                        com0_send(buf[j]);
                    }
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
                    for(int j = 0; string[j] != 0x00; j++) {
                        com0_send(string[j]);
                    }

                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    while(str[0] != 0x00) {
                        com0_send(str[0]);
                        str++;
                    }
                    break;

                default:
                    com0_send(buffer[i]);
                    break;
            }
        }
    }
    com0_send('\n');

    __builtin_va_end(args);
    if(ints)
        sti();
}