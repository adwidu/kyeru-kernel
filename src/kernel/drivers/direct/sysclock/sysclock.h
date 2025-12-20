#ifndef SYSCLOCK_H
#define SYSCLOCK_H

#define SYSCLOCK_24H_MODE 0x02
#define SYSCLOCK_BINARY_MODE 0x04

void sysclock_init();

void CMOS_select(unsigned char reg);
unsigned char CMOS_read();
void CMOS_select(unsigned char reg);

unsigned int BCD_to_bin(unsigned int val);

void read_CMOS_time(void*,void*);
char* sysclock_get_string();
typedef struct system_date {
    unsigned char second;
    unsigned char minute;
    unsigned char hour;
    unsigned char day;
    unsigned char weekday;  
    unsigned char month;
    unsigned char year;
    unsigned char century;
    unsigned char flags;
} system_date_t;
system_date_t* get_sysclock();

#endif