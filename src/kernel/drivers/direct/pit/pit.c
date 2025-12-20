#include <kernel/drivers/direct/pit/pit.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>
#include <kernel/cpuio.h>
#define Channel0Port 0x40
#define CommandPort  0x43
void pit_init(){ 
    outb(CommandPort, 0x36);
    io_wait();    
    outb(Channel0Port, 0x04);
    io_wait();    
    outb(Channel0Port, 0x00);
    
}