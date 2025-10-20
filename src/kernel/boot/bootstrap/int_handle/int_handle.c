#include <kernel/boot/bootstrap/cpuio.h>
#include <kernel/boot/boot_drivers/vga_text/vga_text.h>
#include <kernel/boot/bootstrap/int_handle/int_handle.h>

void b_interrupt_handler(struct interrupt_data data) {
    switch (data.interrupt_number)
    {
        // SysHwClock
        case 0x20:
            PICACK
        break;

        // PS2_KB
        case 0x21:
            PICACK

        break;

        
        // Internal PIC interrupt 0x02 (Never Raised)
        case 0x22: 
            PICACK
        break;

        // COM 2
        case 0x23:
            PICACK
        break; 
        
        // COM 1
        case 0x24:
            PICACK
        break; 
        
        // LPT2
        case 0x25:
            PICACK
        break; 

        // Floppy disk
        case 0x26:
            PICACK
        break;

        // LPT1 (Unreliable)
        case 0x27:
            PICACK
        break;

        // CMOS rt-clock
        case 0x28: 
            PICACK
        break;
        
        // PERIFERIALS
        case 0x29: 
            PICACK
        break;

        // PERIFERIALS2
        case 0x2A: 
            PICACK
        break;

        // PERIFERIALS3
        case 0x2B: 
            PICACK
        break;

        // PS2 MOUSE
        case 0x2C: 
            PICACK
        break;

        // CO PROCESSOR
        case 0x2D: 
            PICACK
        break;

        // ATA BUS
        case 0x2E:
            PICACK
        break;

        // ATA BUS 2
        case 0x2F:
            PICACK
        break;

        case 0x30:
            break;

        case 0x31:
            break;
        case 0x32:
            break;
        case 0x33:
        break;
        case 0x34:
        break;
        case 0x35:
        break;
        case 0x40:
            
        break;
        default:
            break;
    }
    return;
}
void b_error_handler(struct exception_data data) {

    __asm__ volatile("cli");
    __asm__ volatile("sti");
    b_sc_print_string("PREKERNEL EXECUTION EXCEPTION OCCURED: CODE           INTERRUPT ", 0, 0, SCR_CB_BLACK, SCR_CF_RED);

    b_sc_print_hex(data.error_code, 24,0,SCR_CB_BLACK, SCR_CF_RED);
    b_sc_print_hex(data.interrupt_number, 44,0,SCR_CB_BLACK, SCR_CF_RED);
    
    while (1);
    
}