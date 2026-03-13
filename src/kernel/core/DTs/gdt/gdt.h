#ifndef GDT_H
#define GDT_H

struct GDT_entry {
    uint16_t limit_low;
    uint16_t base_low;
    uint8_t base_middle;
    uint8_t access;
    uint8_t granularity;
    uint8_t base_high;
} __attribute__((packed));

struct GDT_Descriptor{
    uint16_t limit;
    size_t base;
} __attribute__((packed));

void GDT_Initialize();
void* GDT_Get_addr();
#endif