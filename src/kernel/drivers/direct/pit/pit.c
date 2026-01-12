#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/cpuio.h>
#define Channel0Port 0x40
#define CommandPort  0x43
#define divisor (0x0A00)
void pit_init(){ 
    
    
    outb(0x43, 0x36);      // channel 0, lobyte/hibyte, square wave
    outb(0x40, divisor & 0xFF);
    outb(0x40, divisor >> 8);

}