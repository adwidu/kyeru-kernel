#include <kernel/core/DTs/gdt/gdt.h>

struct GDT_entry  __attribute__((aligned(16))) gdt[3];  // Create three GDT entries for null, code, and data segments

void __attribute__((cdecl)) GDT_load(void*);

void* GDT_Get_addr() {
    return gdt;
}
void GDT_Initialize() {
    gdt[0] = (struct GDT_entry){
        .limit_low = 0,
        .base_low = 0,
        .base_middle = 0,
        .access = 0,
        .granularity = 0,
        .base_high = 0
    };

    // Code segment descriptor (base: 0, limit: 0xFFFFF, 4 GB, code, readable)
    gdt[1] = (struct GDT_entry){
       .limit_low = 0xFFFF,
        .base_low = 0x0000,
        .base_middle = 0x00,
        .access = 0x9A, // Present, Ring 0, Code Segment
        .granularity = 0xCF, // 32-bit, Granularity
        .base_high = 0x00
    };

    // Data segment descriptor (base: 0, limit: 0xFFFFF, 4 GB, data, writable)
    gdt[2] = (struct GDT_entry){
        .limit_low = 0xFFFF,
        .base_low = 0,
        .base_middle = 0,
        .access = 0x92,    // Present, ring 0, writable, not executable
        .granularity = 0xCF, // 32-bit, granularity
        .base_high = 0
    };

    // Set GDTR
    struct GDT_Descriptor gdtr = {sizeof(gdt) - 1, (size_t)&gdt};
    GDT_load(&gdtr);

    // Reload the data segment registers (DS, ES, FS, GS, SS)
    asm volatile(
        "mov $0x10, %ax\n"   // Data segment selector (index 2)
        "mov %ax, %ds\n"
        "mov %ax, %es\n"
        "mov %ax, %fs\n"
        "mov %ax, %gs\n"
        "mov %ax, %ss\n"
    );

    // Far jump to reload CS
    asm volatile(
        "ljmp $0x08, $.1\n"   // Long jump to code segment (index 1)
        ".1:\n"
    );
}