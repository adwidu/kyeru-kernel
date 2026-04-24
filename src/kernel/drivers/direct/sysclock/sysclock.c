#include <kernel/drivers/direct/sysclock/sysclock.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/core/int_handle/int_handle.h>
#include <kernel/core/mem/kstdmem.h>
#include <kernel/cpuio.h>

#define NMI_MASK 1<<7
system_date_t* sysclock;
char* time_string;
void sysclock_init() {


    sysclock = kmalloc(sizeof(system_date_t) + 0x21);
    time_string = (void*)sysclock + sizeof(system_date_t);
    time_string = "dd/MM/yyyy hh:mm:ss";

    // Init thingy
    outb(0x70, 0x8B);
    unsigned char prev = CMOS_read();
    
    outb(0x70, 0x8B);
    outb(0x71, prev | 0x40);
    
    outb(0x70, 0x0C);
    inb(0x71);	
    // Set 1 hz rate

    outb(0x70, 0x8A);		// set index to register A, disable NMI
    prev=inb(0x71);	// get initial value of register A
    outb(0x70, 0x8A);		// reset index to A
    outb(0x71, (prev & 0xF0) | 0x0F); //write only our rate to A. Note, rate is the bottom 4 bits.


    int_hook_call(0x28, &read_CMOS_time);
}

size_t read_CMOS_time(void* irqDat) {

    CMOS_select(0x0A);
    while(CMOS_read() & 0x80) {
        CMOS_select(0x0A);
    }



    sysclock->flags = 0;

    CMOS_select(0x0B);  
    sysclock->flags = CMOS_read();
    CMOS_select(0x00);
    sysclock->second = CMOS_read();
    CMOS_select(0x02);
    sysclock->minute = CMOS_read();
    CMOS_select(0x04);
    sysclock->hour = CMOS_read();
    if(!(sysclock->flags & SYSCLOCK_24H_MODE)) {
        _Bool isPM = sysclock->hour & 0x80;
        sysclock->hour & 0b01111111;
        if(sysclock->hour == 12) {
            sysclock->hour = 0;
        }
        sysclock->hour = sysclock->hour + isPM * 12;
    }
    CMOS_select(0x07);
    sysclock->day = CMOS_read();
    CMOS_select(0x08);
    sysclock->month = CMOS_read();
    CMOS_select(0x09);
    sysclock->year = CMOS_read();
    CMOS_select(0x32);
    sysclock->century = CMOS_read();


    if(!(sysclock->flags & SYSCLOCK_BINARY_MODE)) {
        uint8_t* dat = (uint8_t*)sysclock;
        for(int i = 0; i < sizeof(system_date_t) - 1; i++) {
            dat[i] = BCD_to_bin(dat[i]);
        }
    }

    
    sysclock->weekday = (sysclock->day + 13*(sysclock->month + 1)/5 + sysclock->year + sysclock->year/4 + sysclock->century/4 + 5*sysclock->century) % 7;
    
    // Reenable IRQ 8
    outb(0x70, 0x0C);	// select register C
    inb(0x71);	// read and throw away
    return 0;
}


void CMOS_select(uint8_t reg) {
    outb(0x70, NMI_MASK | reg & 0b01111111);
    io_wait();
}
void CMOS_write(uint8_t val) {
    outb(0x71, val);
    io_wait();
}
uint8_t CMOS_read() {
    uint32_t val = inb(0x71);
    io_wait();
    return val;
}
uint32_t BCD_to_bin(uint32_t val) {
    return ((val / 16) * 10 + (val % 16));
}

void int_as_str(uint8_t toPrint, char* buffer) {
    buffer[0] = 0x00;
    buffer[1] = 0x00;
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
    if(buffer[1] == 0x00) {
        buffer[1] = buffer[0];
        buffer[0] = '0';
    }
    
}
system_date_t* get_sysclock() {
    return sysclock;
}
