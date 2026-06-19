#ifndef GDT_H
#define GDT_H

struct GDT_entry {
    uint16_t limitLow;
    uint16_t baseLow;
    uint8_t baseMiddle;
    uint8_t access;
    uint8_t granularity;
    uint8_t baseHigh;
} __attribute__((packed));

struct GDT_Descriptor{
    uint16_t limit;
    size_t base;
} __attribute__((packed));

void gdt_init();
void* gdt_get_addr();
#endif