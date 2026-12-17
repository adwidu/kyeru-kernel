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

/*

THIS IS OLD, UNOPTIMIZED CODE THAT SHOULD JUST WORK
DOESNT REALLY MATTER IF ITS OPTIMIZED, THE USE OF THIS DRIVER IS SHORT LIVED. 
USED ONLY FOR DEBUGGING

This driver is a very very stripped down version of the one that
was made before paging was enabled in the main kernel. Which was already horrible on its own

Its not meant to be used normally, just basic text and number IO. Nothing more

This is just basic code that shouldnt be touched unless theres a very specific case where we need to
adjust the boot level code. At the moment of writing this i cant think of such case
*/


#include <kernel/boot/drivers/vgaText/vgaText.h>
#include <kernel/boot/drivers/com0/com0.h>
#include <kernel/boot/cpuio.h>

#define SCR_CTRL 0x3D4
#define SCR_DATA 0x3D5

// Default on x86, needs paging to be changed, this is before paging.
#define SCR_ADDR (unsigned char*)0x000B8000

char* bLogger = nullptr;
bool bScreenInUse = 0;
uint16_t bCurPos = 0;

void b_hand_to_tty() {
    bScreenInUse = true;
}
// print a character at the current cursor position with given background and foreground colors
void b_sc_print_char_at_cursor(char toPrint) {
    uint32_t position = bCurPos;
    
    // Calculate attribute byte of the raw data on the screen
    uint16_t* scPointer = (uint16_t*)SCR_ADDR;

    // Calculate raw byte to send to the screen
    unsigned short dat = 0x0700 | toPrint;

    // Special cases 
    switch (toPrint)
    {
        // New line
        case '\n':
            position = position+(MAX_COLUMNS - position%MAX_COLUMNS) - 1;
            b_com0_send(toPrint);
        break;

        // Backspace
        case '\b':
            if(position==0) break;
            scPointer[position-1] = 0x0720;
            position-=2;
        break;

        // Tab
        case '\t': 
            scPointer[position] = 0x0720;
            scPointer[position+1] = 0x0720;
            position++;
        break;

        // Normal chars
        default:
            if(!bScreenInUse)
                scPointer[position] = dat;

            b_com0_send(toPrint);

        break;
    }


    // Set cursor on screen
    bCurPos = ++position;
    
    b_outb(SCR_CTRL, 14);
    b_outb(SCR_DATA, ((position>>8) & 0x00FF));
    b_outb(SCR_CTRL, 15);
    b_outb(SCR_DATA, (position & 0x00FF));

    return;
}

// Print a 32bit long hexadecimal word on the screen, for debugging
void b_sc_print_hex_at_cursor(uint32_t toPrint) {
    char* bTable = "0123456789ABCDEF";
    char buf[9];
    buf[0] = *(((toPrint >> 28) & 0x0F) + bTable);     
    buf[1] = *(((toPrint >> 24) & 0x0F) + bTable);     
    buf[2] = *(((toPrint >> 20) & 0x0F) + bTable);     
    buf[3] = *(((toPrint >> 16) & 0x0F) + bTable);     
    buf[4] = *(((toPrint >> 12) & 0x0F) + bTable);     
    buf[5] = *(((toPrint >> 8) & 0x0F) + bTable);     
    buf[6] = *(((toPrint >> 4) & 0x0F) + bTable);     
    buf[7] = *((toPrint & 0x0F) + bTable);     
    buf[8] = 0x00;
    b_sc_print_string_at_cursor(buf);
    
}

// Print a base 10 number on the screen, for debugging
void b_sc_print_int_at_cursor(uint32_t toPrint) {
    char buffer[12] = {0};
    int index =0;
    do {
        buffer[index++] = (toPrint % 10) + '0';
        toPrint /= 10;
    } while (toPrint > 0);

    for (int i = 0; i < index / 2; i++) {
        char temp = buffer[i];
        buffer[i] = buffer[index - 1 - i];
        buffer[index - 1 - i] = temp;
    }
    b_sc_print_string_at_cursor(buffer);
}

// Print a string on the screen
void b_sc_print_string_at_cursor(char* string) {
    uint32_t position = bCurPos;
    
    uint16_t* scPointer = (uint16_t*)SCR_ADDR;
    int i = 0;

    while(string[i] != 0x0) {
        uint16_t dat = 0x0700 | string[i];
        b_com0_send(string[i]);
        if(bScreenInUse) {
            i++;
            continue;
        }

        if(string[i] != '\n') {
            scPointer[position+i] = dat;
            i++;
        }
        else {
            position = position+(MAX_COLUMNS - position%MAX_COLUMNS);
            i++;
        }
    }
    position = position+i;

    // Set cursor position without calling sc_set_cursor_pos
    bCurPos = position;
    b_outb(SCR_CTRL, 14);
    b_outb(SCR_DATA, ((position>>8) & 0x00FF));
    b_outb(SCR_CTRL, 15);
    b_outb(SCR_DATA, (position & 0x00FF));
}

// Clear the screen
void b_sc_clear(void) {
    uint16_t* scPointer = (uint16_t*)SCR_ADDR;
    uint16_t dat = 0x0F20;

    for(int i = 0; i < MAX_COLUMNS * MAX_ROWS; i++) {
        scPointer[i] = dat;
    }

    bCurPos = 0;
    b_outb(SCR_CTRL, 14);
    b_outb(SCR_DATA, ((bCurPos >>8) & 0x00FF));
    b_outb(SCR_CTRL, 15);
    b_outb(SCR_DATA, (bCurPos  & 0x00FF));
}

void b_sc_set_print_logger(char* logger) {
    bLogger = logger;
}
// Standard kernel level printf
void b_sc_kprintf(const char* buffer, ...) {
    #ifndef DEBUG
    return;
    #endif
    __builtin_va_list args;   
    __builtin_va_start(args, buffer);
    b_sc_print_char_at_cursor('[');
    b_sc_print_string_at_cursor(bLogger);
    b_sc_print_char_at_cursor(']');
    b_sc_print_char_at_cursor(' ');
    
    if(buffer == 0x00) {
        return;
    }
    for(int i = 0; buffer[i] != 0x0; i++) {
        void* value = 0x00;
        if(buffer[i] != '%')
            b_sc_print_char_at_cursor(buffer[i]);
        else {
            i++;
            switch (buffer[i])
            {
                case '%': 
                    b_sc_print_char_at_cursor('%');
                    break;
                
                case 'c': 
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    b_sc_print_char_at_cursor((char)value);
                    break;
                
                case 'i': case 'd': case 'u':
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    b_sc_print_int_at_cursor((uint32_t)value);
                    break;
                case 'x': 
                    value = (void*)__builtin_va_arg(args, uint32_t);
                    b_sc_print_hex_at_cursor((uint32_t)value);

                    break;
                
                case 's': 
                    char* str = (void*)__builtin_va_arg(args, char*);
                    b_sc_print_string_at_cursor(str);
                    break;

                default:
                    b_sc_print_char_at_cursor(buffer[i]);
                    break;
            }
        }
    }
    b_sc_print_char_at_cursor('\n');
    uint32_t position = bCurPos;
    if(position+1 >= MAX_ROWS * MAX_COLUMNS) {

        // Scroll the screen down
        for (int y = 0; y < MAX_ROWS-1; y++) {
            for (int x = 0; x < MAX_COLUMNS; x++) {

                // Copy over the data to the column on top
                ((uint16_t*)SCR_ADDR)[y*MAX_COLUMNS + x] = ((uint16_t*)SCR_ADDR)[(y+1)*MAX_COLUMNS + x];

            }
        }

        // White out the last column
        for(int j = 0; j < MAX_COLUMNS-1; j++) {
            ((uint16_t*)SCR_ADDR)[MAX_COLUMNS * (MAX_ROWS-1) + j] = 0x0720;
        }
        // Tell the screen where to put the cursor
        bCurPos = MAX_COLUMNS * (MAX_ROWS-1);
        b_outb(SCR_CTRL, 14);
        b_outb(SCR_DATA, ((bCurPos >>8) & 0x00FF));
        b_outb(SCR_CTRL, 15);
        b_outb(SCR_DATA, (bCurPos  & 0x00FF));

        position = MAX_COLUMNS * (MAX_ROWS-1);
    }

}