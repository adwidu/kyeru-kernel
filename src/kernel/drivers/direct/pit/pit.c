#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/cpuio.h>
#define Channel0Port 0x40
#define CommandPort  0x43
void pit_init(uint16_t divisor){ 
    if(divisor == 0x0000)
        divisor = 0x0F00;

    
    outb(CommandPort, 0x36);      // channel 0, lobyte/hibyte, square wave
    outb(Channel0Port, divisor & 0xFF);
    outb(Channel0Port, divisor >> 8);

}