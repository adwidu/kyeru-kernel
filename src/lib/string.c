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


#include <lib/string.h>
#include <kernel/core/mm/kHeap/kHeap.h>

int memcmp(const uint8_t* block1, const uint8_t* block2, size_t compareSize) {
	
    for(size_t i = 0; i < compareSize; i++) {
        if(block1[i] != block2[i])
            return (int)block1[i] - (int)block2[i];
    }

    return 0;
}
void memset(void* block, uint8_t value, size_t size) {
	uint8_t* ptr = (uint8_t*)block;
	for(size_t i = 0; i < size; i++) {
		ptr[i] = value;
	}
}


void memcpy(void* dest, const void* src, size_t blkSize) {
    uint8_t* d = (uint8_t*)dest;
    const uint8_t* s = (const uint8_t*)src;

    for (size_t i = 0; i < blkSize; i++) {
        d[i] = s[i];
    }
}
size_t strlen(const char* string) {
	size_t len = 0;
	while(*string != 0x00) {
		len++;
		string++;
	}
	return len;
}
char* strcpy(char* dest, const char* origin) {
	size_t len = strlen(origin);

	memcpy((void*)dest,(void*)origin,len+1);
	return dest;
}
int strcmp(const char* str1, const char* str2) {
    while(*str1 && *str1 == *str2) {
        str1++;
        str2++;
    }

    return (uint8_t)*str1 - (uint8_t)*str2;
}


// Helper for strtok_r
bool is_delimiter(char c, const char* delimiters) {
    for(size_t i = 0; delimiters[i] != '\0'; i++) {
        if(c == delimiters[i])
            return true;
    }

    return false;
}

char* strtok_r(char* str, const char* delimiters, char** savePtr) {
	if(str == nullptr)
		str = *savePtr;
    
	if (str == NULL || *str == '\0') {
		*savePtr = NULL;
        return NULL;
    }

	while(is_delimiter(*str,delimiters)) {
		str++;
	}

    if (*str == '\0') {
		*savePtr = NULL;

        return NULL;
    }
	size_t len = strlen(str);
	for(size_t i = 0; i < len; i++) {
		if(is_delimiter(str[i],delimiters)) {
			str[i] = 0x00;
			*savePtr = str+i+1;
			return str;
		}
	}
	*savePtr = NULL;
	return str;

}

char* strtok(char* str, const char* delimiters) {
	static char* lastStr;
	return strtok_r(str,delimiters,&lastStr);
}

char* kstrdup(const char* original) {
    size_t len = strlen(original) + 1;

    char* ptr = kmalloc(len);
    if(ptr == NULL)
        return NULL;

    memcpy(ptr, original, len);

    return ptr;
}