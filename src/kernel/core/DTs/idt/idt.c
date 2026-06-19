#include <kernel/core/DTs/idt/idt.h>
#include <kernel/core/int_handle/int_handle.h>
#include <kernel/drivers/abstract/tty/tty.h>
#include <kernel/cpuio.h>

#include <kernel/core/DTs/idt/idt_externs.h>

#define PIC_MASTER_COMMAND 0x20
#define PIC_MASTER_DATA 0x21

#define PIC_SLAVE_COMMAND 0xA0
#define PIC_SLAVE_DATA 0xA1

#define ICW1_ICW4	0x01		/* Indicates that ICW4 will be present */
#define ICW1_SINGLE	0x02		/* Single (cascade) mode */
#define ICW1_INTERVAL4	0x04		/* Call address interval 4 (8) */
#define ICW1_LEVEL	0x08		/* Level triggered (edge) mode */
#define ICW1_INIT	0x10		/* Initialization - required! */

#define ICW4_8086	0x01		/* 8086/88 (MCS-80/85) mode */
#define ICW4_AUTO	0x02		/* Auto (normal) EOI */
#define ICW4_BUF_SLAVE	0x08		/* Buffered mode/slave */
#define ICW4_BUF_MASTER	0x0C		/* Buffered mode/master */
#define ICW4_SFNM	0x10		/* Special fully nested (not) */


struct IDT_entry __attribute__((aligned(16))) idt[256];
struct IDT_descriptor idtDesc;

void __attribute__((cdecl)) idt_load(size_t);

void idt_set_gate(int inter, size_t base, unsigned short segmentDescriptor, unsigned char flags){
    idt[inter].base_low = base & 0xFFFF;
    idt[inter].base_high = (base >> 16) & 0xFFFF;

    idt[inter].sel = segmentDescriptor;

    idt[inter].always0 = 0;

    idt[inter].flags = flags;
}

void idt_enable_gate(int inter) {
    FLAG_SET(idt[inter].flags, IDT_FLAG_PRESENT);
}
void idt_disable_gate(int inter) {
    FLAG_UNSET(idt[inter].flags, IDT_FLAG_PRESENT);
}
void idt_init() {

    // Setup the PIC(s)
    // PIC Initialization
    outb(PIC_MASTER_COMMAND, ICW1_INIT | ICW1_ICW4);
    io_wait();
    outb(PIC_SLAVE_COMMAND, ICW1_INIT | ICW1_ICW4);
    io_wait();

    outb(PIC_MASTER_DATA, 0x20); // IRQs 0-7
    io_wait();
    outb(PIC_SLAVE_DATA, 0x28); // IRQs 8-15
    io_wait();

    outb(PIC_MASTER_DATA, ICW4_8086);
    io_wait();
    outb(PIC_SLAVE_DATA, ICW4_8086);
    io_wait();

	idtDesc.limit = sizeof(idt) - 1;
    idtDesc.base = idt;

    for (int i = 0; i < 256; i++) {
        idt_set_gate(i, (size_t)(INT_HNDS[i]), 0x08, 0x8E);

    }
	isr_init_call_hook_array();


    outb(PIC_MASTER_DATA, 0x0); // Unmask all IRQs
    outb(PIC_SLAVE_DATA, 0x0);

    idt_load((size_t)&idtDesc);

}
void* idt_get_addr() {
	return idt;
}
