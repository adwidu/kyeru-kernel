#include <kernel/drivers/direct/ps2/ps2_ms/ps2_ms.h>
#include <kernel/cpuio.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#define MOUSE_PORT 0x60
#define MOUSE_COMMAND_PORT 0x64

#define MOUSE_ENABLE 0xA8

#define MOUSE_RESET 0xFF
#define GET_MOUSE_ID 0xF2
#define SET_SAMPLE_RATE 0xF3
#define GET_COMPAQ_STATUS 0x20
#define SET_COMPAQ_STATUS 0x60
#define ENABLE_MOUSE_PACK_STREAM 0xF4
#define USE_DEFAULTS 0xF6

#define COMPAQ_STATUS_ENABLE_MOUSE_IRQ 0x02
#define COMPAQ_STATUS_DISABLE_MOUSE_CLOCK 0x20

#define MOUSE_ACK 0xFA

unsigned char mouse_id = 0;
unsigned char waitingfor = 0;

MOUSE_DATA_t _mouse_data = {0};
enum {
    WAIT_DONT = 0b00000000,
    WAIT_POLL = 0b00000001,
    WAIT_RETURN = 0b00000010,
    WAIT_ACK = 0b00000011,
    WAIT_DEBUG = 0xFF,
};



void ps2ms_init() {
     // Enable ps2ms
    outb(MOUSE_COMMAND_PORT, MOUSE_ENABLE);
    outb(MOUSE_COMMAND_PORT, 0xD4);
    outb(MOUSE_PORT, 0xF4);

    ps2ms_wait_for_ack();

    // Enable mouse interrupts
    outb(MOUSE_COMMAND_PORT,GET_COMPAQ_STATUS);
    unsigned char status = inb(MOUSE_COMMAND_PORT);    
    status |= COMPAQ_STATUS_ENABLE_MOUSE_IRQ; // Magic numbers
    status &= ~COMPAQ_STATUS_DISABLE_MOUSE_CLOCK; 

    outb(MOUSE_COMMAND_PORT, SET_COMPAQ_STATUS);
    outb(MOUSE_PORT, status);

    ps2ms_wait_for_ack();
    ps2ms_setup();
    
}
void ps2ms_setup() {

    outb(MOUSE_COMMAND_PORT, 0xEB); // Check if mouse is present
    for(int i = 0; i < 100; i++) {
        io_wait();
    }
    if(inb(MOUSE_PORT) != MOUSE_ACK) {
        return;
    }
    else{ 
        ps2ms_read(MOUSE_PORT);
        ps2ms_read(MOUSE_PORT);
        ps2ms_read(MOUSE_PORT);
        ps2ms_read(MOUSE_PORT);
        ps2ms_read(MOUSE_PORT);
        ps2ms_read(MOUSE_PORT);
    }


    // Reset the mouse and dont expect an ACK but a SELF TEST PASS (0xAA)
    waitingfor = WAIT_POLL;
    ps2ms_write(0xD4);
    ps2ms_write_data(MOUSE_RESET);  
    
    // Wait for the mouse to respond with 0xAA  
    while(1) {
        
        waitingfor = WAIT_POLL;
        unsigned char data = inb(MOUSE_PORT);

        if(data == 0xAA) {
            break;
        }
    }

    ps2ms_write_data(USE_DEFAULTS);  

    waitingfor = WAIT_POLL;
    ps2ms_send_command(GET_MOUSE_ID);
    mouse_id = ps2ms_read(MOUSE_PORT);

    if(mouse_id == 0x00) {
        
        ps2ms_send_command_arg_IRQACK(SET_SAMPLE_RATE, 200);
        ps2ms_send_command_arg_IRQACK(SET_SAMPLE_RATE, 100);
        ps2ms_send_command_arg_IRQACK(SET_SAMPLE_RATE, 80);
        ps2ms_send_command_IRQACK(GET_MOUSE_ID);
        mouse_id = ps2ms_read(MOUSE_PORT);
    }


    if(mouse_id == 0x03) {
        mouse_id = 0x01;
        
        ps2ms_send_command_arg_IRQACK(SET_SAMPLE_RATE, 200);
        ps2ms_send_command_arg_IRQACK(SET_SAMPLE_RATE, 200);
        ps2ms_send_command_arg_IRQACK(SET_SAMPLE_RATE, 80);
    }
    ps2ms_send_command_IRQACK(GET_MOUSE_ID);
    mouse_id = ps2ms_read(MOUSE_PORT);
            
    if(mouse_id == 0x04) {
        mouse_id = 0x02;
    }
    ps2ms_send_command_IRQACK(ENABLE_MOUSE_PACK_STREAM); // Enable mouse packet streaming

}
void ps2ms_IRQ_handler() {
    unsigned int data = 0x00;

    switch(waitingfor) {
        case WAIT_DONT:
            MOUSE_PACKET_t packet;
            __asm__ volatile ("cli");
            // Read the data from the mouse 
            packet.MOUSE_PACKET_BYTE1.BYTE1 = ps2ms_read(MOUSE_PORT);
            packet.mouse_movement_x = ps2ms_read(MOUSE_PORT);
            packet.mouse_movement_y = ps2ms_read(MOUSE_PORT);
            if(mouse_id != 0x00)
                packet.MOUSE_PACKET_BYTE4.WHEEL = ps2ms_read(MOUSE_PORT);

            // Fill mouse data structure
            _mouse_data.mouse_buttons = packet.MOUSE_PACKET_BYTE1.DATA.LEFT_BUTTON << 2 | 
                                        packet.MOUSE_PACKET_BYTE1.DATA.RIGHT_BUTTON << 1 | 
                                        packet.MOUSE_PACKET_BYTE1.DATA.MIDDLE_BUTTON;
            _mouse_data.mouse_movement_x = packet.mouse_movement_x | 0xFFFFFF00;
            _mouse_data.mouse_movement_y = packet.mouse_movement_y | 0xFFFFFF00;
            if(mouse_id == 0x03)
                _mouse_data.mouse_movement_wheel = packet.MOUSE_PACKET_BYTE4.WHEEL;
            if(mouse_id == 0x04){ 
                _mouse_data.mouse_movement_wheel = packet.MOUSE_PACKET_BYTE4.DATA.WHEEL_MOVEMENT;            

                _mouse_data.mouse_buttons = _mouse_data.mouse_buttons | 
                                        packet.MOUSE_PACKET_BYTE4.DATA.FIFTH_BUTTON << 7 | 
                                        packet.MOUSE_PACKET_BYTE4.DATA.FOURTH_BUTTON << 6;
            }
            __asm__ volatile ("sti");
            break;

        case WAIT_POLL:
            waitingfor = WAIT_DONT;
            break;
        case WAIT_DEBUG:
        
            data = ps2ms_read(MOUSE_PORT);
            sc_print_string("Mouse Data: 0x", 0, 24, SCR_CB_BLACK, SCR_CF_BWHITE);  // Additional debug print
            sc_print_hex(data, 14, 24,SCR_CB_BLACK, SCR_CF_BWHITE);  // Print the actual byte
            break;
        case WAIT_RETURN: 
            data = ps2ms_read(MOUSE_PORT);
            waitingfor = data;
            break;
        case WAIT_ACK:
            data = ps2ms_read(MOUSE_PORT);
            if(data == MOUSE_ACK) {
                waitingfor = WAIT_DONT;
            }
            else {
                waitingfor = WAIT_ACK;
            }
            break;
    }
}
unsigned int ps2ms_SIR_handler(unsigned int data ) {
    
    // if program wants mouse data 
    switch(data) {
    case 0xFF00FF00:
        return (unsigned int)&_mouse_data;
    case 0xFF00FF01:
        _mouse_data.mouse_buttons = 0;
        _mouse_data.mouse_movement_x = 0;
        _mouse_data.mouse_movement_y = 0;
        _mouse_data.mouse_movement_wheel = 0;
    break;
    }
}

void ps2ms_wait_for_ack() {
    // Wait for the mouse to send the ACK byte (0xFA)
    while(1) {
        unsigned char ack = inb(MOUSE_PORT);
        io_wait();
        if(ack == MOUSE_ACK) {
            break;
        }
    }
}

void ps2ms_write(unsigned char data) {
    // Wait for the mouse to be ready
    while (inb(MOUSE_COMMAND_PORT) & 0x02);
    
    // Send the data to the mouse
    outb(MOUSE_COMMAND_PORT, data);
}
void ps2ms_write_data(unsigned char data) {
    // Wait for the mouse to be ready
    while (inb(MOUSE_COMMAND_PORT) & 0x02);
    
    outb(MOUSE_PORT, data);
}


void ps2ms_send_command(unsigned char command) {
    ps2ms_write(0xD4);
    ps2ms_write_data(command);
    ps2ms_wait_for_ack();
}
void ps2ms_send_command_IRQACK(unsigned char command) {
    ps2ms_write(0xD4);
    waitingfor = WAIT_ACK;
    ps2ms_write_data(command);
    while(waitingfor == MOUSE_ACK) {
        waitingfor = ps2ms_read(MOUSE_PORT) == MOUSE_ACK ? WAIT_DONT : MOUSE_ACK;
    }
}


void ps2ms_send_command_arg(unsigned char command, unsigned char data) {
    ps2ms_write(0xD4);
    ps2ms_write_data(command);
    ps2ms_wait_for_ack();
    ps2ms_write_data(data);
    ps2ms_wait_for_ack();

}
void ps2ms_send_command_arg_IRQACK(unsigned char command, unsigned char data) {
    ps2ms_write(0xD4);
    ps2ms_write_data(command);
    ps2ms_wait_for_ack();
    waitingfor = WAIT_ACK;
    ps2ms_write_data(data);
    while(waitingfor == MOUSE_ACK) {
        waitingfor = ps2ms_read(MOUSE_PORT) == MOUSE_ACK ? WAIT_DONT : MOUSE_ACK;
    }
}

unsigned char ps2ms_read(unsigned char port) {
    // Wait for the mouse to be ready
    unsigned char command = inb(MOUSE_COMMAND_PORT);
    command &= 0x01;
    command &= 0x20;

    while (command == 0x21) {
        io_wait();
        unsigned char command = inb(MOUSE_COMMAND_PORT);
        command &= 0x01;
        command &= 0x20;
    };
    
    // Read the data from the mouse
    return inb(port);
}
