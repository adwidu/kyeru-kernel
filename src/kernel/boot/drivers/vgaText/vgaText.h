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

#ifndef BOOT_VGA_TEXT_H
#define BOOT_VGA_TEXT_H


typedef enum SCREEN_COLOR_BACKGROUND {
    SCR_CB_BLACK = 0x00,
    SCR_CB_BLUE = 0x10,
    SCR_CB_GREEN = 0x20,
    SCR_CB_CYAN = 0x30,
    SCR_CB_RED = 0x40,
    SCR_CB_MAGENTA = 0x50,
    SCR_CB_BROWN = 0x60,
    SCR_CB_WHITE = 0x70,
    SCR_CB_GRAY = 0x80,
    SCR_CB_LBLUE = 0x90,
    SCR_CB_LGREEN = 0xA0,
    SCR_CB_LCYAN = 0xB0,
    SCR_CB_LRED = 0xC0,
    SCR_CB_LMAGENTA = 0xD0,
    SCR_CB_YELLOW = 0xE0,
    SCR_CB_BWHITE = 0xF0
} SCREEN_COLOR_BACKGROUND;
typedef enum SCREEN_COLOR_FOREGROUND {
    SCR_CF_BLACK = 0x00,
    SCR_CF_BLUE = 0x01,
    SCR_CF_GREEN = 0x02,
    SCR_CF_CYAN = 0x03,
    SCR_CF_RED = 0x04,
    SCR_CF_MAGENTA = 0x05,
    SCR_CF_BROWN = 0x06,
    SCR_CF_WHITE = 0x07,
    SCR_CF_GRAY = 0x08,
    SCR_CF_LBLUE = 0x09,
    SCR_CF_LGREEN = 0x0A,
    SCR_CF_LCYAN = 0x0B,
    SCR_CF_LRED = 0x0C,
    SCR_CF_LMAGENTA = 0x0D,
    SCR_CF_YELLOW = 0x0E,
    SCR_CF_BWHITE = 0x0F
}SCREEN_COLOR_FOREGROUND;

#define MAX_ROWS 25
#define MAX_COLUMNS 80


void b_sc_print_string_at_cursor(char*);
void b_sc_print_char_at_cursor(char);
void b_sc_print_hex_at_cursor(uint32_t);
void b_sc_print_int_at_cursor(uint32_t);

void b_sc_clear(void);
void b_sc_set_print_logger(char*);
void b_sc_kprintf(const char * buffer, ...);
void b_hand_to_tty();
#endif