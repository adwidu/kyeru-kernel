#include <kernel/boot/init/idt/idt.h>
#include <kernel/int_handle/int_handle.h>
#include <kernel/cpuio.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>

#pragma region UGLY PART
#pragma region EXTERNS

extern size_t interrupt_handler_0;
extern size_t interrupt_handler_1;
extern size_t interrupt_handler_2;
extern size_t interrupt_handler_3;
extern size_t interrupt_handler_4;
extern size_t interrupt_handler_5;
extern size_t interrupt_handler_6;
extern size_t interrupt_handler_7;
extern size_t interrupt_handler_8;
extern size_t interrupt_handler_9;
extern size_t interrupt_handler_10;
extern size_t interrupt_handler_11;
extern size_t interrupt_handler_12;
extern size_t interrupt_handler_13;
extern size_t interrupt_handler_14;
extern size_t interrupt_handler_15;
extern size_t interrupt_handler_16;
extern size_t interrupt_handler_17;
extern size_t interrupt_handler_18;
extern size_t interrupt_handler_19;
extern size_t interrupt_handler_20;
extern size_t interrupt_handler_21;
extern size_t interrupt_handler_22;
extern size_t interrupt_handler_23;
extern size_t interrupt_handler_24;
extern size_t interrupt_handler_25;
extern size_t interrupt_handler_26;
extern size_t interrupt_handler_27;
extern size_t interrupt_handler_28;
extern size_t interrupt_handler_29;
extern size_t interrupt_handler_30;
extern size_t interrupt_handler_31;
extern size_t interrupt_handler_32;
extern size_t interrupt_handler_33;
extern size_t interrupt_handler_34;
extern size_t interrupt_handler_35;
extern size_t interrupt_handler_36;
extern size_t interrupt_handler_37;
extern size_t interrupt_handler_38;
extern size_t interrupt_handler_39;
extern size_t interrupt_handler_40;
extern size_t interrupt_handler_41;
extern size_t interrupt_handler_42;
extern size_t interrupt_handler_43;
extern size_t interrupt_handler_44;
extern size_t interrupt_handler_45;
extern size_t interrupt_handler_46;
extern size_t interrupt_handler_47;
extern size_t interrupt_handler_48;
extern size_t interrupt_handler_49;
extern size_t interrupt_handler_50;
extern size_t interrupt_handler_51;
extern size_t interrupt_handler_52;
extern size_t interrupt_handler_53;
extern size_t interrupt_handler_54;
extern size_t interrupt_handler_55;
extern size_t interrupt_handler_56;
extern size_t interrupt_handler_57;
extern size_t interrupt_handler_58;
extern size_t interrupt_handler_59;
extern size_t interrupt_handler_60;
extern size_t interrupt_handler_61;
extern size_t interrupt_handler_62;
extern size_t interrupt_handler_63;
extern size_t interrupt_handler_64;
extern size_t interrupt_handler_65;
extern size_t interrupt_handler_66;
extern size_t interrupt_handler_67;
extern size_t interrupt_handler_68;
extern size_t interrupt_handler_68;
extern size_t interrupt_handler_70;
extern size_t interrupt_handler_71;
extern size_t interrupt_handler_72;
extern size_t interrupt_handler_73;
extern size_t interrupt_handler_74;
extern size_t interrupt_handler_75;
extern size_t interrupt_handler_76;
extern size_t interrupt_handler_77;
extern size_t interrupt_handler_78;
extern size_t interrupt_handler_79;
extern size_t interrupt_handler_80;
extern size_t interrupt_handler_81;
extern size_t interrupt_handler_82;
extern size_t interrupt_handler_83;
extern size_t interrupt_handler_84;
extern size_t interrupt_handler_85;
extern size_t interrupt_handler_86;
extern size_t interrupt_handler_87;
extern size_t interrupt_handler_88;
extern size_t interrupt_handler_89;
extern size_t interrupt_handler_90;
extern size_t interrupt_handler_91;
extern size_t interrupt_handler_92;
extern size_t interrupt_handler_93;
extern size_t interrupt_handler_94;
extern size_t interrupt_handler_95;
extern size_t interrupt_handler_96;
extern size_t interrupt_handler_97;
extern size_t interrupt_handler_98;
extern size_t interrupt_handler_99;
extern size_t interrupt_handler_100;
extern size_t interrupt_handler_101;
extern size_t interrupt_handler_102;
extern size_t interrupt_handler_103;
extern size_t interrupt_handler_104;
extern size_t interrupt_handler_105;
extern size_t interrupt_handler_106;
extern size_t interrupt_handler_107;
extern size_t interrupt_handler_108;
extern size_t interrupt_handler_109;
extern size_t interrupt_handler_110;
extern size_t interrupt_handler_111;
extern size_t interrupt_handler_112;
extern size_t interrupt_handler_113;
extern size_t interrupt_handler_114;
extern size_t interrupt_handler_115;
extern size_t interrupt_handler_116;
extern size_t interrupt_handler_117;
extern size_t interrupt_handler_118;
extern size_t interrupt_handler_119;
extern size_t interrupt_handler_120;
extern size_t interrupt_handler_121;
extern size_t interrupt_handler_122;
extern size_t interrupt_handler_123;
extern size_t interrupt_handler_124;
extern size_t interrupt_handler_125;
extern size_t interrupt_handler_126;
extern size_t interrupt_handler_127;
extern size_t interrupt_handler_128;
extern size_t interrupt_handler_129;
extern size_t interrupt_handler_130;
extern size_t interrupt_handler_131;
extern size_t interrupt_handler_132;
extern size_t interrupt_handler_133;
extern size_t interrupt_handler_134;
extern size_t interrupt_handler_135;
extern size_t interrupt_handler_136;
extern size_t interrupt_handler_137;
extern size_t interrupt_handler_138;
extern size_t interrupt_handler_139;
extern size_t interrupt_handler_140;
extern size_t interrupt_handler_141;
extern size_t interrupt_handler_142;
extern size_t interrupt_handler_143;
extern size_t interrupt_handler_144;
extern size_t interrupt_handler_145;
extern size_t interrupt_handler_146;
extern size_t interrupt_handler_147;
extern size_t interrupt_handler_148;
extern size_t interrupt_handler_149;
extern size_t interrupt_handler_150;
extern size_t interrupt_handler_151;
extern size_t interrupt_handler_152;
extern size_t interrupt_handler_153;
extern size_t interrupt_handler_154;
extern size_t interrupt_handler_155;
extern size_t interrupt_handler_156;
extern size_t interrupt_handler_157;
extern size_t interrupt_handler_158;
extern size_t interrupt_handler_159;
extern size_t interrupt_handler_160;
extern size_t interrupt_handler_161;
extern size_t interrupt_handler_162;
extern size_t interrupt_handler_163;
extern size_t interrupt_handler_164;
extern size_t interrupt_handler_165;
extern size_t interrupt_handler_166;
extern size_t interrupt_handler_167;
extern size_t interrupt_handler_168;
extern size_t interrupt_handler_169;
extern size_t interrupt_handler_170;
extern size_t interrupt_handler_171;
extern size_t interrupt_handler_172;
extern size_t interrupt_handler_173;
extern size_t interrupt_handler_174;
extern size_t interrupt_handler_175;
extern size_t interrupt_handler_176;
extern size_t interrupt_handler_177;
extern size_t interrupt_handler_178;
extern size_t interrupt_handler_179;
extern size_t interrupt_handler_180;
extern size_t interrupt_handler_181;
extern size_t interrupt_handler_182;
extern size_t interrupt_handler_183;
extern size_t interrupt_handler_184;
extern size_t interrupt_handler_185;
extern size_t interrupt_handler_186;
extern size_t interrupt_handler_187;
extern size_t interrupt_handler_188;
extern size_t interrupt_handler_189;
extern size_t interrupt_handler_190;
extern size_t interrupt_handler_191;
extern size_t interrupt_handler_192;
extern size_t interrupt_handler_193;
extern size_t interrupt_handler_194;
extern size_t interrupt_handler_195;
extern size_t interrupt_handler_196;
extern size_t interrupt_handler_197;
extern size_t interrupt_handler_198;
extern size_t interrupt_handler_199;
extern size_t interrupt_handler_200;
extern size_t interrupt_handler_201;
extern size_t interrupt_handler_202;
extern size_t interrupt_handler_203;
extern size_t interrupt_handler_204;
extern size_t interrupt_handler_205;
extern size_t interrupt_handler_206;
extern size_t interrupt_handler_207;
extern size_t interrupt_handler_208;
extern size_t interrupt_handler_209;
extern size_t interrupt_handler_210;
extern size_t interrupt_handler_211;
extern size_t interrupt_handler_212;
extern size_t interrupt_handler_213;
extern size_t interrupt_handler_214;
extern size_t interrupt_handler_215;
extern size_t interrupt_handler_216;
extern size_t interrupt_handler_217;
extern size_t interrupt_handler_218;
extern size_t interrupt_handler_219;
extern size_t interrupt_handler_220;
extern size_t interrupt_handler_221;
extern size_t interrupt_handler_222;
extern size_t interrupt_handler_223;
extern size_t interrupt_handler_224;
extern size_t interrupt_handler_225;
extern size_t interrupt_handler_226;
extern size_t interrupt_handler_227;
extern size_t interrupt_handler_228;
extern size_t interrupt_handler_229;
extern size_t interrupt_handler_230;
extern size_t interrupt_handler_231;
extern size_t interrupt_handler_232;
extern size_t interrupt_handler_233;
extern size_t interrupt_handler_234;
extern size_t interrupt_handler_235;
extern size_t interrupt_handler_236;
extern size_t interrupt_handler_237;
extern size_t interrupt_handler_238;
extern size_t interrupt_handler_239;
extern size_t interrupt_handler_240;
extern size_t interrupt_handler_241;
extern size_t interrupt_handler_242;
extern size_t interrupt_handler_243;
extern size_t interrupt_handler_244;
extern size_t interrupt_handler_245;
extern size_t interrupt_handler_246;
extern size_t interrupt_handler_247;
extern size_t interrupt_handler_248;
extern size_t interrupt_handler_249;
extern size_t interrupt_handler_250;
extern size_t interrupt_handler_251;
extern size_t interrupt_handler_252;
extern size_t interrupt_handler_253;
extern size_t interrupt_handler_254;
extern size_t interrupt_handler_255;
#pragma endregion

#pragma region ARRAY
size_t interrupt_handlers[256] = {
	(size_t)&interrupt_handler_0,
	(size_t)&interrupt_handler_1,
	(size_t)&interrupt_handler_2,
	(size_t)&interrupt_handler_3,
	(size_t)&interrupt_handler_4,
	(size_t)&interrupt_handler_5,
	(size_t)&interrupt_handler_6,
	(size_t)&interrupt_handler_7,
	(size_t)&interrupt_handler_8,
	(size_t)&interrupt_handler_9,
	(size_t)&interrupt_handler_10,
	(size_t)&interrupt_handler_11,
	(size_t)&interrupt_handler_12,
	(size_t)&interrupt_handler_13,
	(size_t)&interrupt_handler_14,
	(size_t)&interrupt_handler_15,
	(size_t)&interrupt_handler_16,
	(size_t)&interrupt_handler_17,
	(size_t)&interrupt_handler_18,
	(size_t)&interrupt_handler_19,
	(size_t)&interrupt_handler_20,
	(size_t)&interrupt_handler_21,
	(size_t)&interrupt_handler_22,
	(size_t)&interrupt_handler_23,
	(size_t)&interrupt_handler_24,
	(size_t)&interrupt_handler_25,
	(size_t)&interrupt_handler_26,
	(size_t)&interrupt_handler_27,
	(size_t)&interrupt_handler_28,
	(size_t)&interrupt_handler_29,
	(size_t)&interrupt_handler_30,
	(size_t)&interrupt_handler_31,
	(size_t)&interrupt_handler_32,
	(size_t)&interrupt_handler_33,
	(size_t)&interrupt_handler_34,
	(size_t)&interrupt_handler_35,
	(size_t)&interrupt_handler_36,
	(size_t)&interrupt_handler_37,
	(size_t)&interrupt_handler_38,
	(size_t)&interrupt_handler_39,
	(size_t)&interrupt_handler_40,
	(size_t)&interrupt_handler_41,
	(size_t)&interrupt_handler_42,
	(size_t)&interrupt_handler_43,
	(size_t)&interrupt_handler_44,
	(size_t)&interrupt_handler_45,
	(size_t)&interrupt_handler_46,
	(size_t)&interrupt_handler_47,
	(size_t)&interrupt_handler_48,
	(size_t)&interrupt_handler_49,
	(size_t)&interrupt_handler_50,
	(size_t)&interrupt_handler_51,
	(size_t)&interrupt_handler_52,
	(size_t)&interrupt_handler_53,
	(size_t)&interrupt_handler_54,
	(size_t)&interrupt_handler_55,
	(size_t)&interrupt_handler_56,
	(size_t)&interrupt_handler_57,
	(size_t)&interrupt_handler_58,
	(size_t)&interrupt_handler_59,
	(size_t)&interrupt_handler_60,
	(size_t)&interrupt_handler_61,
	(size_t)&interrupt_handler_62,
	(size_t)&interrupt_handler_63,
	(size_t)&interrupt_handler_64,
	(size_t)&interrupt_handler_65,
	(size_t)&interrupt_handler_66,
	(size_t)&interrupt_handler_67,
	(size_t)&interrupt_handler_68,
	(size_t)&interrupt_handler_68,
	(size_t)&interrupt_handler_70,
	(size_t)&interrupt_handler_71,
	(size_t)&interrupt_handler_72,
	(size_t)&interrupt_handler_73,
	(size_t)&interrupt_handler_74,
	(size_t)&interrupt_handler_75,
	(size_t)&interrupt_handler_76,
	(size_t)&interrupt_handler_77,
	(size_t)&interrupt_handler_78,
	(size_t)&interrupt_handler_79,
	(size_t)&interrupt_handler_80,
	(size_t)&interrupt_handler_81,
	(size_t)&interrupt_handler_82,
	(size_t)&interrupt_handler_83,
	(size_t)&interrupt_handler_84,
	(size_t)&interrupt_handler_85,
	(size_t)&interrupt_handler_86,
	(size_t)&interrupt_handler_87,
	(size_t)&interrupt_handler_88,
	(size_t)&interrupt_handler_89,
	(size_t)&interrupt_handler_90,
	(size_t)&interrupt_handler_91,
	(size_t)&interrupt_handler_92,
	(size_t)&interrupt_handler_93,
	(size_t)&interrupt_handler_94,
	(size_t)&interrupt_handler_95,
	(size_t)&interrupt_handler_96,
	(size_t)&interrupt_handler_97,
	(size_t)&interrupt_handler_98,
	(size_t)&interrupt_handler_99,
	(size_t)&interrupt_handler_100,
	(size_t)&interrupt_handler_101,
	(size_t)&interrupt_handler_102,
	(size_t)&interrupt_handler_103,
	(size_t)&interrupt_handler_104,
	(size_t)&interrupt_handler_105,
	(size_t)&interrupt_handler_106,
	(size_t)&interrupt_handler_107,
	(size_t)&interrupt_handler_108,
	(size_t)&interrupt_handler_109,
	(size_t)&interrupt_handler_110,
	(size_t)&interrupt_handler_111,
	(size_t)&interrupt_handler_112,
	(size_t)&interrupt_handler_113,
	(size_t)&interrupt_handler_114,
	(size_t)&interrupt_handler_115,
	(size_t)&interrupt_handler_116,
	(size_t)&interrupt_handler_117,
	(size_t)&interrupt_handler_118,
	(size_t)&interrupt_handler_119,
	(size_t)&interrupt_handler_120,
	(size_t)&interrupt_handler_121,
	(size_t)&interrupt_handler_122,
	(size_t)&interrupt_handler_123,
	(size_t)&interrupt_handler_124,
	(size_t)&interrupt_handler_125,
	(size_t)&interrupt_handler_126,
	(size_t)&interrupt_handler_127,
	(size_t)&interrupt_handler_128,
	(size_t)&interrupt_handler_129,
	(size_t)&interrupt_handler_130,
	(size_t)&interrupt_handler_131,
	(size_t)&interrupt_handler_132,
	(size_t)&interrupt_handler_133,
	(size_t)&interrupt_handler_134,
	(size_t)&interrupt_handler_135,
	(size_t)&interrupt_handler_136,
	(size_t)&interrupt_handler_137,
	(size_t)&interrupt_handler_138,
	(size_t)&interrupt_handler_139,
	(size_t)&interrupt_handler_140,
	(size_t)&interrupt_handler_141,
	(size_t)&interrupt_handler_142,
	(size_t)&interrupt_handler_143,
	(size_t)&interrupt_handler_144,
	(size_t)&interrupt_handler_145,
	(size_t)&interrupt_handler_146,
	(size_t)&interrupt_handler_147,
	(size_t)&interrupt_handler_148,
	(size_t)&interrupt_handler_149,
	(size_t)&interrupt_handler_150,
	(size_t)&interrupt_handler_151,
	(size_t)&interrupt_handler_152,
	(size_t)&interrupt_handler_153,
	(size_t)&interrupt_handler_154,
	(size_t)&interrupt_handler_155,
	(size_t)&interrupt_handler_156,
	(size_t)&interrupt_handler_157,
	(size_t)&interrupt_handler_158,
	(size_t)&interrupt_handler_159,
	(size_t)&interrupt_handler_160,
	(size_t)&interrupt_handler_161,
	(size_t)&interrupt_handler_162,
	(size_t)&interrupt_handler_163,
	(size_t)&interrupt_handler_164,
	(size_t)&interrupt_handler_165,
	(size_t)&interrupt_handler_166,
	(size_t)&interrupt_handler_167,
	(size_t)&interrupt_handler_168,
	(size_t)&interrupt_handler_169,
	(size_t)&interrupt_handler_170,
	(size_t)&interrupt_handler_171,
	(size_t)&interrupt_handler_172,
	(size_t)&interrupt_handler_173,
	(size_t)&interrupt_handler_174,
	(size_t)&interrupt_handler_175,
	(size_t)&interrupt_handler_176,
	(size_t)&interrupt_handler_177,
	(size_t)&interrupt_handler_178,
	(size_t)&interrupt_handler_179,
	(size_t)&interrupt_handler_180,
	(size_t)&interrupt_handler_181,
	(size_t)&interrupt_handler_182,
	(size_t)&interrupt_handler_183,
	(size_t)&interrupt_handler_184,
	(size_t)&interrupt_handler_185,
	(size_t)&interrupt_handler_186,
	(size_t)&interrupt_handler_187,
	(size_t)&interrupt_handler_188,
	(size_t)&interrupt_handler_189,
	(size_t)&interrupt_handler_190,
	(size_t)&interrupt_handler_191,
	(size_t)&interrupt_handler_192,
	(size_t)&interrupt_handler_193,
	(size_t)&interrupt_handler_194,
	(size_t)&interrupt_handler_195,
	(size_t)&interrupt_handler_196,
	(size_t)&interrupt_handler_197,
	(size_t)&interrupt_handler_198,
	(size_t)&interrupt_handler_199,
	(size_t)&interrupt_handler_200,
	(size_t)&interrupt_handler_201,
	(size_t)&interrupt_handler_202,
	(size_t)&interrupt_handler_203,
	(size_t)&interrupt_handler_204,
	(size_t)&interrupt_handler_205,
	(size_t)&interrupt_handler_206,
	(size_t)&interrupt_handler_207,
	(size_t)&interrupt_handler_208,
	(size_t)&interrupt_handler_209,
	(size_t)&interrupt_handler_210,
	(size_t)&interrupt_handler_211,
	(size_t)&interrupt_handler_212,
	(size_t)&interrupt_handler_213,
	(size_t)&interrupt_handler_214,
	(size_t)&interrupt_handler_215,
	(size_t)&interrupt_handler_216,
	(size_t)&interrupt_handler_217,
	(size_t)&interrupt_handler_218,
	(size_t)&interrupt_handler_219,
	(size_t)&interrupt_handler_220,
	(size_t)&interrupt_handler_221,
	(size_t)&interrupt_handler_222,
	(size_t)&interrupt_handler_223,
	(size_t)&interrupt_handler_224,
	(size_t)&interrupt_handler_225,
	(size_t)&interrupt_handler_226,
	(size_t)&interrupt_handler_227,
	(size_t)&interrupt_handler_228,
	(size_t)&interrupt_handler_229,
	(size_t)&interrupt_handler_230,
	(size_t)&interrupt_handler_231,
	(size_t)&interrupt_handler_232,
	(size_t)&interrupt_handler_233,
	(size_t)&interrupt_handler_234,
	(size_t)&interrupt_handler_235,
	(size_t)&interrupt_handler_236,
	(size_t)&interrupt_handler_237,
	(size_t)&interrupt_handler_238,
	(size_t)&interrupt_handler_239,
	(size_t)&interrupt_handler_240,
	(size_t)&interrupt_handler_241,
	(size_t)&interrupt_handler_242,
	(size_t)&interrupt_handler_243,
	(size_t)&interrupt_handler_244,
	(size_t)&interrupt_handler_245,
	(size_t)&interrupt_handler_246,
	(size_t)&interrupt_handler_247,
	(size_t)&interrupt_handler_248,
	(size_t)&interrupt_handler_249,
	(size_t)&interrupt_handler_250,
	(size_t)&interrupt_handler_251,
	(size_t)&interrupt_handler_252,
	(size_t)&interrupt_handler_253,
	(size_t)&interrupt_handler_254,
	(size_t)&interrupt_handler_255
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

void __attribute__((cdecl)) IDT_load(size_t);

void IDT_SetGate(int interrupt, size_t base, uint16_t segmentDescriptor, 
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
        IDT_SetGate(i, (size_t)(interrupt_handlers[i]), 0x08, 0x8E);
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

    IDT_load((size_t)&idt_desc);

}
