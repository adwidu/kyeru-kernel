#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/cpuio.h>
#define Channel0Port 0x40
#define CommandPort  0x43
#define divisor (0x0F00)
void pit_init(){ 
    
    
    outb(CommandPort, 0x36);      // channel 0, lobyte/hibyte, square wave
    outb(Channel0Port, divisor & 0xFF);
    outb(Channel0Port, divisor >> 8);

}