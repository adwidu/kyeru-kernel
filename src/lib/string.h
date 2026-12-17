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


#ifndef LIBSTRING_H
#define LIBSTRING_H

int memcmp(const uint8_t*, const uint8_t*, size_t);
void memset(void*, uint8_t, size_t);
void memcpy(void*, const void*, size_t);


size_t strlen(const char*);
char* strcpy(char*, const char*);
int strcmp(const char*, const char*);
int strcmp(const char*, const char*);
char* strtok(char*, const char*);
char* strtok_r(char*, const char*, char**);
char* kstrdup(const char*);
#endif