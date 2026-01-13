#ifndef SYSCLOCK_H
#define SYSCLOCK_H

#define SYSCLOCK_24H_MODE 0x02
#define SYSCLOCK_BINARY_MODE 0x04

void sysclock_init();

void CMOS_select(uint8_t reg);
uint8_t CMOS_read();
void CMOS_select(uint8_t reg);

uint32_t BCD_to_bin(uint32_t val);

size_t read_CMOS_time(void*);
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