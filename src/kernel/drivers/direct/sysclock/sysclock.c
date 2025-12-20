#include <kernel/drivers/direct/sysclock/sysclock.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/descriptor_tables/int_handle/int_handle.h>
#include <kernel/cpuio.h>
#include <kernel/mem/kstdmem.h>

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

void read_CMOS_time(void* irqContext, void* irqDat) {
    bool UpdateInProgress = false;
    CMOS_select(0x0A);
    if(CMOS_read() & 0x80) {
        UpdateInProgress = true;
    }
    while(UpdateInProgress) {
        CMOS_select(0x0A);
        UpdateInProgress = CMOS_read() & 0x80;
    }



    sysclock->flags = 0;
    CMOS_select(0x0B);  
    sysclock->flags = CMOS_read();
    if(sysclock->flags & SYSCLOCK_BINARY_MODE) {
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
    }
    else {  
        CMOS_select(0x00);
        sysclock->second = BCD_to_bin(CMOS_read());
        CMOS_select(0x02);
        sysclock->minute = BCD_to_bin(CMOS_read());
        CMOS_select(0x04);
        sysclock->hour = CMOS_read();
        if(!(sysclock->flags & SYSCLOCK_24H_MODE)) {
            _Bool isPM = sysclock->hour & 0x80;
            sysclock->hour & 0b01111111;
            sysclock->hour = BCD_to_bin(sysclock->hour);               
            if(sysclock->hour == 12) {
                sysclock->hour = 0;
            }
            sysclock->hour = sysclock->hour + (isPM * 12);
        }
        else sysclock->hour = BCD_to_bin(sysclock->hour);               

        CMOS_select(0x07);
        sysclock->day = BCD_to_bin(CMOS_read());
        CMOS_select(0x08);
        sysclock->month = BCD_to_bin(CMOS_read());
        CMOS_select(0x09);
        sysclock->year = BCD_to_bin(CMOS_read());
        CMOS_select(0x32);
        sysclock->century = BCD_to_bin(CMOS_read());
    }
    
    sysclock->weekday = (sysclock->day + 13*(sysclock->month + 1)/5 + sysclock->year + sysclock->year/4 + sysclock->century/4 + 5*sysclock->century) % 7;
    
    // Reenable IRQ 8
    outb(0x70, 0x0C);	// select register C
    inb(0x71);	// read and throw away
}


void CMOS_select(unsigned char reg) {
    outb(0x70, NMI_MASK | reg & 0b01111111);
    io_wait();
}
void CMOS_write(unsigned char val) {
    outb(0x71, val);
    io_wait();
}
unsigned char CMOS_read() {
    char val = inb(0x71);
    io_wait();
    return val;
}
unsigned int BCD_to_bin(unsigned int val) {
    return ((val / 16) * 10 + (val % 16));
}

void int_as_str(unsigned char toPrint, char* buffer) {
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

char* sysclock_get_string() {
    char* temp = "00";
    int_as_str(sysclock->day,temp);
    time_string[0] = temp[0];
    time_string[1] = temp[1];

    temp = "00";
    int_as_str(sysclock->month,temp);
    time_string[3] = temp[0];
    time_string[4] = temp[1];

    temp = "00";
    int_as_str(sysclock->century,temp);
    time_string[6] = temp[0];
    time_string[7] = temp[1];

    temp = "00";
    int_as_str(sysclock->year,temp);
    time_string[8] = temp[0];
    time_string[9] = temp[1];
    
    temp = "00";
    int_as_str(sysclock->hour,temp);
    time_string[11] = temp[0];
    time_string[12] = temp[1];

    
    temp = "00";
    int_as_str(sysclock->minute,temp);
    time_string[14] = temp[0];
    time_string[15] = temp[1];

    temp = "00";
    int_as_str(sysclock->second,temp);
    time_string[17] = temp[0];
    time_string[18] = temp[1];
    time_string[19] = 0x00;

    return time_string;


}
system_date_t* get_sysclock() {
    return sysclock;
}