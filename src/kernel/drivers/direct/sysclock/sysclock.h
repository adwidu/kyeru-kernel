#ifndef SYSCLOCK_H
#define SYSCLOCK_H

#define SYSCLOCK_24H_MODE 0x02
#define SYSCLOCK_BINARY_MODE 0x04

void sysclock_init();

void cmos_select(uint8_t reg);
uint8_t cmos_read();
void cmos_select(uint8_t reg);

uint32_t bcd_to_bin(uint32_t val);

size_t read_cmos_time(void*);

typedef struct system_date {
    uint8_t second;
    uint8_t minute;
    uint8_t hour;
    uint8_t day;
    uint8_t weekday;  
    uint8_t month;
    uint8_t year;
    uint8_t century;
    uint8_t flags;
} system_date_t;
system_date_t* get_sysclock();

#endif