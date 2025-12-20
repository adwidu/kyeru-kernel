#include <kernel/descriptor_tables/idt/idt.h>
#include <kernel/descriptor_tables/int_handle/int_handle.h>
#include <kernel/cpuio.h>

#pragma region UGLY PART
#pragma region EXTERNS

extern unsigned int interrupt_handler_0;
extern unsigned int interrupt_handler_1;
extern unsigned int interrupt_handler_2;
extern unsigned int interrupt_handler_3;
extern unsigned int interrupt_handler_4;
extern unsigned int interrupt_handler_5;
extern unsigned int interrupt_handler_6;
extern unsigned int interrupt_handler_7;
extern unsigned int interrupt_handler_8;
extern unsigned int interrupt_handler_9;
extern unsigned int interrupt_handler_10;
extern unsigned int interrupt_handler_11;
extern unsigned int interrupt_handler_12;
extern unsigned int interrupt_handler_13;
extern unsigned int interrupt_handler_14;
extern unsigned int interrupt_handler_15;
extern unsigned int interrupt_handler_16;
extern unsigned int interrupt_handler_17;
extern unsigned int interrupt_handler_18;
extern unsigned int interrupt_handler_19;
extern unsigned int interrupt_handler_20;
extern unsigned int interrupt_handler_21;
extern unsigned int interrupt_handler_22;
extern unsigned int interrupt_handler_23;
extern unsigned int interrupt_handler_24;
extern unsigned int interrupt_handler_25;
extern unsigned int interrupt_handler_26;
extern unsigned int interrupt_handler_27;
extern unsigned int interrupt_handler_28;
extern unsigned int interrupt_handler_29;
extern unsigned int interrupt_handler_30;
extern unsigned int interrupt_handler_31;
extern unsigned int interrupt_handler_32;
extern unsigned int interrupt_handler_33;
extern unsigned int interrupt_handler_34;
extern unsigned int interrupt_handler_35;
extern unsigned int interrupt_handler_36;
extern unsigned int interrupt_handler_37;
extern unsigned int interrupt_handler_38;
extern unsigned int interrupt_handler_39;
extern unsigned int interrupt_handler_40;
extern unsigned int interrupt_handler_41;
extern unsigned int interrupt_handler_42;
extern unsigned int interrupt_handler_43;
extern unsigned int interrupt_handler_44;
extern unsigned int interrupt_handler_45;
extern unsigned int interrupt_handler_46;
extern unsigned int interrupt_handler_47;
extern unsigned int interrupt_handler_48;
extern unsigned int interrupt_handler_49;
extern unsigned int interrupt_handler_50;
extern unsigned int interrupt_handler_51;
extern unsigned int interrupt_handler_52;
extern unsigned int interrupt_handler_53;
extern unsigned int interrupt_handler_54;
extern unsigned int interrupt_handler_55;
extern unsigned int interrupt_handler_56;
extern unsigned int interrupt_handler_57;
extern unsigned int interrupt_handler_58;
extern unsigned int interrupt_handler_59;
extern unsigned int interrupt_handler_60;
extern unsigned int interrupt_handler_61;
extern unsigned int interrupt_handler_62;
extern unsigned int interrupt_handler_63;
extern unsigned int interrupt_handler_64;
extern unsigned int interrupt_handler_65;
extern unsigned int interrupt_handler_66;
extern unsigned int interrupt_handler_67;
extern unsigned int interrupt_handler_68;
extern unsigned int interrupt_handler_68;
extern unsigned int interrupt_handler_70;
extern unsigned int interrupt_handler_71;
extern unsigned int interrupt_handler_72;
extern unsigned int interrupt_handler_73;
extern unsigned int interrupt_handler_74;
extern unsigned int interrupt_handler_75;
extern unsigned int interrupt_handler_76;
extern unsigned int interrupt_handler_77;
extern unsigned int interrupt_handler_78;
extern unsigned int interrupt_handler_79;
extern unsigned int interrupt_handler_80;
extern unsigned int interrupt_handler_81;
extern unsigned int interrupt_handler_82;
extern unsigned int interrupt_handler_83;
extern unsigned int interrupt_handler_84;
extern unsigned int interrupt_handler_85;
extern unsigned int interrupt_handler_86;
extern unsigned int interrupt_handler_87;
extern unsigned int interrupt_handler_88;
extern unsigned int interrupt_handler_89;
extern unsigned int interrupt_handler_90;
extern unsigned int interrupt_handler_91;
extern unsigned int interrupt_handler_92;
extern unsigned int interrupt_handler_93;
extern unsigned int interrupt_handler_94;
extern unsigned int interrupt_handler_95;
extern unsigned int interrupt_handler_96;
extern unsigned int interrupt_handler_97;
extern unsigned int interrupt_handler_98;
extern unsigned int interrupt_handler_99;
extern unsigned int interrupt_handler_100;
extern unsigned int interrupt_handler_101;
extern unsigned int interrupt_handler_102;
extern unsigned int interrupt_handler_103;
extern unsigned int interrupt_handler_104;
extern unsigned int interrupt_handler_105;
extern unsigned int interrupt_handler_106;
extern unsigned int interrupt_handler_107;
extern unsigned int interrupt_handler_108;
extern unsigned int interrupt_handler_109;
extern unsigned int interrupt_handler_110;
extern unsigned int interrupt_handler_111;
extern unsigned int interrupt_handler_112;
extern unsigned int interrupt_handler_113;
extern unsigned int interrupt_handler_114;
extern unsigned int interrupt_handler_115;
extern unsigned int interrupt_handler_116;
extern unsigned int interrupt_handler_117;
extern unsigned int interrupt_handler_118;
extern unsigned int interrupt_handler_119;
extern unsigned int interrupt_handler_120;
extern unsigned int interrupt_handler_121;
extern unsigned int interrupt_handler_122;
extern unsigned int interrupt_handler_123;
extern unsigned int interrupt_handler_124;
extern unsigned int interrupt_handler_125;
extern unsigned int interrupt_handler_126;
extern unsigned int interrupt_handler_127;
extern unsigned int interrupt_handler_128;
extern unsigned int interrupt_handler_129;
extern unsigned int interrupt_handler_130;
extern unsigned int interrupt_handler_131;
extern unsigned int interrupt_handler_132;
extern unsigned int interrupt_handler_133;
extern unsigned int interrupt_handler_134;
extern unsigned int interrupt_handler_135;
extern unsigned int interrupt_handler_136;
extern unsigned int interrupt_handler_137;
extern unsigned int interrupt_handler_138;
extern unsigned int interrupt_handler_139;
extern unsigned int interrupt_handler_140;
extern unsigned int interrupt_handler_141;
extern unsigned int interrupt_handler_142;
extern unsigned int interrupt_handler_143;
extern unsigned int interrupt_handler_144;
extern unsigned int interrupt_handler_145;
extern unsigned int interrupt_handler_146;
extern unsigned int interrupt_handler_147;
extern unsigned int interrupt_handler_148;
extern unsigned int interrupt_handler_149;
extern unsigned int interrupt_handler_150;
extern unsigned int interrupt_handler_151;
extern unsigned int interrupt_handler_152;
extern unsigned int interrupt_handler_153;
extern unsigned int interrupt_handler_154;
extern unsigned int interrupt_handler_155;
extern unsigned int interrupt_handler_156;
extern unsigned int interrupt_handler_157;
extern unsigned int interrupt_handler_158;
extern unsigned int interrupt_handler_159;
extern unsigned int interrupt_handler_160;
extern unsigned int interrupt_handler_161;
extern unsigned int interrupt_handler_162;
extern unsigned int interrupt_handler_163;
extern unsigned int interrupt_handler_164;
extern unsigned int interrupt_handler_165;
extern unsigned int interrupt_handler_166;
extern unsigned int interrupt_handler_167;
extern unsigned int interrupt_handler_168;
extern unsigned int interrupt_handler_169;
extern unsigned int interrupt_handler_170;
extern unsigned int interrupt_handler_171;
extern unsigned int interrupt_handler_172;
extern unsigned int interrupt_handler_173;
extern unsigned int interrupt_handler_174;
extern unsigned int interrupt_handler_175;
extern unsigned int interrupt_handler_176;
extern unsigned int interrupt_handler_177;
extern unsigned int interrupt_handler_178;
extern unsigned int interrupt_handler_179;
extern unsigned int interrupt_handler_180;
extern unsigned int interrupt_handler_181;
extern unsigned int interrupt_handler_182;
extern unsigned int interrupt_handler_183;
extern unsigned int interrupt_handler_184;
extern unsigned int interrupt_handler_185;
extern unsigned int interrupt_handler_186;
extern unsigned int interrupt_handler_187;
extern unsigned int interrupt_handler_188;
extern unsigned int interrupt_handler_189;
extern unsigned int interrupt_handler_190;
extern unsigned int interrupt_handler_191;
extern unsigned int interrupt_handler_192;
extern unsigned int interrupt_handler_193;
extern unsigned int interrupt_handler_194;
extern unsigned int interrupt_handler_195;
extern unsigned int interrupt_handler_196;
extern unsigned int interrupt_handler_197;
extern unsigned int interrupt_handler_198;
extern unsigned int interrupt_handler_199;
extern unsigned int interrupt_handler_200;
extern unsigned int interrupt_handler_201;
extern unsigned int interrupt_handler_202;
extern unsigned int interrupt_handler_203;
extern unsigned int interrupt_handler_204;
extern unsigned int interrupt_handler_205;
extern unsigned int interrupt_handler_206;
extern unsigned int interrupt_handler_207;
extern unsigned int interrupt_handler_208;
extern unsigned int interrupt_handler_209;
extern unsigned int interrupt_handler_210;
extern unsigned int interrupt_handler_211;
extern unsigned int interrupt_handler_212;
extern unsigned int interrupt_handler_213;
extern unsigned int interrupt_handler_214;
extern unsigned int interrupt_handler_215;
extern unsigned int interrupt_handler_216;
extern unsigned int interrupt_handler_217;
extern unsigned int interrupt_handler_218;
extern unsigned int interrupt_handler_219;
extern unsigned int interrupt_handler_220;
extern unsigned int interrupt_handler_221;
extern unsigned int interrupt_handler_222;
extern unsigned int interrupt_handler_223;
extern unsigned int interrupt_handler_224;
extern unsigned int interrupt_handler_225;
extern unsigned int interrupt_handler_226;
extern unsigned int interrupt_handler_227;
extern unsigned int interrupt_handler_228;
extern unsigned int interrupt_handler_229;
extern unsigned int interrupt_handler_230;
extern unsigned int interrupt_handler_231;
extern unsigned int interrupt_handler_232;
extern unsigned int interrupt_handler_233;
extern unsigned int interrupt_handler_234;
extern unsigned int interrupt_handler_235;
extern unsigned int interrupt_handler_236;
extern unsigned int interrupt_handler_237;
extern unsigned int interrupt_handler_238;
extern unsigned int interrupt_handler_239;
extern unsigned int interrupt_handler_240;
extern unsigned int interrupt_handler_241;
extern unsigned int interrupt_handler_242;
extern unsigned int interrupt_handler_243;
extern unsigned int interrupt_handler_244;
extern unsigned int interrupt_handler_245;
extern unsigned int interrupt_handler_246;
extern unsigned int interrupt_handler_247;
extern unsigned int interrupt_handler_248;
extern unsigned int interrupt_handler_249;
extern unsigned int interrupt_handler_250;
extern unsigned int interrupt_handler_251;
extern unsigned int interrupt_handler_252;
extern unsigned int interrupt_handler_253;
extern unsigned int interrupt_handler_254;
extern unsigned int interrupt_handler_255;
#pragma endregion

#pragma region ARRAY
unsigned int interrupt_handlers[256] = {
	(unsigned int)&interrupt_handler_0,
	(unsigned int)&interrupt_handler_1,
	(unsigned int)&interrupt_handler_2,
	(unsigned int)&interrupt_handler_3,
	(unsigned int)&interrupt_handler_4,
	(unsigned int)&interrupt_handler_5,
	(unsigned int)&interrupt_handler_6,
	(unsigned int)&interrupt_handler_7,
	(unsigned int)&interrupt_handler_8,
	(unsigned int)&interrupt_handler_9,
	(unsigned int)&interrupt_handler_10,
	(unsigned int)&interrupt_handler_11,
	(unsigned int)&interrupt_handler_12,
	(unsigned int)&interrupt_handler_13,
	(unsigned int)&interrupt_handler_14,
	(unsigned int)&interrupt_handler_15,
	(unsigned int)&interrupt_handler_16,
	(unsigned int)&interrupt_handler_17,
	(unsigned int)&interrupt_handler_18,
	(unsigned int)&interrupt_handler_19,
	(unsigned int)&interrupt_handler_20,
	(unsigned int)&interrupt_handler_21,
	(unsigned int)&interrupt_handler_22,
	(unsigned int)&interrupt_handler_23,
	(unsigned int)&interrupt_handler_24,
	(unsigned int)&interrupt_handler_25,
	(unsigned int)&interrupt_handler_26,
	(unsigned int)&interrupt_handler_27,
	(unsigned int)&interrupt_handler_28,
	(unsigned int)&interrupt_handler_29,
	(unsigned int)&interrupt_handler_30,
	(unsigned int)&interrupt_handler_31,
	(unsigned int)&interrupt_handler_32,
	(unsigned int)&interrupt_handler_33,
	(unsigned int)&interrupt_handler_34,
	(unsigned int)&interrupt_handler_35,
	(unsigned int)&interrupt_handler_36,
	(unsigned int)&interrupt_handler_37,
	(unsigned int)&interrupt_handler_38,
	(unsigned int)&interrupt_handler_39,
	(unsigned int)&interrupt_handler_40,
	(unsigned int)&interrupt_handler_41,
	(unsigned int)&interrupt_handler_42,
	(unsigned int)&interrupt_handler_43,
	(unsigned int)&interrupt_handler_44,
	(unsigned int)&interrupt_handler_45,
	(unsigned int)&interrupt_handler_46,
	(unsigned int)&interrupt_handler_47,
	(unsigned int)&interrupt_handler_48,
	(unsigned int)&interrupt_handler_49,
	(unsigned int)&interrupt_handler_50,
	(unsigned int)&interrupt_handler_51,
	(unsigned int)&interrupt_handler_52,
	(unsigned int)&interrupt_handler_53,
	(unsigned int)&interrupt_handler_54,
	(unsigned int)&interrupt_handler_55,
	(unsigned int)&interrupt_handler_56,
	(unsigned int)&interrupt_handler_57,
	(unsigned int)&interrupt_handler_58,
	(unsigned int)&interrupt_handler_59,
	(unsigned int)&interrupt_handler_60,
	(unsigned int)&interrupt_handler_61,
	(unsigned int)&interrupt_handler_62,
	(unsigned int)&interrupt_handler_63,
	(unsigned int)&interrupt_handler_64,
	(unsigned int)&interrupt_handler_65,
	(unsigned int)&interrupt_handler_66,
	(unsigned int)&interrupt_handler_67,
	(unsigned int)&interrupt_handler_68,
	(unsigned int)&interrupt_handler_68,
	(unsigned int)&interrupt_handler_70,
	(unsigned int)&interrupt_handler_71,
	(unsigned int)&interrupt_handler_72,
	(unsigned int)&interrupt_handler_73,
	(unsigned int)&interrupt_handler_74,
	(unsigned int)&interrupt_handler_75,
	(unsigned int)&interrupt_handler_76,
	(unsigned int)&interrupt_handler_77,
	(unsigned int)&interrupt_handler_78,
	(unsigned int)&interrupt_handler_79,
	(unsigned int)&interrupt_handler_80,
	(unsigned int)&interrupt_handler_81,
	(unsigned int)&interrupt_handler_82,
	(unsigned int)&interrupt_handler_83,
	(unsigned int)&interrupt_handler_84,
	(unsigned int)&interrupt_handler_85,
	(unsigned int)&interrupt_handler_86,
	(unsigned int)&interrupt_handler_87,
	(unsigned int)&interrupt_handler_88,
	(unsigned int)&interrupt_handler_89,
	(unsigned int)&interrupt_handler_90,
	(unsigned int)&interrupt_handler_91,
	(unsigned int)&interrupt_handler_92,
	(unsigned int)&interrupt_handler_93,
	(unsigned int)&interrupt_handler_94,
	(unsigned int)&interrupt_handler_95,
	(unsigned int)&interrupt_handler_96,
	(unsigned int)&interrupt_handler_97,
	(unsigned int)&interrupt_handler_98,
	(unsigned int)&interrupt_handler_99,
	(unsigned int)&interrupt_handler_100,
	(unsigned int)&interrupt_handler_101,
	(unsigned int)&interrupt_handler_102,
	(unsigned int)&interrupt_handler_103,
	(unsigned int)&interrupt_handler_104,
	(unsigned int)&interrupt_handler_105,
	(unsigned int)&interrupt_handler_106,
	(unsigned int)&interrupt_handler_107,
	(unsigned int)&interrupt_handler_108,
	(unsigned int)&interrupt_handler_109,
	(unsigned int)&interrupt_handler_110,
	(unsigned int)&interrupt_handler_111,
	(unsigned int)&interrupt_handler_112,
	(unsigned int)&interrupt_handler_113,
	(unsigned int)&interrupt_handler_114,
	(unsigned int)&interrupt_handler_115,
	(unsigned int)&interrupt_handler_116,
	(unsigned int)&interrupt_handler_117,
	(unsigned int)&interrupt_handler_118,
	(unsigned int)&interrupt_handler_119,
	(unsigned int)&interrupt_handler_120,
	(unsigned int)&interrupt_handler_121,
	(unsigned int)&interrupt_handler_122,
	(unsigned int)&interrupt_handler_123,
	(unsigned int)&interrupt_handler_124,
	(unsigned int)&interrupt_handler_125,
	(unsigned int)&interrupt_handler_126,
	(unsigned int)&interrupt_handler_127,
	(unsigned int)&interrupt_handler_128,
	(unsigned int)&interrupt_handler_129,
	(unsigned int)&interrupt_handler_130,
	(unsigned int)&interrupt_handler_131,
	(unsigned int)&interrupt_handler_132,
	(unsigned int)&interrupt_handler_133,
	(unsigned int)&interrupt_handler_134,
	(unsigned int)&interrupt_handler_135,
	(unsigned int)&interrupt_handler_136,
	(unsigned int)&interrupt_handler_137,
	(unsigned int)&interrupt_handler_138,
	(unsigned int)&interrupt_handler_139,
	(unsigned int)&interrupt_handler_140,
	(unsigned int)&interrupt_handler_141,
	(unsigned int)&interrupt_handler_142,
	(unsigned int)&interrupt_handler_143,
	(unsigned int)&interrupt_handler_144,
	(unsigned int)&interrupt_handler_145,
	(unsigned int)&interrupt_handler_146,
	(unsigned int)&interrupt_handler_147,
	(unsigned int)&interrupt_handler_148,
	(unsigned int)&interrupt_handler_149,
	(unsigned int)&interrupt_handler_150,
	(unsigned int)&interrupt_handler_151,
	(unsigned int)&interrupt_handler_152,
	(unsigned int)&interrupt_handler_153,
	(unsigned int)&interrupt_handler_154,
	(unsigned int)&interrupt_handler_155,
	(unsigned int)&interrupt_handler_156,
	(unsigned int)&interrupt_handler_157,
	(unsigned int)&interrupt_handler_158,
	(unsigned int)&interrupt_handler_159,
	(unsigned int)&interrupt_handler_160,
	(unsigned int)&interrupt_handler_161,
	(unsigned int)&interrupt_handler_162,
	(unsigned int)&interrupt_handler_163,
	(unsigned int)&interrupt_handler_164,
	(unsigned int)&interrupt_handler_165,
	(unsigned int)&interrupt_handler_166,
	(unsigned int)&interrupt_handler_167,
	(unsigned int)&interrupt_handler_168,
	(unsigned int)&interrupt_handler_169,
	(unsigned int)&interrupt_handler_170,
	(unsigned int)&interrupt_handler_171,
	(unsigned int)&interrupt_handler_172,
	(unsigned int)&interrupt_handler_173,
	(unsigned int)&interrupt_handler_174,
	(unsigned int)&interrupt_handler_175,
	(unsigned int)&interrupt_handler_176,
	(unsigned int)&interrupt_handler_177,
	(unsigned int)&interrupt_handler_178,
	(unsigned int)&interrupt_handler_179,
	(unsigned int)&interrupt_handler_180,
	(unsigned int)&interrupt_handler_181,
	(unsigned int)&interrupt_handler_182,
	(unsigned int)&interrupt_handler_183,
	(unsigned int)&interrupt_handler_184,
	(unsigned int)&interrupt_handler_185,
	(unsigned int)&interrupt_handler_186,
	(unsigned int)&interrupt_handler_187,
	(unsigned int)&interrupt_handler_188,
	(unsigned int)&interrupt_handler_189,
	(unsigned int)&interrupt_handler_190,
	(unsigned int)&interrupt_handler_191,
	(unsigned int)&interrupt_handler_192,
	(unsigned int)&interrupt_handler_193,
	(unsigned int)&interrupt_handler_194,
	(unsigned int)&interrupt_handler_195,
	(unsigned int)&interrupt_handler_196,
	(unsigned int)&interrupt_handler_197,
	(unsigned int)&interrupt_handler_198,
	(unsigned int)&interrupt_handler_199,
	(unsigned int)&interrupt_handler_200,
	(unsigned int)&interrupt_handler_201,
	(unsigned int)&interrupt_handler_202,
	(unsigned int)&interrupt_handler_203,
	(unsigned int)&interrupt_handler_204,
	(unsigned int)&interrupt_handler_205,
	(unsigned int)&interrupt_handler_206,
	(unsigned int)&interrupt_handler_207,
	(unsigned int)&interrupt_handler_208,
	(unsigned int)&interrupt_handler_209,
	(unsigned int)&interrupt_handler_210,
	(unsigned int)&interrupt_handler_211,
	(unsigned int)&interrupt_handler_212,
	(unsigned int)&interrupt_handler_213,
	(unsigned int)&interrupt_handler_214,
	(unsigned int)&interrupt_handler_215,
	(unsigned int)&interrupt_handler_216,
	(unsigned int)&interrupt_handler_217,
	(unsigned int)&interrupt_handler_218,
	(unsigned int)&interrupt_handler_219,
	(unsigned int)&interrupt_handler_220,
	(unsigned int)&interrupt_handler_221,
	(unsigned int)&interrupt_handler_222,
	(unsigned int)&interrupt_handler_223,
	(unsigned int)&interrupt_handler_224,
	(unsigned int)&interrupt_handler_225,
	(unsigned int)&interrupt_handler_226,
	(unsigned int)&interrupt_handler_227,
	(unsigned int)&interrupt_handler_228,
	(unsigned int)&interrupt_handler_229,
	(unsigned int)&interrupt_handler_230,
	(unsigned int)&interrupt_handler_231,
	(unsigned int)&interrupt_handler_232,
	(unsigned int)&interrupt_handler_233,
	(unsigned int)&interrupt_handler_234,
	(unsigned int)&interrupt_handler_235,
	(unsigned int)&interrupt_handler_236,
	(unsigned int)&interrupt_handler_237,
	(unsigned int)&interrupt_handler_238,
	(unsigned int)&interrupt_handler_239,
	(unsigned int)&interrupt_handler_240,
	(unsigned int)&interrupt_handler_241,
	(unsigned int)&interrupt_handler_242,
	(unsigned int)&interrupt_handler_243,
	(unsigned int)&interrupt_handler_244,
	(unsigned int)&interrupt_handler_245,
	(unsigned int)&interrupt_handler_246,
	(unsigned int)&interrupt_handler_247,
	(unsigned int)&interrupt_handler_248,
	(unsigned int)&interrupt_handler_249,
	(unsigned int)&interrupt_handler_250,
	(unsigned int)&interrupt_handler_251,
	(unsigned int)&interrupt_handler_252,
	(unsigned int)&interrupt_handler_253,
	(unsigned int)&interrupt_handler_254,
	(unsigned int)&interrupt_handler_255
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


struct IDT_entry __attribute__((aligned(16))) idt[256];
struct IDT_descriptor idt_desc;

void __attribute__((cdecl)) IDT_load(unsigned int);

void IDT_SetGate(int interrupt, unsigned int base, unsigned short segmentDescriptor, unsigned char flags){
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
        IDT_SetGate(i, (unsigned int)(interrupt_handlers[i]), 0x08, 0x8E);

    }
	int_init_call_hook_array();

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

    IDT_load((unsigned int)&idt_desc);

}
