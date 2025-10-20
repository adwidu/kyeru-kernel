#include <kernel/boot/init/idt/idt.h>
#include <kernel/int_handle/int_handle.h>
#include <kernel/cpuio.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#pragma region UGLY PART
#pragma region EXTERNS

extern uint32_t interrupt_handler_0;
extern uint32_t interrupt_handler_1;
extern uint32_t interrupt_handler_2;
extern uint32_t interrupt_handler_3;
extern uint32_t interrupt_handler_4;
extern uint32_t interrupt_handler_5;
extern uint32_t interrupt_handler_6;
extern uint32_t interrupt_handler_7;
extern uint32_t interrupt_handler_8;
extern uint32_t interrupt_handler_9;
extern uint32_t interrupt_handler_10;
extern uint32_t interrupt_handler_11;
extern uint32_t interrupt_handler_12;
extern uint32_t interrupt_handler_13;
extern uint32_t interrupt_handler_14;
extern uint32_t interrupt_handler_15;
extern uint32_t interrupt_handler_16;
extern uint32_t interrupt_handler_17;
extern uint32_t interrupt_handler_18;
extern uint32_t interrupt_handler_19;
extern uint32_t interrupt_handler_20;
extern uint32_t interrupt_handler_21;
extern uint32_t interrupt_handler_22;
extern uint32_t interrupt_handler_23;
extern uint32_t interrupt_handler_24;
extern uint32_t interrupt_handler_25;
extern uint32_t interrupt_handler_26;
extern uint32_t interrupt_handler_27;
extern uint32_t interrupt_handler_28;
extern uint32_t interrupt_handler_29;
extern uint32_t interrupt_handler_30;
extern uint32_t interrupt_handler_31;
extern uint32_t interrupt_handler_32;
extern uint32_t interrupt_handler_33;
extern uint32_t interrupt_handler_34;
extern uint32_t interrupt_handler_35;
extern uint32_t interrupt_handler_36;
extern uint32_t interrupt_handler_37;
extern uint32_t interrupt_handler_38;
extern uint32_t interrupt_handler_39;
extern uint32_t interrupt_handler_40;
extern uint32_t interrupt_handler_41;
extern uint32_t interrupt_handler_42;
extern uint32_t interrupt_handler_43;
extern uint32_t interrupt_handler_44;
extern uint32_t interrupt_handler_45;
extern uint32_t interrupt_handler_46;
extern uint32_t interrupt_handler_47;
extern uint32_t interrupt_handler_48;
extern uint32_t interrupt_handler_49;
extern uint32_t interrupt_handler_50;
extern uint32_t interrupt_handler_51;
extern uint32_t interrupt_handler_52;
extern uint32_t interrupt_handler_53;
extern uint32_t interrupt_handler_54;
extern uint32_t interrupt_handler_55;
extern uint32_t interrupt_handler_56;
extern uint32_t interrupt_handler_57;
extern uint32_t interrupt_handler_58;
extern uint32_t interrupt_handler_59;
extern uint32_t interrupt_handler_60;
extern uint32_t interrupt_handler_61;
extern uint32_t interrupt_handler_62;
extern uint32_t interrupt_handler_63;
extern uint32_t interrupt_handler_64;
extern uint32_t interrupt_handler_65;
extern uint32_t interrupt_handler_66;
extern uint32_t interrupt_handler_67;
extern uint32_t interrupt_handler_68;
extern uint32_t interrupt_handler_68;
extern uint32_t interrupt_handler_70;
extern uint32_t interrupt_handler_71;
extern uint32_t interrupt_handler_72;
extern uint32_t interrupt_handler_73;
extern uint32_t interrupt_handler_74;
extern uint32_t interrupt_handler_75;
extern uint32_t interrupt_handler_76;
extern uint32_t interrupt_handler_77;
extern uint32_t interrupt_handler_78;
extern uint32_t interrupt_handler_79;
extern uint32_t interrupt_handler_80;
extern uint32_t interrupt_handler_81;
extern uint32_t interrupt_handler_82;
extern uint32_t interrupt_handler_83;
extern uint32_t interrupt_handler_84;
extern uint32_t interrupt_handler_85;
extern uint32_t interrupt_handler_86;
extern uint32_t interrupt_handler_87;
extern uint32_t interrupt_handler_88;
extern uint32_t interrupt_handler_89;
extern uint32_t interrupt_handler_90;
extern uint32_t interrupt_handler_91;
extern uint32_t interrupt_handler_92;
extern uint32_t interrupt_handler_93;
extern uint32_t interrupt_handler_94;
extern uint32_t interrupt_handler_95;
extern uint32_t interrupt_handler_96;
extern uint32_t interrupt_handler_97;
extern uint32_t interrupt_handler_98;
extern uint32_t interrupt_handler_99;
extern uint32_t interrupt_handler_100;
extern uint32_t interrupt_handler_101;
extern uint32_t interrupt_handler_102;
extern uint32_t interrupt_handler_103;
extern uint32_t interrupt_handler_104;
extern uint32_t interrupt_handler_105;
extern uint32_t interrupt_handler_106;
extern uint32_t interrupt_handler_107;
extern uint32_t interrupt_handler_108;
extern uint32_t interrupt_handler_109;
extern uint32_t interrupt_handler_110;
extern uint32_t interrupt_handler_111;
extern uint32_t interrupt_handler_112;
extern uint32_t interrupt_handler_113;
extern uint32_t interrupt_handler_114;
extern uint32_t interrupt_handler_115;
extern uint32_t interrupt_handler_116;
extern uint32_t interrupt_handler_117;
extern uint32_t interrupt_handler_118;
extern uint32_t interrupt_handler_119;
extern uint32_t interrupt_handler_120;
extern uint32_t interrupt_handler_121;
extern uint32_t interrupt_handler_122;
extern uint32_t interrupt_handler_123;
extern uint32_t interrupt_handler_124;
extern uint32_t interrupt_handler_125;
extern uint32_t interrupt_handler_126;
extern uint32_t interrupt_handler_127;
extern uint32_t interrupt_handler_128;
extern uint32_t interrupt_handler_129;
extern uint32_t interrupt_handler_130;
extern uint32_t interrupt_handler_131;
extern uint32_t interrupt_handler_132;
extern uint32_t interrupt_handler_133;
extern uint32_t interrupt_handler_134;
extern uint32_t interrupt_handler_135;
extern uint32_t interrupt_handler_136;
extern uint32_t interrupt_handler_137;
extern uint32_t interrupt_handler_138;
extern uint32_t interrupt_handler_139;
extern uint32_t interrupt_handler_140;
extern uint32_t interrupt_handler_141;
extern uint32_t interrupt_handler_142;
extern uint32_t interrupt_handler_143;
extern uint32_t interrupt_handler_144;
extern uint32_t interrupt_handler_145;
extern uint32_t interrupt_handler_146;
extern uint32_t interrupt_handler_147;
extern uint32_t interrupt_handler_148;
extern uint32_t interrupt_handler_149;
extern uint32_t interrupt_handler_150;
extern uint32_t interrupt_handler_151;
extern uint32_t interrupt_handler_152;
extern uint32_t interrupt_handler_153;
extern uint32_t interrupt_handler_154;
extern uint32_t interrupt_handler_155;
extern uint32_t interrupt_handler_156;
extern uint32_t interrupt_handler_157;
extern uint32_t interrupt_handler_158;
extern uint32_t interrupt_handler_159;
extern uint32_t interrupt_handler_160;
extern uint32_t interrupt_handler_161;
extern uint32_t interrupt_handler_162;
extern uint32_t interrupt_handler_163;
extern uint32_t interrupt_handler_164;
extern uint32_t interrupt_handler_165;
extern uint32_t interrupt_handler_166;
extern uint32_t interrupt_handler_167;
extern uint32_t interrupt_handler_168;
extern uint32_t interrupt_handler_169;
extern uint32_t interrupt_handler_170;
extern uint32_t interrupt_handler_171;
extern uint32_t interrupt_handler_172;
extern uint32_t interrupt_handler_173;
extern uint32_t interrupt_handler_174;
extern uint32_t interrupt_handler_175;
extern uint32_t interrupt_handler_176;
extern uint32_t interrupt_handler_177;
extern uint32_t interrupt_handler_178;
extern uint32_t interrupt_handler_179;
extern uint32_t interrupt_handler_180;
extern uint32_t interrupt_handler_181;
extern uint32_t interrupt_handler_182;
extern uint32_t interrupt_handler_183;
extern uint32_t interrupt_handler_184;
extern uint32_t interrupt_handler_185;
extern uint32_t interrupt_handler_186;
extern uint32_t interrupt_handler_187;
extern uint32_t interrupt_handler_188;
extern uint32_t interrupt_handler_189;
extern uint32_t interrupt_handler_190;
extern uint32_t interrupt_handler_191;
extern uint32_t interrupt_handler_192;
extern uint32_t interrupt_handler_193;
extern uint32_t interrupt_handler_194;
extern uint32_t interrupt_handler_195;
extern uint32_t interrupt_handler_196;
extern uint32_t interrupt_handler_197;
extern uint32_t interrupt_handler_198;
extern uint32_t interrupt_handler_199;
extern uint32_t interrupt_handler_200;
extern uint32_t interrupt_handler_201;
extern uint32_t interrupt_handler_202;
extern uint32_t interrupt_handler_203;
extern uint32_t interrupt_handler_204;
extern uint32_t interrupt_handler_205;
extern uint32_t interrupt_handler_206;
extern uint32_t interrupt_handler_207;
extern uint32_t interrupt_handler_208;
extern uint32_t interrupt_handler_209;
extern uint32_t interrupt_handler_210;
extern uint32_t interrupt_handler_211;
extern uint32_t interrupt_handler_212;
extern uint32_t interrupt_handler_213;
extern uint32_t interrupt_handler_214;
extern uint32_t interrupt_handler_215;
extern uint32_t interrupt_handler_216;
extern uint32_t interrupt_handler_217;
extern uint32_t interrupt_handler_218;
extern uint32_t interrupt_handler_219;
extern uint32_t interrupt_handler_220;
extern uint32_t interrupt_handler_221;
extern uint32_t interrupt_handler_222;
extern uint32_t interrupt_handler_223;
extern uint32_t interrupt_handler_224;
extern uint32_t interrupt_handler_225;
extern uint32_t interrupt_handler_226;
extern uint32_t interrupt_handler_227;
extern uint32_t interrupt_handler_228;
extern uint32_t interrupt_handler_229;
extern uint32_t interrupt_handler_230;
extern uint32_t interrupt_handler_231;
extern uint32_t interrupt_handler_232;
extern uint32_t interrupt_handler_233;
extern uint32_t interrupt_handler_234;
extern uint32_t interrupt_handler_235;
extern uint32_t interrupt_handler_236;
extern uint32_t interrupt_handler_237;
extern uint32_t interrupt_handler_238;
extern uint32_t interrupt_handler_239;
extern uint32_t interrupt_handler_240;
extern uint32_t interrupt_handler_241;
extern uint32_t interrupt_handler_242;
extern uint32_t interrupt_handler_243;
extern uint32_t interrupt_handler_244;
extern uint32_t interrupt_handler_245;
extern uint32_t interrupt_handler_246;
extern uint32_t interrupt_handler_247;
extern uint32_t interrupt_handler_248;
extern uint32_t interrupt_handler_249;
extern uint32_t interrupt_handler_250;
extern uint32_t interrupt_handler_251;
extern uint32_t interrupt_handler_252;
extern uint32_t interrupt_handler_253;
extern uint32_t interrupt_handler_254;
extern uint32_t interrupt_handler_255;
#pragma endregion

#pragma region ARRAY
uint32_t interrupt_handlers[256] = {
	(uint32_t)&interrupt_handler_0,
	(uint32_t)&interrupt_handler_1,
	(uint32_t)&interrupt_handler_2,
	(uint32_t)&interrupt_handler_3,
	(uint32_t)&interrupt_handler_4,
	(uint32_t)&interrupt_handler_5,
	(uint32_t)&interrupt_handler_6,
	(uint32_t)&interrupt_handler_7,
	(uint32_t)&interrupt_handler_8,
	(uint32_t)&interrupt_handler_9,
	(uint32_t)&interrupt_handler_10,
	(uint32_t)&interrupt_handler_11,
	(uint32_t)&interrupt_handler_12,
	(uint32_t)&interrupt_handler_13,
	(uint32_t)&interrupt_handler_14,
	(uint32_t)&interrupt_handler_15,
	(uint32_t)&interrupt_handler_16,
	(uint32_t)&interrupt_handler_17,
	(uint32_t)&interrupt_handler_18,
	(uint32_t)&interrupt_handler_19,
	(uint32_t)&interrupt_handler_20,
	(uint32_t)&interrupt_handler_21,
	(uint32_t)&interrupt_handler_22,
	(uint32_t)&interrupt_handler_23,
	(uint32_t)&interrupt_handler_24,
	(uint32_t)&interrupt_handler_25,
	(uint32_t)&interrupt_handler_26,
	(uint32_t)&interrupt_handler_27,
	(uint32_t)&interrupt_handler_28,
	(uint32_t)&interrupt_handler_29,
	(uint32_t)&interrupt_handler_30,
	(uint32_t)&interrupt_handler_31,
	(uint32_t)&interrupt_handler_32,
	(uint32_t)&interrupt_handler_33,
	(uint32_t)&interrupt_handler_34,
	(uint32_t)&interrupt_handler_35,
	(uint32_t)&interrupt_handler_36,
	(uint32_t)&interrupt_handler_37,
	(uint32_t)&interrupt_handler_38,
	(uint32_t)&interrupt_handler_39,
	(uint32_t)&interrupt_handler_40,
	(uint32_t)&interrupt_handler_41,
	(uint32_t)&interrupt_handler_42,
	(uint32_t)&interrupt_handler_43,
	(uint32_t)&interrupt_handler_44,
	(uint32_t)&interrupt_handler_45,
	(uint32_t)&interrupt_handler_46,
	(uint32_t)&interrupt_handler_47,
	(uint32_t)&interrupt_handler_48,
	(uint32_t)&interrupt_handler_49,
	(uint32_t)&interrupt_handler_50,
	(uint32_t)&interrupt_handler_51,
	(uint32_t)&interrupt_handler_52,
	(uint32_t)&interrupt_handler_53,
	(uint32_t)&interrupt_handler_54,
	(uint32_t)&interrupt_handler_55,
	(uint32_t)&interrupt_handler_56,
	(uint32_t)&interrupt_handler_57,
	(uint32_t)&interrupt_handler_58,
	(uint32_t)&interrupt_handler_59,
	(uint32_t)&interrupt_handler_60,
	(uint32_t)&interrupt_handler_61,
	(uint32_t)&interrupt_handler_62,
	(uint32_t)&interrupt_handler_63,
	(uint32_t)&interrupt_handler_64,
	(uint32_t)&interrupt_handler_65,
	(uint32_t)&interrupt_handler_66,
	(uint32_t)&interrupt_handler_67,
	(uint32_t)&interrupt_handler_68,
	(uint32_t)&interrupt_handler_68,
	(uint32_t)&interrupt_handler_70,
	(uint32_t)&interrupt_handler_71,
	(uint32_t)&interrupt_handler_72,
	(uint32_t)&interrupt_handler_73,
	(uint32_t)&interrupt_handler_74,
	(uint32_t)&interrupt_handler_75,
	(uint32_t)&interrupt_handler_76,
	(uint32_t)&interrupt_handler_77,
	(uint32_t)&interrupt_handler_78,
	(uint32_t)&interrupt_handler_79,
	(uint32_t)&interrupt_handler_80,
	(uint32_t)&interrupt_handler_81,
	(uint32_t)&interrupt_handler_82,
	(uint32_t)&interrupt_handler_83,
	(uint32_t)&interrupt_handler_84,
	(uint32_t)&interrupt_handler_85,
	(uint32_t)&interrupt_handler_86,
	(uint32_t)&interrupt_handler_87,
	(uint32_t)&interrupt_handler_88,
	(uint32_t)&interrupt_handler_89,
	(uint32_t)&interrupt_handler_90,
	(uint32_t)&interrupt_handler_91,
	(uint32_t)&interrupt_handler_92,
	(uint32_t)&interrupt_handler_93,
	(uint32_t)&interrupt_handler_94,
	(uint32_t)&interrupt_handler_95,
	(uint32_t)&interrupt_handler_96,
	(uint32_t)&interrupt_handler_97,
	(uint32_t)&interrupt_handler_98,
	(uint32_t)&interrupt_handler_99,
	(uint32_t)&interrupt_handler_100,
	(uint32_t)&interrupt_handler_101,
	(uint32_t)&interrupt_handler_102,
	(uint32_t)&interrupt_handler_103,
	(uint32_t)&interrupt_handler_104,
	(uint32_t)&interrupt_handler_105,
	(uint32_t)&interrupt_handler_106,
	(uint32_t)&interrupt_handler_107,
	(uint32_t)&interrupt_handler_108,
	(uint32_t)&interrupt_handler_109,
	(uint32_t)&interrupt_handler_110,
	(uint32_t)&interrupt_handler_111,
	(uint32_t)&interrupt_handler_112,
	(uint32_t)&interrupt_handler_113,
	(uint32_t)&interrupt_handler_114,
	(uint32_t)&interrupt_handler_115,
	(uint32_t)&interrupt_handler_116,
	(uint32_t)&interrupt_handler_117,
	(uint32_t)&interrupt_handler_118,
	(uint32_t)&interrupt_handler_119,
	(uint32_t)&interrupt_handler_120,
	(uint32_t)&interrupt_handler_121,
	(uint32_t)&interrupt_handler_122,
	(uint32_t)&interrupt_handler_123,
	(uint32_t)&interrupt_handler_124,
	(uint32_t)&interrupt_handler_125,
	(uint32_t)&interrupt_handler_126,
	(uint32_t)&interrupt_handler_127,
	(uint32_t)&interrupt_handler_128,
	(uint32_t)&interrupt_handler_129,
	(uint32_t)&interrupt_handler_130,
	(uint32_t)&interrupt_handler_131,
	(uint32_t)&interrupt_handler_132,
	(uint32_t)&interrupt_handler_133,
	(uint32_t)&interrupt_handler_134,
	(uint32_t)&interrupt_handler_135,
	(uint32_t)&interrupt_handler_136,
	(uint32_t)&interrupt_handler_137,
	(uint32_t)&interrupt_handler_138,
	(uint32_t)&interrupt_handler_139,
	(uint32_t)&interrupt_handler_140,
	(uint32_t)&interrupt_handler_141,
	(uint32_t)&interrupt_handler_142,
	(uint32_t)&interrupt_handler_143,
	(uint32_t)&interrupt_handler_144,
	(uint32_t)&interrupt_handler_145,
	(uint32_t)&interrupt_handler_146,
	(uint32_t)&interrupt_handler_147,
	(uint32_t)&interrupt_handler_148,
	(uint32_t)&interrupt_handler_149,
	(uint32_t)&interrupt_handler_150,
	(uint32_t)&interrupt_handler_151,
	(uint32_t)&interrupt_handler_152,
	(uint32_t)&interrupt_handler_153,
	(uint32_t)&interrupt_handler_154,
	(uint32_t)&interrupt_handler_155,
	(uint32_t)&interrupt_handler_156,
	(uint32_t)&interrupt_handler_157,
	(uint32_t)&interrupt_handler_158,
	(uint32_t)&interrupt_handler_159,
	(uint32_t)&interrupt_handler_160,
	(uint32_t)&interrupt_handler_161,
	(uint32_t)&interrupt_handler_162,
	(uint32_t)&interrupt_handler_163,
	(uint32_t)&interrupt_handler_164,
	(uint32_t)&interrupt_handler_165,
	(uint32_t)&interrupt_handler_166,
	(uint32_t)&interrupt_handler_167,
	(uint32_t)&interrupt_handler_168,
	(uint32_t)&interrupt_handler_169,
	(uint32_t)&interrupt_handler_170,
	(uint32_t)&interrupt_handler_171,
	(uint32_t)&interrupt_handler_172,
	(uint32_t)&interrupt_handler_173,
	(uint32_t)&interrupt_handler_174,
	(uint32_t)&interrupt_handler_175,
	(uint32_t)&interrupt_handler_176,
	(uint32_t)&interrupt_handler_177,
	(uint32_t)&interrupt_handler_178,
	(uint32_t)&interrupt_handler_179,
	(uint32_t)&interrupt_handler_180,
	(uint32_t)&interrupt_handler_181,
	(uint32_t)&interrupt_handler_182,
	(uint32_t)&interrupt_handler_183,
	(uint32_t)&interrupt_handler_184,
	(uint32_t)&interrupt_handler_185,
	(uint32_t)&interrupt_handler_186,
	(uint32_t)&interrupt_handler_187,
	(uint32_t)&interrupt_handler_188,
	(uint32_t)&interrupt_handler_189,
	(uint32_t)&interrupt_handler_190,
	(uint32_t)&interrupt_handler_191,
	(uint32_t)&interrupt_handler_192,
	(uint32_t)&interrupt_handler_193,
	(uint32_t)&interrupt_handler_194,
	(uint32_t)&interrupt_handler_195,
	(uint32_t)&interrupt_handler_196,
	(uint32_t)&interrupt_handler_197,
	(uint32_t)&interrupt_handler_198,
	(uint32_t)&interrupt_handler_199,
	(uint32_t)&interrupt_handler_200,
	(uint32_t)&interrupt_handler_201,
	(uint32_t)&interrupt_handler_202,
	(uint32_t)&interrupt_handler_203,
	(uint32_t)&interrupt_handler_204,
	(uint32_t)&interrupt_handler_205,
	(uint32_t)&interrupt_handler_206,
	(uint32_t)&interrupt_handler_207,
	(uint32_t)&interrupt_handler_208,
	(uint32_t)&interrupt_handler_209,
	(uint32_t)&interrupt_handler_210,
	(uint32_t)&interrupt_handler_211,
	(uint32_t)&interrupt_handler_212,
	(uint32_t)&interrupt_handler_213,
	(uint32_t)&interrupt_handler_214,
	(uint32_t)&interrupt_handler_215,
	(uint32_t)&interrupt_handler_216,
	(uint32_t)&interrupt_handler_217,
	(uint32_t)&interrupt_handler_218,
	(uint32_t)&interrupt_handler_219,
	(uint32_t)&interrupt_handler_220,
	(uint32_t)&interrupt_handler_221,
	(uint32_t)&interrupt_handler_222,
	(uint32_t)&interrupt_handler_223,
	(uint32_t)&interrupt_handler_224,
	(uint32_t)&interrupt_handler_225,
	(uint32_t)&interrupt_handler_226,
	(uint32_t)&interrupt_handler_227,
	(uint32_t)&interrupt_handler_228,
	(uint32_t)&interrupt_handler_229,
	(uint32_t)&interrupt_handler_230,
	(uint32_t)&interrupt_handler_231,
	(uint32_t)&interrupt_handler_232,
	(uint32_t)&interrupt_handler_233,
	(uint32_t)&interrupt_handler_234,
	(uint32_t)&interrupt_handler_235,
	(uint32_t)&interrupt_handler_236,
	(uint32_t)&interrupt_handler_237,
	(uint32_t)&interrupt_handler_238,
	(uint32_t)&interrupt_handler_239,
	(uint32_t)&interrupt_handler_240,
	(uint32_t)&interrupt_handler_241,
	(uint32_t)&interrupt_handler_242,
	(uint32_t)&interrupt_handler_243,
	(uint32_t)&interrupt_handler_244,
	(uint32_t)&interrupt_handler_245,
	(uint32_t)&interrupt_handler_246,
	(uint32_t)&interrupt_handler_247,
	(uint32_t)&interrupt_handler_248,
	(uint32_t)&interrupt_handler_249,
	(uint32_t)&interrupt_handler_250,
	(uint32_t)&interrupt_handler_251,
	(uint32_t)&interrupt_handler_252,
	(uint32_t)&interrupt_handler_253,
	(uint32_t)&interrupt_handler_254,
	(uint32_t)&interrupt_handler_255
};
#pragma endregion
#pragma endregion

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


struct IDT_entry __attribute__((aligned(16)))  idt[256];
struct IDT_descriptor idt_desc;

void __attribute__((cdecl)) IDT_load(uint32_t);

void IDT_SetGate(int interrupt, uint32_t base, uint16_t segmentDescriptor, 
 flags){
    idt[interrupt].base_low = base & 0xFFFF;
    idt[interrupt].base_high = (base >> 16) & 0xFFFF;

    // Set the selector
    idt[interrupt].sel = segmentDescriptor;

    // Set the always0 field
    idt[interrupt].always0 = 0;

    // Set the flags
    idt[interrupt].flags = flags;
}

void IDT_EnableGate(int interrupt) {
    FLAG_SET(idt[interrupt].flags, IDT_FLAG_PRESENT);
}
void IDT_DisableGate(int interrupt) {
    FLAG_UNSET(idt[interrupt].flags, IDT_FLAG_PRESENT);
}
void IDT_Initialize() {

    // Setup the PIC(s)
    outb(PIC_MASTER_COMMAND, 0x11);
    outb(PIC_SLAVE_COMMAND, 0x11);
    outb(PIC_MASTER_DATA, 0x20);
    outb(PIC_SLAVE_DATA, 0x28);
    outb(PIC_MASTER_DATA, 0x04);
    outb(PIC_MASTER_DATA, 0x01);
    outb(PIC_MASTER_DATA, 0xFB);
    outb(PIC_SLAVE_DATA, 0xFF);

    idt_desc.limit = sizeof(idt) - 1;
    idt_desc.base = idt;

    for (int i = 0; i < 256; i++) {
        IDT_SetGate(i, (uint32_t)(interrupt_handlers[i]), 0x08, 0x8E);
    }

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

    outb(PIC_MASTER_DATA, 0x0); // Unmask all IRQs
    outb(PIC_SLAVE_DATA, 0x0);

    IDT_load((uint32_t)&idt_desc);

}
