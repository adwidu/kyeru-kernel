//#include <kernel/mem/mem.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

void free_id_pages(void) {/*

    kprintf("Freeing identity pages... ");
    sc_poll_tty_buf();

    uint32_t index = (uint32_t)kernel_physical_start;
    while(true) {
        free_page(index, false);
        invlpg(index);
        
        index += 0x1000;

        if(index != (((uint32_t)kernel_physical_end + 0x1000) & 0xFFFFF000))
            break;
    }

    kprintf("Done\n");
    sc_poll_tty_buf();*/
}
