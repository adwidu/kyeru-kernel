#ifndef PS2_MOUSE_H
#define PS2_MOUSE_H
typedef union {
    unsigned char BYTE1;
    struct { 
        unsigned char LEFT_BUTTON : 1;
        unsigned char RIGHT_BUTTON : 1;
        unsigned char MIDDLE_BUTTON : 1;
        unsigned char RESERVED : 1;
        unsigned char XISNEGATIVE : 1;
        unsigned char YISNEGATIVE : 1;
        unsigned char XOVERFLOW: 1;
        unsigned char YOVERFLOW: 1;
    } DATA;
}__attribute((packed)) MOUSE_PACKET_BYTE1_t;
typedef union {
    unsigned char WHEEL;
    struct { 
        unsigned char WHEEL_MOVEMENT : 4;
        unsigned char FOURTH_BUTTON : 1;
        unsigned char FIFTH_BUTTON: 1;
        unsigned char IGNORE: 2;
    } DATA;
}__attribute((packed)) MOUSE_PACKET_BYTE4_t;

typedef struct MOUSE_PACKET {
    MOUSE_PACKET_BYTE1_t MOUSE_PACKET_BYTE1;
    unsigned char mouse_movement_x;
    unsigned char mouse_movement_y;
    MOUSE_PACKET_BYTE4_t MOUSE_PACKET_BYTE4;
} MOUSE_PACKET_t;

typedef struct MOUSE_DATA {
    unsigned char mouse_buttons;
    int mouse_movement_x;
    int mouse_movement_y;
    char mouse_movement_wheel;
} MOUSE_DATA_t;


void ps2ms_init();
void ps2ms_setup();
void ps2ms_IRQ_handler();
unsigned int ps2ms_SIR_handler(unsigned int);

void ps2ms_wait_for_ack();
void ps2ms_write(unsigned char data);
void ps2ms_write_data(unsigned char data);
void ps2ms_send_command(unsigned char command);
void ps2ms_send_command_IRQACK(unsigned char command);
void ps2ms_send_command_arg(unsigned char command, unsigned char data);
void ps2ms_send_command_arg_IRQACK(unsigned char command, unsigned char data);
unsigned char ps2ms_read(unsigned char port);   
#endif