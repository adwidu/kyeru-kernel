#ifndef IDT_H
#define IDT_H

// Struct for IDT entry
struct IDT_entry {
    uint16_t base_low;  // Lower 16 bits of handler function address
    uint16_t sel;      // Kernel segment selector
    uint8_t always0;   // Must always be zero
    uint8_t flags;     // Flags for entry (present, privilege level, type)
    uint16_t base_high;  // Upper 16 bits of handler function address
} __attribute__((packed));

// Struct for IDT pointer
struct IDT_descriptor {
    uint16_t limit;    // Size of IDT
    struct IDT_entry* base;     // Base address of IDT
} __attribute__((packed));

// Define macros for setting flags in IDT entries
#define IDT_PRESENT_BIT 0x80
#define IDT_RING0 0x00
#define IDT_RING3 0x60
#define IDT_INT_GATE 0x0E
#define IDT_TRAP_GATE 0x0F
#define IDT_SIZE 0x08

typedef enum IDT_FLAGS
{
    IDT_FLAG_GATE_TASK                   = 0x5,
    IDT_FLAG_GATE_16BIT_INT         = 0x6,
    IDT_FLAG_GATE_16BIT_TRAP      = 0x7,
    IDT_FLAG_GATE_32BIT_INT         = 0xE,
    IDT_FLAG_GATE_32BIT_TRAP      = 0xF,

    IDT_FLAG_RING0                          = (0 << 5),
    IDT_FLAG_RING1                          = (1 << 5),
    IDT_FLAG_RING2                          = (2 << 5),
    IDT_FLAG_RING3                          = (3 << 5),

    IDT_FLAG_PRESENT                      = 0x80,

} IDT_FLAGS_t;


void IDT_Initialize();
void IDT_DisableGate(int interrupt);
void IDT_EnableGate(int interrupt);
void IDT_SetGate(int interrupt, uint32_t base, uint16_t segmentDescriptor, uint8_t flags);
#endif