
iso/boot/kernel.elf:     file format elf32-i386


Disassembly of section .multiboot:

00100000 <.multiboot>:
  100000:	02 b0 ad 1b 01 00    	add    dh,BYTE PTR [eax+0x11bad]
  100006:	00 00                	add    BYTE PTR [eax],al
  100008:	fd                   	std
  100009:	4f                   	dec    edi
  10000a:	52                   	push   edx
  10000b:	e4                   	.byte 0xe4

Disassembly of section .boot:

00100010 <loader>:
  100010:	fa                   	cli
  100011:	bc 00 40 10 00       	mov    esp,0x104000
  100016:	50                   	push   eax
  100017:	53                   	push   ebx
  100018:	e8 02 00 00 00       	call   10001f <Start>
  10001d:	eb fe                	jmp    10001d <loader+0xd>

0010001f <Start>:
  10001f:	55                   	push   ebp
  100020:	89 e5                	mov    ebp,esp
  100022:	83 ec 28             	sub    esp,0x28
  100025:	e8 7a 14 00 00       	call   1014a4 <b_GDT_Initialize>
  10002a:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  10002d:	a3 04 40 10 00       	mov    ds:0x104004,eax
  100032:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100035:	a3 00 40 10 00       	mov    ds:0x104000,eax
  10003a:	a1 04 40 10 00       	mov    eax,ds:0x104004
  10003f:	3d 02 b0 ad 2b       	cmp    eax,0x2badb002
  100044:	0f 84 95 00 00 00    	je     1000df <Start+0xc0>
  10004a:	c7 45 e8 00 80 0b 00 	mov    DWORD PTR [ebp-0x18],0xb8000
  100051:	c6 45 e7 ff          	mov    BYTE PTR [ebp-0x19],0xff
  100055:	0f b6 45 e7          	movzx  eax,BYTE PTR [ebp-0x19]
  100059:	c1 e0 08             	shl    eax,0x8
  10005c:	66 89 45 e4          	mov    WORD PTR [ebp-0x1c],ax
  100060:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
  100067:	eb 24                	jmp    10008d <Start+0x6e>
  100069:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  10006c:	8d 14 00             	lea    edx,[eax+eax*1]
  10006f:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
  100072:	01 d0                	add    eax,edx
  100074:	0f b7 00             	movzx  eax,WORD PTR [eax]
  100077:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
  10007a:	8d 0c 12             	lea    ecx,[edx+edx*1]
  10007d:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
  100080:	01 ca                	add    edx,ecx
  100082:	66 0b 45 e4          	or     ax,WORD PTR [ebp-0x1c]
  100086:	66 89 02             	mov    WORD PTR [edx],ax
  100089:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
  10008d:	81 7d f4 cf 07 00 00 	cmp    DWORD PTR [ebp-0xc],0x7cf
  100094:	7e d3                	jle    100069 <Start+0x4a>
  100096:	c6 45 e7 40          	mov    BYTE PTR [ebp-0x19],0x40
  10009a:	0f b6 45 e7          	movzx  eax,BYTE PTR [ebp-0x19]
  10009e:	c1 e0 08             	shl    eax,0x8
  1000a1:	0c ff                	or     al,0xff
  1000a3:	66 89 45 e4          	mov    WORD PTR [ebp-0x1c],ax
  1000a7:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
  1000ae:	eb 24                	jmp    1000d4 <Start+0xb5>
  1000b0:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  1000b3:	8d 14 00             	lea    edx,[eax+eax*1]
  1000b6:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
  1000b9:	01 d0                	add    eax,edx
  1000bb:	0f b7 00             	movzx  eax,WORD PTR [eax]
  1000be:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  1000c1:	8d 0c 12             	lea    ecx,[edx+edx*1]
  1000c4:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
  1000c7:	01 ca                	add    edx,ecx
  1000c9:	66 23 45 e4          	and    ax,WORD PTR [ebp-0x1c]
  1000cd:	66 89 02             	mov    WORD PTR [edx],ax
  1000d0:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
  1000d4:	81 7d f0 cf 07 00 00 	cmp    DWORD PTR [ebp-0x10],0x7cf
  1000db:	7e d3                	jle    1000b0 <Start+0x91>
  1000dd:	eb fe                	jmp    1000dd <Start+0xbe>
  1000df:	e8 ef 0e 00 00       	call   100fd3 <b_sc_clear>
  1000e4:	83 ec 08             	sub    esp,0x8
  1000e7:	68 fc 1b 10 00       	push   0x101bfc
  1000ec:	68 05 1c 10 00       	push   0x101c05
  1000f1:	e8 df 0f 00 00       	call   1010d5 <b_sc_kprintf>
  1000f6:	83 c4 10             	add    esp,0x10
  1000f9:	83 ec 08             	sub    esp,0x8
  1000fc:	68 10 1c 10 00       	push   0x101c10
  100101:	68 3d 1c 10 00       	push   0x101c3d
  100106:	e8 ca 0f 00 00       	call   1010d5 <b_sc_kprintf>
  10010b:	83 c4 10             	add    esp,0x10
  10010e:	a1 00 40 10 00       	mov    eax,ds:0x104000
  100113:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
  100116:	c1 e8 0a             	shr    eax,0xa
  100119:	89 c1                	mov    ecx,eax
  10011b:	a1 00 40 10 00       	mov    eax,ds:0x104000
  100120:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
  100123:	8b 15 00 40 10 00    	mov    edx,DWORD PTR ds:0x104000
  100129:	8b 52 08             	mov    edx,DWORD PTR [edx+0x8]
  10012c:	c1 e2 0a             	shl    edx,0xa
  10012f:	51                   	push   ecx
  100130:	50                   	push   eax
  100131:	52                   	push   edx
  100132:	68 4c 1c 10 00       	push   0x101c4c
  100137:	e8 99 0f 00 00       	call   1010d5 <b_sc_kprintf>
  10013c:	83 c4 10             	add    esp,0x10
  10013f:	a1 00 40 10 00       	mov    eax,ds:0x104000
  100144:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
  100147:	3d ff 3f 00 00       	cmp    eax,0x3fff
  10014c:	0f 87 72 01 00 00    	ja     1002c4 <Start+0x2a5>
  100152:	83 ec 0c             	sub    esp,0xc
  100155:	68 80 1c 10 00       	push   0x101c80
  10015a:	e8 76 0f 00 00       	call   1010d5 <b_sc_kprintf>
  10015f:	83 c4 10             	add    esp,0x10
  100162:	83 ec 0c             	sub    esp,0xc
  100165:	68 c3 1c 10 00       	push   0x101cc3
  10016a:	e8 66 0f 00 00       	call   1010d5 <b_sc_kprintf>
  10016f:	83 c4 10             	add    esp,0x10
  100172:	83 ec 0c             	sub    esp,0xc
  100175:	68 e0 1c 10 00       	push   0x101ce0
  10017a:	e8 56 0f 00 00       	call   1010d5 <b_sc_kprintf>
  10017f:	83 c4 10             	add    esp,0x10
  100182:	83 ec 0c             	sub    esp,0xc
  100185:	68 24 1d 10 00       	push   0x101d24
  10018a:	e8 46 0f 00 00       	call   1010d5 <b_sc_kprintf>
  10018f:	83 c4 10             	add    esp,0x10
  100192:	83 ec 0c             	sub    esp,0xc
  100195:	68 4c 1d 10 00       	push   0x101d4c
  10019a:	e8 36 0f 00 00       	call   1010d5 <b_sc_kprintf>
  10019f:	83 c4 10             	add    esp,0x10
  1001a2:	83 ec 0c             	sub    esp,0xc
  1001a5:	68 50 1d 10 00       	push   0x101d50
  1001aa:	e8 26 0f 00 00       	call   1010d5 <b_sc_kprintf>
  1001af:	83 c4 10             	add    esp,0x10
  1001b2:	83 ec 0c             	sub    esp,0xc
  1001b5:	68 84 1d 10 00       	push   0x101d84
  1001ba:	e8 16 0f 00 00       	call   1010d5 <b_sc_kprintf>
  1001bf:	83 c4 10             	add    esp,0x10
  1001c2:	83 ec 0c             	sub    esp,0xc
  1001c5:	68 b5 1d 10 00       	push   0x101db5
  1001ca:	e8 06 0f 00 00       	call   1010d5 <b_sc_kprintf>
  1001cf:	83 c4 10             	add    esp,0x10
  1001d2:	83 ec 0c             	sub    esp,0xc
  1001d5:	68 4c 1d 10 00       	push   0x101d4c
  1001da:	e8 f6 0e 00 00       	call   1010d5 <b_sc_kprintf>
  1001df:	83 c4 10             	add    esp,0x10
  1001e2:	83 ec 0c             	sub    esp,0xc
  1001e5:	68 cd 1d 10 00       	push   0x101dcd
  1001ea:	e8 e6 0e 00 00       	call   1010d5 <b_sc_kprintf>
  1001ef:	83 c4 10             	add    esp,0x10
  1001f2:	83 ec 0c             	sub    esp,0xc
  1001f5:	68 e4 1d 10 00       	push   0x101de4
  1001fa:	e8 d6 0e 00 00       	call   1010d5 <b_sc_kprintf>
  1001ff:	83 c4 10             	add    esp,0x10
  100202:	83 ec 0c             	sub    esp,0xc
  100205:	68 18 1e 10 00       	push   0x101e18
  10020a:	e8 c6 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10020f:	83 c4 10             	add    esp,0x10
  100212:	83 ec 0c             	sub    esp,0xc
  100215:	68 4c 1d 10 00       	push   0x101d4c
  10021a:	e8 b6 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10021f:	83 c4 10             	add    esp,0x10
  100222:	83 ec 0c             	sub    esp,0xc
  100225:	68 4c 1e 10 00       	push   0x101e4c
  10022a:	e8 a6 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10022f:	83 c4 10             	add    esp,0x10
  100232:	83 ec 0c             	sub    esp,0xc
  100235:	68 70 1e 10 00       	push   0x101e70
  10023a:	e8 96 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10023f:	83 c4 10             	add    esp,0x10
  100242:	83 ec 0c             	sub    esp,0xc
  100245:	68 b4 1e 10 00       	push   0x101eb4
  10024a:	e8 86 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10024f:	83 c4 10             	add    esp,0x10
  100252:	83 ec 0c             	sub    esp,0xc
  100255:	68 e6 1e 10 00       	push   0x101ee6
  10025a:	e8 76 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10025f:	83 c4 10             	add    esp,0x10
  100262:	83 ec 0c             	sub    esp,0xc
  100265:	68 4c 1d 10 00       	push   0x101d4c
  10026a:	e8 66 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10026f:	83 c4 10             	add    esp,0x10
  100272:	83 ec 0c             	sub    esp,0xc
  100275:	68 02 1f 10 00       	push   0x101f02
  10027a:	e8 56 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10027f:	83 c4 10             	add    esp,0x10
  100282:	83 ec 0c             	sub    esp,0xc
  100285:	68 20 1f 10 00       	push   0x101f20
  10028a:	e8 46 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10028f:	83 c4 10             	add    esp,0x10
  100292:	83 ec 0c             	sub    esp,0xc
  100295:	68 4c 1d 10 00       	push   0x101d4c
  10029a:	e8 36 0e 00 00       	call   1010d5 <b_sc_kprintf>
  10029f:	83 c4 10             	add    esp,0x10
  1002a2:	83 ec 0c             	sub    esp,0xc
  1002a5:	68 30 1f 10 00       	push   0x101f30
  1002aa:	e8 26 0e 00 00       	call   1010d5 <b_sc_kprintf>
  1002af:	83 c4 10             	add    esp,0x10
  1002b2:	83 ec 0c             	sub    esp,0xc
  1002b5:	68 70 1f 10 00       	push   0x101f70
  1002ba:	e8 16 0e 00 00       	call   1010d5 <b_sc_kprintf>
  1002bf:	83 c4 10             	add    esp,0x10
  1002c2:	eb fe                	jmp    1002c2 <Start+0x2a3>
  1002c4:	a1 00 40 10 00       	mov    eax,ds:0x104000
  1002c9:	83 ec 0c             	sub    esp,0xc
  1002cc:	50                   	push   eax
  1002cd:	e8 ab 12 00 00       	call   10157d <b_mmu_init>
  1002d2:	83 c4 10             	add    esp,0x10
  1002d5:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
  1002d8:	83 ec 0c             	sub    esp,0xc
  1002db:	68 4c 1d 10 00       	push   0x101d4c
  1002e0:	e8 f0 0d 00 00       	call   1010d5 <b_sc_kprintf>
  1002e5:	83 c4 10             	add    esp,0x10
  1002e8:	83 ec 0c             	sub    esp,0xc
  1002eb:	68 b0 1f 10 00       	push   0x101fb0
  1002f0:	e8 e0 0d 00 00       	call   1010d5 <b_sc_kprintf>
  1002f5:	83 c4 10             	add    esp,0x10
  1002f8:	b8 76 33 00 c0       	mov    eax,0xc0003376
  1002fd:	8b 00                	mov    eax,DWORD PTR [eax]
  1002ff:	3d 55 89 e5 83       	cmp    eax,0x83e58955
  100304:	75 26                	jne    10032c <Start+0x30d>
  100306:	83 ec 0c             	sub    esp,0xc
  100309:	68 ec 1f 10 00       	push   0x101fec
  10030e:	e8 c2 0d 00 00       	call   1010d5 <b_sc_kprintf>
  100313:	83 c4 10             	add    esp,0x10
  100316:	a1 00 40 10 00       	mov    eax,ds:0x104000
  10031b:	83 ec 08             	sub    esp,0x8
  10031e:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
  100321:	50                   	push   eax
  100322:	e8 4f 30 f0 bf       	call   c0003376 <kMain>
  100327:	83 c4 10             	add    esp,0x10
  10032a:	eb 20                	jmp    10034c <Start+0x32d>
  10032c:	83 ec 0c             	sub    esp,0xc
  10032f:	68 14 20 10 00       	push   0x102014
  100334:	e8 9c 0d 00 00       	call   1010d5 <b_sc_kprintf>
  100339:	83 c4 10             	add    esp,0x10
  10033c:	83 ec 0c             	sub    esp,0xc
  10033f:	68 48 20 10 00       	push   0x102048
  100344:	e8 8c 0d 00 00       	call   1010d5 <b_sc_kprintf>
  100349:	83 c4 10             	add    esp,0x10
  10034c:	eb fe                	jmp    10034c <Start+0x32d>

0010034e <b_inb>:
  10034e:	55                   	push   ebp
  10034f:	89 e5                	mov    ebp,esp
  100351:	83 ec 14             	sub    esp,0x14
  100354:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100357:	66 89 45 ec          	mov    WORD PTR [ebp-0x14],ax
  10035b:	0f b7 45 ec          	movzx  eax,WORD PTR [ebp-0x14]
  10035f:	89 c2                	mov    edx,eax
  100361:	ec                   	in     al,dx
  100362:	88 45 ff             	mov    BYTE PTR [ebp-0x1],al
  100365:	0f b6 45 ff          	movzx  eax,BYTE PTR [ebp-0x1]
  100369:	c9                   	leave
  10036a:	c3                   	ret

0010036b <b_outb>:
  10036b:	55                   	push   ebp
  10036c:	89 e5                	mov    ebp,esp
  10036e:	83 ec 08             	sub    esp,0x8
  100371:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
  100374:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  100377:	66 89 55 fc          	mov    WORD PTR [ebp-0x4],dx
  10037b:	88 45 f8             	mov    BYTE PTR [ebp-0x8],al
  10037e:	0f b6 45 f8          	movzx  eax,BYTE PTR [ebp-0x8]
  100382:	0f b7 55 fc          	movzx  edx,WORD PTR [ebp-0x4]
  100386:	ee                   	out    dx,al
  100387:	90                   	nop
  100388:	c9                   	leave
  100389:	c3                   	ret

0010038a <b_inw>:
  10038a:	55                   	push   ebp
  10038b:	89 e5                	mov    ebp,esp
  10038d:	83 ec 14             	sub    esp,0x14
  100390:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100393:	66 89 45 ec          	mov    WORD PTR [ebp-0x14],ax
  100397:	0f b7 45 ec          	movzx  eax,WORD PTR [ebp-0x14]
  10039b:	89 c2                	mov    edx,eax
  10039d:	66 ed                	in     ax,dx
  10039f:	66 89 45 fe          	mov    WORD PTR [ebp-0x2],ax
  1003a3:	0f b7 45 fe          	movzx  eax,WORD PTR [ebp-0x2]
  1003a7:	c9                   	leave
  1003a8:	c3                   	ret

001003a9 <b_outw>:
  1003a9:	55                   	push   ebp
  1003aa:	89 e5                	mov    ebp,esp
  1003ac:	83 ec 08             	sub    esp,0x8
  1003af:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
  1003b2:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  1003b5:	66 89 55 fc          	mov    WORD PTR [ebp-0x4],dx
  1003b9:	66 89 45 f8          	mov    WORD PTR [ebp-0x8],ax
  1003bd:	0f b7 45 f8          	movzx  eax,WORD PTR [ebp-0x8]
  1003c1:	0f b7 55 fc          	movzx  edx,WORD PTR [ebp-0x4]
  1003c5:	66 ef                	out    dx,ax
  1003c7:	90                   	nop
  1003c8:	c9                   	leave
  1003c9:	c3                   	ret

001003ca <b_io_wait>:
  1003ca:	55                   	push   ebp
  1003cb:	89 e5                	mov    ebp,esp
  1003cd:	6a 00                	push   0x0
  1003cf:	68 80 00 00 00       	push   0x80
  1003d4:	e8 92 ff ff ff       	call   10036b <b_outb>
  1003d9:	83 c4 08             	add    esp,0x8
  1003dc:	90                   	nop
  1003dd:	c9                   	leave
  1003de:	c3                   	ret

001003df <b_sc_get_cursor_position>:
  1003df:	55                   	push   ebp
  1003e0:	89 e5                	mov    ebp,esp
  1003e2:	0f b7 05 08 40 10 00 	movzx  eax,WORD PTR ds:0x104008
  1003e9:	5d                   	pop    ebp
  1003ea:	c3                   	ret

001003eb <b_sc_print_char>:
  1003eb:	55                   	push   ebp
  1003ec:	89 e5                	mov    ebp,esp
  1003ee:	83 ec 14             	sub    esp,0x14
  1003f1:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1003f4:	88 45 ec             	mov    BYTE PTR [ebp-0x14],al
  1003f7:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
  1003fa:	89 d0                	mov    eax,edx
  1003fc:	c1 e0 02             	shl    eax,0x2
  1003ff:	01 d0                	add    eax,edx
  100401:	c1 e0 04             	shl    eax,0x4
  100404:	89 c2                	mov    edx,eax
  100406:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  100409:	01 d0                	add    eax,edx
  10040b:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  10040e:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
  100411:	89 c2                	mov    edx,eax
  100413:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
  100416:	09 d0                	or     eax,edx
  100418:	88 45 fb             	mov    BYTE PTR [ebp-0x5],al
  10041b:	c7 45 f4 00 80 0b 00 	mov    DWORD PTR [ebp-0xc],0xb8000
  100422:	0f b6 45 fb          	movzx  eax,BYTE PTR [ebp-0x5]
  100426:	c1 e0 08             	shl    eax,0x8
  100429:	89 c2                	mov    edx,eax
  10042b:	66 0f be 45 ec       	movsx  ax,BYTE PTR [ebp-0x14]
  100430:	09 d0                	or     eax,edx
  100432:	66 89 45 f2          	mov    WORD PTR [ebp-0xe],ax
  100436:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100439:	8d 14 00             	lea    edx,[eax+eax*1]
  10043c:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  10043f:	01 c2                	add    edx,eax
  100441:	0f b7 45 f2          	movzx  eax,WORD PTR [ebp-0xe]
  100445:	66 89 02             	mov    WORD PTR [edx],ax
  100448:	90                   	nop
  100449:	c9                   	leave
  10044a:	c3                   	ret

0010044b <b_sc_print_char_at_cursor>:
  10044b:	55                   	push   ebp
  10044c:	89 e5                	mov    ebp,esp
  10044e:	83 ec 28             	sub    esp,0x28
  100451:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100454:	88 45 e4             	mov    BYTE PTR [ebp-0x1c],al
  100457:	0f b7 05 08 40 10 00 	movzx  eax,WORD PTR ds:0x104008
  10045e:	0f b7 c0             	movzx  eax,ax
  100461:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  100464:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  100467:	89 c2                	mov    edx,eax
  100469:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
  10046c:	09 d0                	or     eax,edx
  10046e:	88 45 f3             	mov    BYTE PTR [ebp-0xd],al
  100471:	c7 45 ec 00 80 0b 00 	mov    DWORD PTR [ebp-0x14],0xb8000
  100478:	0f b6 45 f3          	movzx  eax,BYTE PTR [ebp-0xd]
  10047c:	c1 e0 08             	shl    eax,0x8
  10047f:	89 c2                	mov    edx,eax
  100481:	66 0f be 45 e4       	movsx  ax,BYTE PTR [ebp-0x1c]
  100486:	09 d0                	or     eax,edx
  100488:	66 89 45 ea          	mov    WORD PTR [ebp-0x16],ax
  10048c:	0f be 45 e4          	movsx  eax,BYTE PTR [ebp-0x1c]
  100490:	83 f8 0a             	cmp    eax,0xa
  100493:	74 11                	je     1004a6 <b_sc_print_char_at_cursor+0x5b>
  100495:	83 f8 0a             	cmp    eax,0xa
  100498:	7f 7a                	jg     100514 <b_sc_print_char_at_cursor+0xc9>
  10049a:	83 f8 08             	cmp    eax,0x8
  10049d:	74 31                	je     1004d0 <b_sc_print_char_at_cursor+0x85>
  10049f:	83 f8 09             	cmp    eax,0x9
  1004a2:	74 47                	je     1004eb <b_sc_print_char_at_cursor+0xa0>
  1004a4:	eb 6e                	jmp    100514 <b_sc_print_char_at_cursor+0xc9>
  1004a6:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
  1004a9:	ba cd cc cc cc       	mov    edx,0xcccccccd
  1004ae:	89 c8                	mov    eax,ecx
  1004b0:	f7 e2                	mul    edx
  1004b2:	c1 ea 06             	shr    edx,0x6
  1004b5:	89 d0                	mov    eax,edx
  1004b7:	c1 e0 02             	shl    eax,0x2
  1004ba:	01 d0                	add    eax,edx
  1004bc:	c1 e0 04             	shl    eax,0x4
  1004bf:	29 c1                	sub    ecx,eax
  1004c1:	89 ca                	mov    edx,ecx
  1004c3:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1004c6:	29 d0                	sub    eax,edx
  1004c8:	83 c0 4f             	add    eax,0x4f
  1004cb:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  1004ce:	eb 57                	jmp    100527 <b_sc_print_char_at_cursor+0xdc>
  1004d0:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1004d3:	05 ff ff ff 7f       	add    eax,0x7fffffff
  1004d8:	8d 14 00             	lea    edx,[eax+eax*1]
  1004db:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  1004de:	01 d0                	add    eax,edx
  1004e0:	66 c7 00 20 0f       	mov    WORD PTR [eax],0xf20
  1004e5:	83 6d f4 02          	sub    DWORD PTR [ebp-0xc],0x2
  1004e9:	eb 3c                	jmp    100527 <b_sc_print_char_at_cursor+0xdc>
  1004eb:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1004ee:	8d 14 00             	lea    edx,[eax+eax*1]
  1004f1:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  1004f4:	01 d0                	add    eax,edx
  1004f6:	66 c7 00 20 0f       	mov    WORD PTR [eax],0xf20
  1004fb:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1004fe:	83 c0 01             	add    eax,0x1
  100501:	8d 14 00             	lea    edx,[eax+eax*1]
  100504:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  100507:	01 d0                	add    eax,edx
  100509:	66 c7 00 20 0f       	mov    WORD PTR [eax],0xf20
  10050e:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
  100512:	eb 13                	jmp    100527 <b_sc_print_char_at_cursor+0xdc>
  100514:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100517:	8d 14 00             	lea    edx,[eax+eax*1]
  10051a:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  10051d:	01 c2                	add    edx,eax
  10051f:	0f b7 45 ea          	movzx  eax,WORD PTR [ebp-0x16]
  100523:	66 89 02             	mov    WORD PTR [edx],ax
  100526:	90                   	nop
  100527:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
  10052b:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  10052e:	66 a3 08 40 10 00    	mov    ds:0x104008,ax
  100534:	83 ec 08             	sub    esp,0x8
  100537:	6a 0e                	push   0xe
  100539:	68 d4 03 00 00       	push   0x3d4
  10053e:	e8 28 fe ff ff       	call   10036b <b_outb>
  100543:	83 c4 10             	add    esp,0x10
  100546:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100549:	c1 e8 08             	shr    eax,0x8
  10054c:	0f b6 c0             	movzx  eax,al
  10054f:	83 ec 08             	sub    esp,0x8
  100552:	50                   	push   eax
  100553:	68 d5 03 00 00       	push   0x3d5
  100558:	e8 0e fe ff ff       	call   10036b <b_outb>
  10055d:	83 c4 10             	add    esp,0x10
  100560:	83 ec 08             	sub    esp,0x8
  100563:	6a 0f                	push   0xf
  100565:	68 d4 03 00 00       	push   0x3d4
  10056a:	e8 fc fd ff ff       	call   10036b <b_outb>
  10056f:	83 c4 10             	add    esp,0x10
  100572:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100575:	0f b6 c0             	movzx  eax,al
  100578:	83 ec 08             	sub    esp,0x8
  10057b:	50                   	push   eax
  10057c:	68 d5 03 00 00       	push   0x3d5
  100581:	e8 e5 fd ff ff       	call   10036b <b_outb>
  100586:	83 c4 10             	add    esp,0x10
  100589:	90                   	nop
  10058a:	c9                   	leave
  10058b:	c3                   	ret

0010058c <b_sc_print_string>:
  10058c:	55                   	push   ebp
  10058d:	89 e5                	mov    ebp,esp
  10058f:	83 ec 20             	sub    esp,0x20
  100592:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
  100595:	89 d0                	mov    eax,edx
  100597:	c1 e0 02             	shl    eax,0x2
  10059a:	01 d0                	add    eax,edx
  10059c:	c1 e0 04             	shl    eax,0x4
  10059f:	89 c2                	mov    edx,eax
  1005a1:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  1005a4:	01 d0                	add    eax,edx
  1005a6:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  1005a9:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
  1005ac:	89 c2                	mov    edx,eax
  1005ae:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
  1005b1:	09 d0                	or     eax,edx
  1005b3:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
  1005b6:	c7 45 f0 00 80 0b 00 	mov    DWORD PTR [ebp-0x10],0xb8000
  1005bd:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
  1005c4:	eb 6a                	jmp    100630 <b_sc_print_string+0xa4>
  1005c6:	0f b6 45 f7          	movzx  eax,BYTE PTR [ebp-0x9]
  1005ca:	c1 e0 08             	shl    eax,0x8
  1005cd:	89 c1                	mov    ecx,eax
  1005cf:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  1005d2:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1005d5:	01 d0                	add    eax,edx
  1005d7:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1005da:	66 98                	cbw
  1005dc:	09 c8                	or     eax,ecx
  1005de:	66 89 45 ee          	mov    WORD PTR [ebp-0x12],ax
  1005e2:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  1005e5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1005e8:	01 d0                	add    eax,edx
  1005ea:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1005ed:	3c 0a                	cmp    al,0xa
  1005ef:	74 1d                	je     10060e <b_sc_print_string+0x82>
  1005f1:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  1005f4:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  1005f7:	01 d0                	add    eax,edx
  1005f9:	8d 14 00             	lea    edx,[eax+eax*1]
  1005fc:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  1005ff:	01 c2                	add    edx,eax
  100601:	0f b7 45 ee          	movzx  eax,WORD PTR [ebp-0x12]
  100605:	66 89 02             	mov    WORD PTR [edx],ax
  100608:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
  10060c:	eb 22                	jmp    100630 <b_sc_print_string+0xa4>
  10060e:	83 45 10 01          	add    DWORD PTR [ebp+0x10],0x1
  100612:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
  100615:	89 d0                	mov    eax,edx
  100617:	c1 e0 02             	shl    eax,0x2
  10061a:	01 d0                	add    eax,edx
  10061c:	c1 e0 04             	shl    eax,0x4
  10061f:	89 c2                	mov    edx,eax
  100621:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  100624:	29 c2                	sub    edx,eax
  100626:	8d 42 ff             	lea    eax,[edx-0x1]
  100629:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  10062c:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
  100630:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  100633:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100636:	01 d0                	add    eax,edx
  100638:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  10063b:	84 c0                	test   al,al
  10063d:	75 87                	jne    1005c6 <b_sc_print_string+0x3a>
  10063f:	90                   	nop
  100640:	90                   	nop
  100641:	c9                   	leave
  100642:	c3                   	ret

00100643 <b_sc_print_string_length>:
  100643:	55                   	push   ebp
  100644:	89 e5                	mov    ebp,esp
  100646:	83 ec 20             	sub    esp,0x20
  100649:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
  10064c:	89 d0                	mov    eax,edx
  10064e:	c1 e0 02             	shl    eax,0x2
  100651:	01 d0                	add    eax,edx
  100653:	c1 e0 04             	shl    eax,0x4
  100656:	89 c2                	mov    edx,eax
  100658:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
  10065b:	01 d0                	add    eax,edx
  10065d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  100660:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
  100663:	89 c2                	mov    edx,eax
  100665:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
  100668:	09 d0                	or     eax,edx
  10066a:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
  10066d:	c7 45 f0 00 80 0b 00 	mov    DWORD PTR [ebp-0x10],0xb8000
  100674:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
  10067b:	eb 71                	jmp    1006ee <b_sc_print_string_length+0xab>
  10067d:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  100680:	39 45 0c             	cmp    DWORD PTR [ebp+0xc],eax
  100683:	74 7a                	je     1006ff <b_sc_print_string_length+0xbc>
  100685:	0f b6 45 f7          	movzx  eax,BYTE PTR [ebp-0x9]
  100689:	c1 e0 08             	shl    eax,0x8
  10068c:	89 c1                	mov    ecx,eax
  10068e:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  100691:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100694:	01 d0                	add    eax,edx
  100696:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100699:	66 98                	cbw
  10069b:	09 c8                	or     eax,ecx
  10069d:	66 89 45 ee          	mov    WORD PTR [ebp-0x12],ax
  1006a1:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  1006a4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1006a7:	01 d0                	add    eax,edx
  1006a9:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1006ac:	3c 0a                	cmp    al,0xa
  1006ae:	74 1d                	je     1006cd <b_sc_print_string_length+0x8a>
  1006b0:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  1006b3:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  1006b6:	01 d0                	add    eax,edx
  1006b8:	8d 14 00             	lea    edx,[eax+eax*1]
  1006bb:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  1006be:	01 c2                	add    edx,eax
  1006c0:	0f b7 45 ee          	movzx  eax,WORD PTR [ebp-0x12]
  1006c4:	66 89 02             	mov    WORD PTR [edx],ax
  1006c7:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
  1006cb:	eb 21                	jmp    1006ee <b_sc_print_string_length+0xab>
  1006cd:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
  1006d0:	8d 50 01             	lea    edx,[eax+0x1]
  1006d3:	89 d0                	mov    eax,edx
  1006d5:	c1 e0 02             	shl    eax,0x2
  1006d8:	01 d0                	add    eax,edx
  1006da:	c1 e0 04             	shl    eax,0x4
  1006dd:	89 c2                	mov    edx,eax
  1006df:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  1006e2:	29 c2                	sub    edx,eax
  1006e4:	8d 42 ff             	lea    eax,[edx-0x1]
  1006e7:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  1006ea:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
  1006ee:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  1006f1:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1006f4:	01 d0                	add    eax,edx
  1006f6:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1006f9:	84 c0                	test   al,al
  1006fb:	75 80                	jne    10067d <b_sc_print_string_length+0x3a>
  1006fd:	eb 01                	jmp    100700 <b_sc_print_string_length+0xbd>
  1006ff:	90                   	nop
  100700:	90                   	nop
  100701:	c9                   	leave
  100702:	c3                   	ret

00100703 <b_sc_print_hex>:
  100703:	55                   	push   ebp
  100704:	89 e5                	mov    ebp,esp
  100706:	83 ec 30             	sub    esp,0x30
  100709:	c7 45 fc 89 20 10 00 	mov    DWORD PTR [ebp-0x4],0x102089
  100710:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100713:	c1 e8 1c             	shr    eax,0x1c
  100716:	89 c2                	mov    edx,eax
  100718:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10071b:	01 d0                	add    eax,edx
  10071d:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
  100720:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100723:	c1 e8 18             	shr    eax,0x18
  100726:	83 e0 0f             	and    eax,0xf
  100729:	89 c2                	mov    edx,eax
  10072b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10072e:	01 d0                	add    eax,edx
  100730:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  100733:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100736:	c1 e8 14             	shr    eax,0x14
  100739:	83 e0 0f             	and    eax,0xf
  10073c:	89 c2                	mov    edx,eax
  10073e:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100741:	01 d0                	add    eax,edx
  100743:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
  100746:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100749:	c1 e8 10             	shr    eax,0x10
  10074c:	83 e0 0f             	and    eax,0xf
  10074f:	89 c2                	mov    edx,eax
  100751:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100754:	01 d0                	add    eax,edx
  100756:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
  100759:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  10075c:	c1 e8 0c             	shr    eax,0xc
  10075f:	83 e0 0f             	and    eax,0xf
  100762:	89 c2                	mov    edx,eax
  100764:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100767:	01 d0                	add    eax,edx
  100769:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
  10076c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  10076f:	c1 e8 08             	shr    eax,0x8
  100772:	83 e0 0f             	and    eax,0xf
  100775:	89 c2                	mov    edx,eax
  100777:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10077a:	01 d0                	add    eax,edx
  10077c:	89 45 e4             	mov    DWORD PTR [ebp-0x1c],eax
  10077f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100782:	c1 e8 04             	shr    eax,0x4
  100785:	83 e0 0f             	and    eax,0xf
  100788:	89 c2                	mov    edx,eax
  10078a:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10078d:	01 d0                	add    eax,edx
  10078f:	89 45 e0             	mov    DWORD PTR [ebp-0x20],eax
  100792:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100795:	83 e0 0f             	and    eax,0xf
  100798:	89 c2                	mov    edx,eax
  10079a:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10079d:	01 d0                	add    eax,edx
  10079f:	89 45 dc             	mov    DWORD PTR [ebp-0x24],eax
  1007a2:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  1007a5:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1007a8:	0f be c0             	movsx  eax,al
  1007ab:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  1007ae:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  1007b1:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  1007b4:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  1007b7:	50                   	push   eax
  1007b8:	e8 2e fc ff ff       	call   1003eb <b_sc_print_char>
  1007bd:	83 c4 14             	add    esp,0x14
  1007c0:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  1007c3:	8d 50 01             	lea    edx,[eax+0x1]
  1007c6:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1007c9:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1007cc:	0f be c0             	movsx  eax,al
  1007cf:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  1007d2:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  1007d5:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  1007d8:	52                   	push   edx
  1007d9:	50                   	push   eax
  1007da:	e8 0c fc ff ff       	call   1003eb <b_sc_print_char>
  1007df:	83 c4 14             	add    esp,0x14
  1007e2:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  1007e5:	8d 50 02             	lea    edx,[eax+0x2]
  1007e8:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  1007eb:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1007ee:	0f be c0             	movsx  eax,al
  1007f1:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  1007f4:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  1007f7:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  1007fa:	52                   	push   edx
  1007fb:	50                   	push   eax
  1007fc:	e8 ea fb ff ff       	call   1003eb <b_sc_print_char>
  100801:	83 c4 14             	add    esp,0x14
  100804:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  100807:	8d 50 03             	lea    edx,[eax+0x3]
  10080a:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  10080d:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100810:	0f be c0             	movsx  eax,al
  100813:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  100816:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  100819:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  10081c:	52                   	push   edx
  10081d:	50                   	push   eax
  10081e:	e8 c8 fb ff ff       	call   1003eb <b_sc_print_char>
  100823:	83 c4 14             	add    esp,0x14
  100826:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  100829:	8d 50 04             	lea    edx,[eax+0x4]
  10082c:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
  10082f:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100832:	0f be c0             	movsx  eax,al
  100835:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  100838:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  10083b:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  10083e:	52                   	push   edx
  10083f:	50                   	push   eax
  100840:	e8 a6 fb ff ff       	call   1003eb <b_sc_print_char>
  100845:	83 c4 14             	add    esp,0x14
  100848:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  10084b:	8d 50 05             	lea    edx,[eax+0x5]
  10084e:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
  100851:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100854:	0f be c0             	movsx  eax,al
  100857:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  10085a:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  10085d:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100860:	52                   	push   edx
  100861:	50                   	push   eax
  100862:	e8 84 fb ff ff       	call   1003eb <b_sc_print_char>
  100867:	83 c4 14             	add    esp,0x14
  10086a:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  10086d:	8d 50 06             	lea    edx,[eax+0x6]
  100870:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
  100873:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100876:	0f be c0             	movsx  eax,al
  100879:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  10087c:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  10087f:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100882:	52                   	push   edx
  100883:	50                   	push   eax
  100884:	e8 62 fb ff ff       	call   1003eb <b_sc_print_char>
  100889:	83 c4 14             	add    esp,0x14
  10088c:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  10088f:	8d 50 07             	lea    edx,[eax+0x7]
  100892:	8b 45 dc             	mov    eax,DWORD PTR [ebp-0x24]
  100895:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100898:	0f be c0             	movsx  eax,al
  10089b:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  10089e:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  1008a1:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  1008a4:	52                   	push   edx
  1008a5:	50                   	push   eax
  1008a6:	e8 40 fb ff ff       	call   1003eb <b_sc_print_char>
  1008ab:	83 c4 14             	add    esp,0x14
  1008ae:	90                   	nop
  1008af:	c9                   	leave
  1008b0:	c3                   	ret

001008b1 <b_sc_print_hex_at_cursor>:
  1008b1:	55                   	push   ebp
  1008b2:	89 e5                	mov    ebp,esp
  1008b4:	83 ec 38             	sub    esp,0x38
  1008b7:	c7 45 f4 89 20 10 00 	mov    DWORD PTR [ebp-0xc],0x102089
  1008be:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1008c1:	c1 e8 1c             	shr    eax,0x1c
  1008c4:	89 c2                	mov    edx,eax
  1008c6:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1008c9:	01 d0                	add    eax,edx
  1008cb:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
  1008ce:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1008d1:	c1 e8 18             	shr    eax,0x18
  1008d4:	83 e0 0f             	and    eax,0xf
  1008d7:	89 c2                	mov    edx,eax
  1008d9:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1008dc:	01 d0                	add    eax,edx
  1008de:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
  1008e1:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1008e4:	c1 e8 14             	shr    eax,0x14
  1008e7:	83 e0 0f             	and    eax,0xf
  1008ea:	89 c2                	mov    edx,eax
  1008ec:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1008ef:	01 d0                	add    eax,edx
  1008f1:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
  1008f4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1008f7:	c1 e8 10             	shr    eax,0x10
  1008fa:	83 e0 0f             	and    eax,0xf
  1008fd:	89 c2                	mov    edx,eax
  1008ff:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100902:	01 d0                	add    eax,edx
  100904:	89 45 e4             	mov    DWORD PTR [ebp-0x1c],eax
  100907:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  10090a:	c1 e8 0c             	shr    eax,0xc
  10090d:	83 e0 0f             	and    eax,0xf
  100910:	89 c2                	mov    edx,eax
  100912:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100915:	01 d0                	add    eax,edx
  100917:	89 45 e0             	mov    DWORD PTR [ebp-0x20],eax
  10091a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  10091d:	c1 e8 08             	shr    eax,0x8
  100920:	83 e0 0f             	and    eax,0xf
  100923:	89 c2                	mov    edx,eax
  100925:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100928:	01 d0                	add    eax,edx
  10092a:	89 45 dc             	mov    DWORD PTR [ebp-0x24],eax
  10092d:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100930:	c1 e8 04             	shr    eax,0x4
  100933:	83 e0 0f             	and    eax,0xf
  100936:	89 c2                	mov    edx,eax
  100938:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  10093b:	01 d0                	add    eax,edx
  10093d:	89 45 d8             	mov    DWORD PTR [ebp-0x28],eax
  100940:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100943:	83 e0 0f             	and    eax,0xf
  100946:	89 c2                	mov    edx,eax
  100948:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  10094b:	01 d0                	add    eax,edx
  10094d:	89 45 d4             	mov    DWORD PTR [ebp-0x2c],eax
  100950:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  100953:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100956:	0f be c0             	movsx  eax,al
  100959:	83 ec 04             	sub    esp,0x4
  10095c:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  10095f:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  100962:	50                   	push   eax
  100963:	e8 e3 fa ff ff       	call   10044b <b_sc_print_char_at_cursor>
  100968:	83 c4 10             	add    esp,0x10
  10096b:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  10096e:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100971:	0f be c0             	movsx  eax,al
  100974:	83 ec 04             	sub    esp,0x4
  100977:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  10097a:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  10097d:	50                   	push   eax
  10097e:	e8 c8 fa ff ff       	call   10044b <b_sc_print_char_at_cursor>
  100983:	83 c4 10             	add    esp,0x10
  100986:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
  100989:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  10098c:	0f be c0             	movsx  eax,al
  10098f:	83 ec 04             	sub    esp,0x4
  100992:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100995:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  100998:	50                   	push   eax
  100999:	e8 ad fa ff ff       	call   10044b <b_sc_print_char_at_cursor>
  10099e:	83 c4 10             	add    esp,0x10
  1009a1:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
  1009a4:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1009a7:	0f be c0             	movsx  eax,al
  1009aa:	83 ec 04             	sub    esp,0x4
  1009ad:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  1009b0:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  1009b3:	50                   	push   eax
  1009b4:	e8 92 fa ff ff       	call   10044b <b_sc_print_char_at_cursor>
  1009b9:	83 c4 10             	add    esp,0x10
  1009bc:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
  1009bf:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1009c2:	0f be c0             	movsx  eax,al
  1009c5:	83 ec 04             	sub    esp,0x4
  1009c8:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  1009cb:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  1009ce:	50                   	push   eax
  1009cf:	e8 77 fa ff ff       	call   10044b <b_sc_print_char_at_cursor>
  1009d4:	83 c4 10             	add    esp,0x10
  1009d7:	8b 45 dc             	mov    eax,DWORD PTR [ebp-0x24]
  1009da:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1009dd:	0f be c0             	movsx  eax,al
  1009e0:	83 ec 04             	sub    esp,0x4
  1009e3:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  1009e6:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  1009e9:	50                   	push   eax
  1009ea:	e8 5c fa ff ff       	call   10044b <b_sc_print_char_at_cursor>
  1009ef:	83 c4 10             	add    esp,0x10
  1009f2:	8b 45 d8             	mov    eax,DWORD PTR [ebp-0x28]
  1009f5:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1009f8:	0f be c0             	movsx  eax,al
  1009fb:	83 ec 04             	sub    esp,0x4
  1009fe:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100a01:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  100a04:	50                   	push   eax
  100a05:	e8 41 fa ff ff       	call   10044b <b_sc_print_char_at_cursor>
  100a0a:	83 c4 10             	add    esp,0x10
  100a0d:	8b 45 d4             	mov    eax,DWORD PTR [ebp-0x2c]
  100a10:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100a13:	0f be c0             	movsx  eax,al
  100a16:	83 ec 04             	sub    esp,0x4
  100a19:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100a1c:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  100a1f:	50                   	push   eax
  100a20:	e8 26 fa ff ff       	call   10044b <b_sc_print_char_at_cursor>
  100a25:	83 c4 10             	add    esp,0x10
  100a28:	90                   	nop
  100a29:	c9                   	leave
  100a2a:	c3                   	ret

00100a2b <b_sc_print_bin>:
  100a2b:	55                   	push   ebp
  100a2c:	89 e5                	mov    ebp,esp
  100a2e:	83 ec 14             	sub    esp,0x14
  100a31:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100a34:	88 45 ec             	mov    BYTE PTR [ebp-0x14],al
  100a37:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
  100a3e:	eb 5c                	jmp    100a9c <b_sc_print_bin+0x71>
  100a40:	c6 45 fb 00          	mov    BYTE PTR [ebp-0x5],0x0
  100a44:	0f b6 55 ec          	movzx  edx,BYTE PTR [ebp-0x14]
  100a48:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100a4b:	89 c1                	mov    ecx,eax
  100a4d:	d3 fa                	sar    edx,cl
  100a4f:	89 d0                	mov    eax,edx
  100a51:	83 e0 01             	and    eax,0x1
  100a54:	85 c0                	test   eax,eax
  100a56:	74 21                	je     100a79 <b_sc_print_bin+0x4e>
  100a58:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100a5b:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
  100a5e:	29 c2                	sub    edx,eax
  100a60:	8d 42 07             	lea    eax,[edx+0x7]
  100a63:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  100a66:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  100a69:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100a6c:	50                   	push   eax
  100a6d:	6a 31                	push   0x31
  100a6f:	e8 77 f9 ff ff       	call   1003eb <b_sc_print_char>
  100a74:	83 c4 14             	add    esp,0x14
  100a77:	eb 1f                	jmp    100a98 <b_sc_print_bin+0x6d>
  100a79:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100a7c:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
  100a7f:	29 c2                	sub    edx,eax
  100a81:	8d 42 07             	lea    eax,[edx+0x7]
  100a84:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  100a87:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  100a8a:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100a8d:	50                   	push   eax
  100a8e:	6a 30                	push   0x30
  100a90:	e8 56 f9 ff ff       	call   1003eb <b_sc_print_char>
  100a95:	83 c4 14             	add    esp,0x14
  100a98:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
  100a9c:	83 7d fc 07          	cmp    DWORD PTR [ebp-0x4],0x7
  100aa0:	7e 9e                	jle    100a40 <b_sc_print_bin+0x15>
  100aa2:	90                   	nop
  100aa3:	90                   	nop
  100aa4:	c9                   	leave
  100aa5:	c3                   	ret

00100aa6 <b_sc_print_int_bin>:
  100aa6:	55                   	push   ebp
  100aa7:	89 e5                	mov    ebp,esp
  100aa9:	83 ec 10             	sub    esp,0x10
  100aac:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
  100ab3:	eb 5b                	jmp    100b10 <b_sc_print_int_bin+0x6a>
  100ab5:	c6 45 fb 00          	mov    BYTE PTR [ebp-0x5],0x0
  100ab9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100abc:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
  100abf:	89 c1                	mov    ecx,eax
  100ac1:	d3 ea                	shr    edx,cl
  100ac3:	89 d0                	mov    eax,edx
  100ac5:	83 e0 01             	and    eax,0x1
  100ac8:	85 c0                	test   eax,eax
  100aca:	74 21                	je     100aed <b_sc_print_int_bin+0x47>
  100acc:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100acf:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
  100ad2:	29 c2                	sub    edx,eax
  100ad4:	8d 42 1f             	lea    eax,[edx+0x1f]
  100ad7:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  100ada:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  100add:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100ae0:	50                   	push   eax
  100ae1:	6a 31                	push   0x31
  100ae3:	e8 03 f9 ff ff       	call   1003eb <b_sc_print_char>
  100ae8:	83 c4 14             	add    esp,0x14
  100aeb:	eb 1f                	jmp    100b0c <b_sc_print_int_bin+0x66>
  100aed:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100af0:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
  100af3:	29 c2                	sub    edx,eax
  100af5:	8d 42 1f             	lea    eax,[edx+0x1f]
  100af8:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  100afb:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  100afe:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100b01:	50                   	push   eax
  100b02:	6a 30                	push   0x30
  100b04:	e8 e2 f8 ff ff       	call   1003eb <b_sc_print_char>
  100b09:	83 c4 14             	add    esp,0x14
  100b0c:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
  100b10:	83 7d fc 1f          	cmp    DWORD PTR [ebp-0x4],0x1f
  100b14:	7e 9f                	jle    100ab5 <b_sc_print_int_bin+0xf>
  100b16:	90                   	nop
  100b17:	90                   	nop
  100b18:	c9                   	leave
  100b19:	c3                   	ret

00100b1a <b_sc_print_int>:
  100b1a:	55                   	push   ebp
  100b1b:	89 e5                	mov    ebp,esp
  100b1d:	83 ec 20             	sub    esp,0x20
  100b20:	c7 45 eb 00 00 00 00 	mov    DWORD PTR [ebp-0x15],0x0
  100b27:	c7 45 ef 00 00 00 00 	mov    DWORD PTR [ebp-0x11],0x0
  100b2e:	c7 45 f3 00 00 00 00 	mov    DWORD PTR [ebp-0xd],0x0
  100b35:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
  100b3c:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
  100b3f:	ba cd cc cc cc       	mov    edx,0xcccccccd
  100b44:	89 c8                	mov    eax,ecx
  100b46:	f7 e2                	mul    edx
  100b48:	c1 ea 03             	shr    edx,0x3
  100b4b:	89 d0                	mov    eax,edx
  100b4d:	c1 e0 02             	shl    eax,0x2
  100b50:	01 d0                	add    eax,edx
  100b52:	01 c0                	add    eax,eax
  100b54:	29 c1                	sub    ecx,eax
  100b56:	89 ca                	mov    edx,ecx
  100b58:	89 d0                	mov    eax,edx
  100b5a:	8d 48 30             	lea    ecx,[eax+0x30]
  100b5d:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100b60:	8d 50 01             	lea    edx,[eax+0x1]
  100b63:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
  100b66:	89 ca                	mov    edx,ecx
  100b68:	88 54 05 eb          	mov    BYTE PTR [ebp+eax*1-0x15],dl
  100b6c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100b6f:	ba cd cc cc cc       	mov    edx,0xcccccccd
  100b74:	f7 e2                	mul    edx
  100b76:	89 d0                	mov    eax,edx
  100b78:	c1 e8 03             	shr    eax,0x3
  100b7b:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
  100b7e:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
  100b82:	75 b8                	jne    100b3c <b_sc_print_int+0x22>
  100b84:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
  100b8b:	eb 3b                	jmp    100bc8 <b_sc_print_int+0xae>
  100b8d:	8d 55 eb             	lea    edx,[ebp-0x15]
  100b90:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  100b93:	01 d0                	add    eax,edx
  100b95:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100b98:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
  100b9b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100b9e:	83 e8 01             	sub    eax,0x1
  100ba1:	2b 45 f8             	sub    eax,DWORD PTR [ebp-0x8]
  100ba4:	0f b6 44 05 eb       	movzx  eax,BYTE PTR [ebp+eax*1-0x15]
  100ba9:	8d 4d eb             	lea    ecx,[ebp-0x15]
  100bac:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  100baf:	01 ca                	add    edx,ecx
  100bb1:	88 02                	mov    BYTE PTR [edx],al
  100bb3:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100bb6:	83 e8 01             	sub    eax,0x1
  100bb9:	2b 45 f8             	sub    eax,DWORD PTR [ebp-0x8]
  100bbc:	0f b6 55 f7          	movzx  edx,BYTE PTR [ebp-0x9]
  100bc0:	88 54 05 eb          	mov    BYTE PTR [ebp+eax*1-0x15],dl
  100bc4:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
  100bc8:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  100bcb:	89 c2                	mov    edx,eax
  100bcd:	c1 ea 1f             	shr    edx,0x1f
  100bd0:	01 d0                	add    eax,edx
  100bd2:	d1 f8                	sar    eax,1
  100bd4:	39 45 f8             	cmp    DWORD PTR [ebp-0x8],eax
  100bd7:	7c b4                	jl     100b8d <b_sc_print_int+0x73>
  100bd9:	ff 75 18             	push   DWORD PTR [ebp+0x18]
  100bdc:	ff 75 14             	push   DWORD PTR [ebp+0x14]
  100bdf:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100be2:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  100be5:	8d 45 eb             	lea    eax,[ebp-0x15]
  100be8:	50                   	push   eax
  100be9:	e8 9e f9 ff ff       	call   10058c <b_sc_print_string>
  100bee:	83 c4 14             	add    esp,0x14
  100bf1:	90                   	nop
  100bf2:	c9                   	leave
  100bf3:	c3                   	ret

00100bf4 <b_sc_print_int_at_cursor>:
  100bf4:	55                   	push   ebp
  100bf5:	89 e5                	mov    ebp,esp
  100bf7:	83 ec 28             	sub    esp,0x28
  100bfa:	c7 45 e3 00 00 00 00 	mov    DWORD PTR [ebp-0x1d],0x0
  100c01:	c7 45 e7 00 00 00 00 	mov    DWORD PTR [ebp-0x19],0x0
  100c08:	c7 45 eb 00 00 00 00 	mov    DWORD PTR [ebp-0x15],0x0
  100c0f:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
  100c16:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
  100c19:	ba cd cc cc cc       	mov    edx,0xcccccccd
  100c1e:	89 c8                	mov    eax,ecx
  100c20:	f7 e2                	mul    edx
  100c22:	c1 ea 03             	shr    edx,0x3
  100c25:	89 d0                	mov    eax,edx
  100c27:	c1 e0 02             	shl    eax,0x2
  100c2a:	01 d0                	add    eax,edx
  100c2c:	01 c0                	add    eax,eax
  100c2e:	29 c1                	sub    ecx,eax
  100c30:	89 ca                	mov    edx,ecx
  100c32:	89 d0                	mov    eax,edx
  100c34:	8d 48 30             	lea    ecx,[eax+0x30]
  100c37:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100c3a:	8d 50 01             	lea    edx,[eax+0x1]
  100c3d:	89 55 f4             	mov    DWORD PTR [ebp-0xc],edx
  100c40:	89 ca                	mov    edx,ecx
  100c42:	88 54 05 e3          	mov    BYTE PTR [ebp+eax*1-0x1d],dl
  100c46:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100c49:	ba cd cc cc cc       	mov    edx,0xcccccccd
  100c4e:	f7 e2                	mul    edx
  100c50:	89 d0                	mov    eax,edx
  100c52:	c1 e8 03             	shr    eax,0x3
  100c55:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
  100c58:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
  100c5c:	75 b8                	jne    100c16 <b_sc_print_int_at_cursor+0x22>
  100c5e:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
  100c65:	eb 3b                	jmp    100ca2 <b_sc_print_int_at_cursor+0xae>
  100c67:	8d 55 e3             	lea    edx,[ebp-0x1d]
  100c6a:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  100c6d:	01 d0                	add    eax,edx
  100c6f:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100c72:	88 45 ef             	mov    BYTE PTR [ebp-0x11],al
  100c75:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100c78:	83 e8 01             	sub    eax,0x1
  100c7b:	2b 45 f0             	sub    eax,DWORD PTR [ebp-0x10]
  100c7e:	0f b6 44 05 e3       	movzx  eax,BYTE PTR [ebp+eax*1-0x1d]
  100c83:	8d 4d e3             	lea    ecx,[ebp-0x1d]
  100c86:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  100c89:	01 ca                	add    edx,ecx
  100c8b:	88 02                	mov    BYTE PTR [edx],al
  100c8d:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100c90:	83 e8 01             	sub    eax,0x1
  100c93:	2b 45 f0             	sub    eax,DWORD PTR [ebp-0x10]
  100c96:	0f b6 55 ef          	movzx  edx,BYTE PTR [ebp-0x11]
  100c9a:	88 54 05 e3          	mov    BYTE PTR [ebp+eax*1-0x1d],dl
  100c9e:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
  100ca2:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100ca5:	89 c2                	mov    edx,eax
  100ca7:	c1 ea 1f             	shr    edx,0x1f
  100caa:	01 d0                	add    eax,edx
  100cac:	d1 f8                	sar    eax,1
  100cae:	39 45 f0             	cmp    DWORD PTR [ebp-0x10],eax
  100cb1:	7c b4                	jl     100c67 <b_sc_print_int_at_cursor+0x73>
  100cb3:	83 ec 04             	sub    esp,0x4
  100cb6:	ff 75 10             	push   DWORD PTR [ebp+0x10]
  100cb9:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
  100cbc:	8d 45 e3             	lea    eax,[ebp-0x1d]
  100cbf:	50                   	push   eax
  100cc0:	e8 06 00 00 00       	call   100ccb <b_sc_print_string_at_cursor>
  100cc5:	83 c4 10             	add    esp,0x10
  100cc8:	90                   	nop
  100cc9:	c9                   	leave
  100cca:	c3                   	ret

00100ccb <b_sc_print_string_at_cursor>:
  100ccb:	55                   	push   ebp
  100ccc:	89 e5                	mov    ebp,esp
  100cce:	83 ec 28             	sub    esp,0x28
  100cd1:	0f b7 05 08 40 10 00 	movzx  eax,WORD PTR ds:0x104008
  100cd8:	0f b7 c0             	movzx  eax,ax
  100cdb:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  100cde:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  100ce1:	89 c2                	mov    edx,eax
  100ce3:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
  100ce6:	09 d0                	or     eax,edx
  100ce8:	88 45 ef             	mov    BYTE PTR [ebp-0x11],al
  100ceb:	c7 45 e8 00 80 0b 00 	mov    DWORD PTR [ebp-0x18],0xb8000
  100cf2:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
  100cf9:	eb 74                	jmp    100d6f <b_sc_print_string_at_cursor+0xa4>
  100cfb:	0f b6 45 ef          	movzx  eax,BYTE PTR [ebp-0x11]
  100cff:	c1 e0 08             	shl    eax,0x8
  100d02:	89 c1                	mov    ecx,eax
  100d04:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  100d07:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100d0a:	01 d0                	add    eax,edx
  100d0c:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100d0f:	66 98                	cbw
  100d11:	09 c8                	or     eax,ecx
  100d13:	66 89 45 e6          	mov    WORD PTR [ebp-0x1a],ax
  100d17:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  100d1a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100d1d:	01 d0                	add    eax,edx
  100d1f:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100d22:	3c 0a                	cmp    al,0xa
  100d24:	74 1d                	je     100d43 <b_sc_print_string_at_cursor+0x78>
  100d26:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  100d29:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100d2c:	01 d0                	add    eax,edx
  100d2e:	8d 14 00             	lea    edx,[eax+eax*1]
  100d31:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
  100d34:	01 c2                	add    edx,eax
  100d36:	0f b7 45 e6          	movzx  eax,WORD PTR [ebp-0x1a]
  100d3a:	66 89 02             	mov    WORD PTR [edx],ax
  100d3d:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
  100d41:	eb 2c                	jmp    100d6f <b_sc_print_string_at_cursor+0xa4>
  100d43:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
  100d46:	ba cd cc cc cc       	mov    edx,0xcccccccd
  100d4b:	89 c8                	mov    eax,ecx
  100d4d:	f7 e2                	mul    edx
  100d4f:	c1 ea 06             	shr    edx,0x6
  100d52:	89 d0                	mov    eax,edx
  100d54:	c1 e0 02             	shl    eax,0x2
  100d57:	01 d0                	add    eax,edx
  100d59:	c1 e0 04             	shl    eax,0x4
  100d5c:	29 c1                	sub    ecx,eax
  100d5e:	89 ca                	mov    edx,ecx
  100d60:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100d63:	29 d0                	sub    eax,edx
  100d65:	83 c0 50             	add    eax,0x50
  100d68:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  100d6b:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
  100d6f:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  100d72:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100d75:	01 d0                	add    eax,edx
  100d77:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  100d7a:	84 c0                	test   al,al
  100d7c:	0f 85 79 ff ff ff    	jne    100cfb <b_sc_print_string_at_cursor+0x30>
  100d82:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  100d85:	01 45 f4             	add    DWORD PTR [ebp-0xc],eax
  100d88:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100d8b:	66 a3 08 40 10 00    	mov    ds:0x104008,ax
  100d91:	83 ec 08             	sub    esp,0x8
  100d94:	6a 0e                	push   0xe
  100d96:	68 d4 03 00 00       	push   0x3d4
  100d9b:	e8 cb f5 ff ff       	call   10036b <b_outb>
  100da0:	83 c4 10             	add    esp,0x10
  100da3:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100da6:	c1 e8 08             	shr    eax,0x8
  100da9:	0f b6 c0             	movzx  eax,al
  100dac:	83 ec 08             	sub    esp,0x8
  100daf:	50                   	push   eax
  100db0:	68 d5 03 00 00       	push   0x3d5
  100db5:	e8 b1 f5 ff ff       	call   10036b <b_outb>
  100dba:	83 c4 10             	add    esp,0x10
  100dbd:	83 ec 08             	sub    esp,0x8
  100dc0:	6a 0f                	push   0xf
  100dc2:	68 d4 03 00 00       	push   0x3d4
  100dc7:	e8 9f f5 ff ff       	call   10036b <b_outb>
  100dcc:	83 c4 10             	add    esp,0x10
  100dcf:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100dd2:	0f b6 c0             	movzx  eax,al
  100dd5:	83 ec 08             	sub    esp,0x8
  100dd8:	50                   	push   eax
  100dd9:	68 d5 03 00 00       	push   0x3d5
  100dde:	e8 88 f5 ff ff       	call   10036b <b_outb>
  100de3:	83 c4 10             	add    esp,0x10
  100de6:	90                   	nop
  100de7:	c9                   	leave
  100de8:	c3                   	ret

00100de9 <b_sc_set_cursor_pos>:
  100de9:	55                   	push   ebp
  100dea:	89 e5                	mov    ebp,esp
  100dec:	83 ec 18             	sub    esp,0x18
  100def:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  100df2:	89 c2                	mov    edx,eax
  100df4:	89 d0                	mov    eax,edx
  100df6:	c1 e0 02             	shl    eax,0x2
  100df9:	01 d0                	add    eax,edx
  100dfb:	c1 e0 04             	shl    eax,0x4
  100dfe:	89 c2                	mov    edx,eax
  100e00:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100e03:	01 d0                	add    eax,edx
  100e05:	66 89 45 f6          	mov    WORD PTR [ebp-0xa],ax
  100e09:	0f b7 45 f6          	movzx  eax,WORD PTR [ebp-0xa]
  100e0d:	66 a3 08 40 10 00    	mov    ds:0x104008,ax
  100e13:	83 ec 08             	sub    esp,0x8
  100e16:	6a 0e                	push   0xe
  100e18:	68 d4 03 00 00       	push   0x3d4
  100e1d:	e8 49 f5 ff ff       	call   10036b <b_outb>
  100e22:	83 c4 10             	add    esp,0x10
  100e25:	0f b7 45 f6          	movzx  eax,WORD PTR [ebp-0xa]
  100e29:	66 c1 f8 08          	sar    ax,0x8
  100e2d:	0f b6 c0             	movzx  eax,al
  100e30:	83 ec 08             	sub    esp,0x8
  100e33:	50                   	push   eax
  100e34:	68 d5 03 00 00       	push   0x3d5
  100e39:	e8 2d f5 ff ff       	call   10036b <b_outb>
  100e3e:	83 c4 10             	add    esp,0x10
  100e41:	83 ec 08             	sub    esp,0x8
  100e44:	6a 0f                	push   0xf
  100e46:	68 d4 03 00 00       	push   0x3d4
  100e4b:	e8 1b f5 ff ff       	call   10036b <b_outb>
  100e50:	83 c4 10             	add    esp,0x10
  100e53:	0f b7 45 f6          	movzx  eax,WORD PTR [ebp-0xa]
  100e57:	0f b6 c0             	movzx  eax,al
  100e5a:	83 ec 08             	sub    esp,0x8
  100e5d:	50                   	push   eax
  100e5e:	68 d5 03 00 00       	push   0x3d5
  100e63:	e8 03 f5 ff ff       	call   10036b <b_outb>
  100e68:	83 c4 10             	add    esp,0x10
  100e6b:	90                   	nop
  100e6c:	c9                   	leave
  100e6d:	c3                   	ret

00100e6e <b_sc_set_cursor_pos_pre>:
  100e6e:	55                   	push   ebp
  100e6f:	89 e5                	mov    ebp,esp
  100e71:	83 ec 08             	sub    esp,0x8
  100e74:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100e77:	66 a3 08 40 10 00    	mov    ds:0x104008,ax
  100e7d:	83 ec 08             	sub    esp,0x8
  100e80:	6a 0e                	push   0xe
  100e82:	68 d4 03 00 00       	push   0x3d4
  100e87:	e8 df f4 ff ff       	call   10036b <b_outb>
  100e8c:	83 c4 10             	add    esp,0x10
  100e8f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100e92:	c1 f8 08             	sar    eax,0x8
  100e95:	0f b6 c0             	movzx  eax,al
  100e98:	83 ec 08             	sub    esp,0x8
  100e9b:	50                   	push   eax
  100e9c:	68 d5 03 00 00       	push   0x3d5
  100ea1:	e8 c5 f4 ff ff       	call   10036b <b_outb>
  100ea6:	83 c4 10             	add    esp,0x10
  100ea9:	83 ec 08             	sub    esp,0x8
  100eac:	6a 0f                	push   0xf
  100eae:	68 d4 03 00 00       	push   0x3d4
  100eb3:	e8 b3 f4 ff ff       	call   10036b <b_outb>
  100eb8:	83 c4 10             	add    esp,0x10
  100ebb:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  100ebe:	0f b6 c0             	movzx  eax,al
  100ec1:	83 ec 08             	sub    esp,0x8
  100ec4:	50                   	push   eax
  100ec5:	68 d5 03 00 00       	push   0x3d5
  100eca:	e8 9c f4 ff ff       	call   10036b <b_outb>
  100ecf:	83 c4 10             	add    esp,0x10
  100ed2:	90                   	nop
  100ed3:	c9                   	leave
  100ed4:	c3                   	ret

00100ed5 <b_sc_scroll_down>:
  100ed5:	55                   	push   ebp
  100ed6:	89 e5                	mov    ebp,esp
  100ed8:	83 ec 18             	sub    esp,0x18
  100edb:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
  100ee2:	eb 58                	jmp    100f3c <b_sc_scroll_down+0x67>
  100ee4:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
  100eeb:	eb 45                	jmp    100f32 <b_sc_scroll_down+0x5d>
  100eed:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100ef0:	8d 50 01             	lea    edx,[eax+0x1]
  100ef3:	89 d0                	mov    eax,edx
  100ef5:	c1 e0 02             	shl    eax,0x2
  100ef8:	01 d0                	add    eax,edx
  100efa:	c1 e0 04             	shl    eax,0x4
  100efd:	89 c2                	mov    edx,eax
  100eff:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  100f02:	01 d0                	add    eax,edx
  100f04:	01 c0                	add    eax,eax
  100f06:	8d 88 00 80 0b 00    	lea    ecx,[eax+0xb8000]
  100f0c:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
  100f0f:	89 d0                	mov    eax,edx
  100f11:	c1 e0 02             	shl    eax,0x2
  100f14:	01 d0                	add    eax,edx
  100f16:	c1 e0 04             	shl    eax,0x4
  100f19:	89 c2                	mov    edx,eax
  100f1b:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  100f1e:	01 d0                	add    eax,edx
  100f20:	01 c0                	add    eax,eax
  100f22:	8d 90 00 80 0b 00    	lea    edx,[eax+0xb8000]
  100f28:	0f b7 01             	movzx  eax,WORD PTR [ecx]
  100f2b:	66 89 02             	mov    WORD PTR [edx],ax
  100f2e:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
  100f32:	83 7d f0 4f          	cmp    DWORD PTR [ebp-0x10],0x4f
  100f36:	7e b5                	jle    100eed <b_sc_scroll_down+0x18>
  100f38:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
  100f3c:	83 7d f4 17          	cmp    DWORD PTR [ebp-0xc],0x17
  100f40:	7e a2                	jle    100ee4 <b_sc_scroll_down+0xf>
  100f42:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
  100f49:	eb 18                	jmp    100f63 <b_sc_scroll_down+0x8e>
  100f4b:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  100f4e:	05 80 07 00 00       	add    eax,0x780
  100f53:	01 c0                	add    eax,eax
  100f55:	05 00 80 0b 00       	add    eax,0xb8000
  100f5a:	66 c7 00 20 07       	mov    WORD PTR [eax],0x720
  100f5f:	83 45 ec 01          	add    DWORD PTR [ebp-0x14],0x1
  100f63:	83 7d ec 4e          	cmp    DWORD PTR [ebp-0x14],0x4e
  100f67:	7e e2                	jle    100f4b <b_sc_scroll_down+0x76>
  100f69:	66 c7 05 08 40 10 00 	mov    WORD PTR ds:0x104008,0x780
  100f70:	80 07 
  100f72:	83 ec 08             	sub    esp,0x8
  100f75:	6a 0e                	push   0xe
  100f77:	68 d4 03 00 00       	push   0x3d4
  100f7c:	e8 ea f3 ff ff       	call   10036b <b_outb>
  100f81:	83 c4 10             	add    esp,0x10
  100f84:	0f b7 05 08 40 10 00 	movzx  eax,WORD PTR ds:0x104008
  100f8b:	66 c1 e8 08          	shr    ax,0x8
  100f8f:	0f b6 c0             	movzx  eax,al
  100f92:	83 ec 08             	sub    esp,0x8
  100f95:	50                   	push   eax
  100f96:	68 d5 03 00 00       	push   0x3d5
  100f9b:	e8 cb f3 ff ff       	call   10036b <b_outb>
  100fa0:	83 c4 10             	add    esp,0x10
  100fa3:	83 ec 08             	sub    esp,0x8
  100fa6:	6a 0f                	push   0xf
  100fa8:	68 d4 03 00 00       	push   0x3d4
  100fad:	e8 b9 f3 ff ff       	call   10036b <b_outb>
  100fb2:	83 c4 10             	add    esp,0x10
  100fb5:	0f b7 05 08 40 10 00 	movzx  eax,WORD PTR ds:0x104008
  100fbc:	0f b6 c0             	movzx  eax,al
  100fbf:	83 ec 08             	sub    esp,0x8
  100fc2:	50                   	push   eax
  100fc3:	68 d5 03 00 00       	push   0x3d5
  100fc8:	e8 9e f3 ff ff       	call   10036b <b_outb>
  100fcd:	83 c4 10             	add    esp,0x10
  100fd0:	90                   	nop
  100fd1:	c9                   	leave
  100fd2:	c3                   	ret

00100fd3 <b_sc_clear>:
  100fd3:	55                   	push   ebp
  100fd4:	89 e5                	mov    ebp,esp
  100fd6:	83 ec 18             	sub    esp,0x18
  100fd9:	c7 45 f0 00 80 0b 00 	mov    DWORD PTR [ebp-0x10],0xb8000
  100fe0:	66 c7 45 ee 20 0f    	mov    WORD PTR [ebp-0x12],0xf20
  100fe6:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
  100fed:	eb 16                	jmp    101005 <b_sc_clear+0x32>
  100fef:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  100ff2:	8d 14 00             	lea    edx,[eax+eax*1]
  100ff5:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  100ff8:	01 c2                	add    edx,eax
  100ffa:	0f b7 45 ee          	movzx  eax,WORD PTR [ebp-0x12]
  100ffe:	66 89 02             	mov    WORD PTR [edx],ax
  101001:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
  101005:	81 7d f4 cf 07 00 00 	cmp    DWORD PTR [ebp-0xc],0x7cf
  10100c:	7e e1                	jle    100fef <b_sc_clear+0x1c>
  10100e:	66 c7 05 08 40 10 00 	mov    WORD PTR ds:0x104008,0x0
  101015:	00 00 
  101017:	83 ec 08             	sub    esp,0x8
  10101a:	6a 0e                	push   0xe
  10101c:	68 d4 03 00 00       	push   0x3d4
  101021:	e8 45 f3 ff ff       	call   10036b <b_outb>
  101026:	83 c4 10             	add    esp,0x10
  101029:	0f b7 05 08 40 10 00 	movzx  eax,WORD PTR ds:0x104008
  101030:	66 c1 e8 08          	shr    ax,0x8
  101034:	0f b6 c0             	movzx  eax,al
  101037:	83 ec 08             	sub    esp,0x8
  10103a:	50                   	push   eax
  10103b:	68 d5 03 00 00       	push   0x3d5
  101040:	e8 26 f3 ff ff       	call   10036b <b_outb>
  101045:	83 c4 10             	add    esp,0x10
  101048:	83 ec 08             	sub    esp,0x8
  10104b:	6a 0f                	push   0xf
  10104d:	68 d4 03 00 00       	push   0x3d4
  101052:	e8 14 f3 ff ff       	call   10036b <b_outb>
  101057:	83 c4 10             	add    esp,0x10
  10105a:	0f b7 05 08 40 10 00 	movzx  eax,WORD PTR ds:0x104008
  101061:	0f b6 c0             	movzx  eax,al
  101064:	83 ec 08             	sub    esp,0x8
  101067:	50                   	push   eax
  101068:	68 d5 03 00 00       	push   0x3d5
  10106d:	e8 f9 f2 ff ff       	call   10036b <b_outb>
  101072:	83 c4 10             	add    esp,0x10
  101075:	90                   	nop
  101076:	c9                   	leave
  101077:	c3                   	ret

00101078 <b_sc_clear_color>:
  101078:	55                   	push   ebp
  101079:	89 e5                	mov    ebp,esp
  10107b:	83 ec 18             	sub    esp,0x18
  10107e:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
  101081:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  101084:	88 55 ec             	mov    BYTE PTR [ebp-0x14],dl
  101087:	88 45 e8             	mov    BYTE PTR [ebp-0x18],al
  10108a:	c7 45 f8 00 80 0b 00 	mov    DWORD PTR [ebp-0x8],0xb8000
  101091:	0f b6 45 ec          	movzx  eax,BYTE PTR [ebp-0x14]
  101095:	0a 45 e8             	or     al,BYTE PTR [ebp-0x18]
  101098:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
  10109b:	0f b6 45 f7          	movzx  eax,BYTE PTR [ebp-0x9]
  10109f:	c1 e0 08             	shl    eax,0x8
  1010a2:	83 c8 20             	or     eax,0x20
  1010a5:	66 89 45 f4          	mov    WORD PTR [ebp-0xc],ax
  1010a9:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
  1010b0:	eb 16                	jmp    1010c8 <b_sc_clear_color+0x50>
  1010b2:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  1010b5:	8d 14 00             	lea    edx,[eax+eax*1]
  1010b8:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  1010bb:	01 c2                	add    edx,eax
  1010bd:	0f b7 45 f4          	movzx  eax,WORD PTR [ebp-0xc]
  1010c1:	66 89 02             	mov    WORD PTR [edx],ax
  1010c4:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
  1010c8:	81 7d fc cf 07 00 00 	cmp    DWORD PTR [ebp-0x4],0x7cf
  1010cf:	7e e1                	jle    1010b2 <b_sc_clear_color+0x3a>
  1010d1:	90                   	nop
  1010d2:	90                   	nop
  1010d3:	c9                   	leave
  1010d4:	c3                   	ret

001010d5 <b_sc_kprintf>:
  1010d5:	55                   	push   ebp
  1010d6:	89 e5                	mov    ebp,esp
  1010d8:	83 ec 28             	sub    esp,0x28
  1010db:	8d 45 0c             	lea    eax,[ebp+0xc]
  1010de:	89 45 e4             	mov    DWORD PTR [ebp-0x1c],eax
  1010e1:	83 ec 04             	sub    esp,0x4
  1010e4:	6a 0f                	push   0xf
  1010e6:	6a 00                	push   0x0
  1010e8:	68 9a 20 10 00       	push   0x10209a
  1010ed:	e8 d9 fb ff ff       	call   100ccb <b_sc_print_string_at_cursor>
  1010f2:	83 c4 10             	add    esp,0x10
  1010f5:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
  1010f9:	0f 84 ce 01 00 00    	je     1012cd <b_sc_kprintf+0x1f8>
  1010ff:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
  101106:	e9 76 01 00 00       	jmp    101281 <b_sc_kprintf+0x1ac>
  10110b:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
  101112:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
  101115:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101118:	01 d0                	add    eax,edx
  10111a:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  10111d:	3c 25                	cmp    al,0x25
  10111f:	74 23                	je     101144 <b_sc_kprintf+0x6f>
  101121:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
  101124:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101127:	01 d0                	add    eax,edx
  101129:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  10112c:	0f be c0             	movsx  eax,al
  10112f:	83 ec 04             	sub    esp,0x4
  101132:	6a 0f                	push   0xf
  101134:	6a 00                	push   0x0
  101136:	50                   	push   eax
  101137:	e8 0f f3 ff ff       	call   10044b <b_sc_print_char_at_cursor>
  10113c:	83 c4 10             	add    esp,0x10
  10113f:	e9 39 01 00 00       	jmp    10127d <b_sc_kprintf+0x1a8>
  101144:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
  101148:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
  10114b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  10114e:	01 d0                	add    eax,edx
  101150:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  101153:	0f be c0             	movsx  eax,al
  101156:	83 f8 78             	cmp    eax,0x78
  101159:	0f 84 ba 00 00 00    	je     101219 <b_sc_kprintf+0x144>
  10115f:	83 f8 78             	cmp    eax,0x78
  101162:	0f 8f f6 00 00 00    	jg     10125e <b_sc_kprintf+0x189>
  101168:	83 f8 75             	cmp    eax,0x75
  10116b:	0f 84 85 00 00 00    	je     1011f6 <b_sc_kprintf+0x121>
  101171:	83 f8 75             	cmp    eax,0x75
  101174:	0f 8f e4 00 00 00    	jg     10125e <b_sc_kprintf+0x189>
  10117a:	83 f8 73             	cmp    eax,0x73
  10117d:	0f 84 b9 00 00 00    	je     10123c <b_sc_kprintf+0x167>
  101183:	83 f8 73             	cmp    eax,0x73
  101186:	0f 8f d2 00 00 00    	jg     10125e <b_sc_kprintf+0x189>
  10118c:	83 f8 69             	cmp    eax,0x69
  10118f:	74 65                	je     1011f6 <b_sc_kprintf+0x121>
  101191:	83 f8 69             	cmp    eax,0x69
  101194:	0f 8f c4 00 00 00    	jg     10125e <b_sc_kprintf+0x189>
  10119a:	83 f8 64             	cmp    eax,0x64
  10119d:	74 57                	je     1011f6 <b_sc_kprintf+0x121>
  10119f:	83 f8 64             	cmp    eax,0x64
  1011a2:	0f 8f b6 00 00 00    	jg     10125e <b_sc_kprintf+0x189>
  1011a8:	83 f8 25             	cmp    eax,0x25
  1011ab:	74 0a                	je     1011b7 <b_sc_kprintf+0xe2>
  1011ad:	83 f8 63             	cmp    eax,0x63
  1011b0:	74 1b                	je     1011cd <b_sc_kprintf+0xf8>
  1011b2:	e9 a7 00 00 00       	jmp    10125e <b_sc_kprintf+0x189>
  1011b7:	83 ec 04             	sub    esp,0x4
  1011ba:	6a 0f                	push   0xf
  1011bc:	6a 00                	push   0x0
  1011be:	6a 25                	push   0x25
  1011c0:	e8 86 f2 ff ff       	call   10044b <b_sc_print_char_at_cursor>
  1011c5:	83 c4 10             	add    esp,0x10
  1011c8:	e9 b0 00 00 00       	jmp    10127d <b_sc_kprintf+0x1a8>
  1011cd:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
  1011d0:	8d 50 04             	lea    edx,[eax+0x4]
  1011d3:	89 55 e4             	mov    DWORD PTR [ebp-0x1c],edx
  1011d6:	8b 00                	mov    eax,DWORD PTR [eax]
  1011d8:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
  1011db:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  1011de:	0f be c0             	movsx  eax,al
  1011e1:	83 ec 04             	sub    esp,0x4
  1011e4:	6a 0f                	push   0xf
  1011e6:	6a 00                	push   0x0
  1011e8:	50                   	push   eax
  1011e9:	e8 5d f2 ff ff       	call   10044b <b_sc_print_char_at_cursor>
  1011ee:	83 c4 10             	add    esp,0x10
  1011f1:	e9 87 00 00 00       	jmp    10127d <b_sc_kprintf+0x1a8>
  1011f6:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
  1011f9:	8d 50 04             	lea    edx,[eax+0x4]
  1011fc:	89 55 e4             	mov    DWORD PTR [ebp-0x1c],edx
  1011ff:	8b 00                	mov    eax,DWORD PTR [eax]
  101201:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
  101204:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  101207:	83 ec 04             	sub    esp,0x4
  10120a:	6a 0f                	push   0xf
  10120c:	6a 00                	push   0x0
  10120e:	50                   	push   eax
  10120f:	e8 e0 f9 ff ff       	call   100bf4 <b_sc_print_int_at_cursor>
  101214:	83 c4 10             	add    esp,0x10
  101217:	eb 64                	jmp    10127d <b_sc_kprintf+0x1a8>
  101219:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
  10121c:	8d 50 04             	lea    edx,[eax+0x4]
  10121f:	89 55 e4             	mov    DWORD PTR [ebp-0x1c],edx
  101222:	8b 00                	mov    eax,DWORD PTR [eax]
  101224:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
  101227:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  10122a:	83 ec 04             	sub    esp,0x4
  10122d:	6a 0f                	push   0xf
  10122f:	6a 00                	push   0x0
  101231:	50                   	push   eax
  101232:	e8 7a f6 ff ff       	call   1008b1 <b_sc_print_hex_at_cursor>
  101237:	83 c4 10             	add    esp,0x10
  10123a:	eb 41                	jmp    10127d <b_sc_kprintf+0x1a8>
  10123c:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
  10123f:	8d 50 04             	lea    edx,[eax+0x4]
  101242:	89 55 e4             	mov    DWORD PTR [ebp-0x1c],edx
  101245:	8b 00                	mov    eax,DWORD PTR [eax]
  101247:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
  10124a:	83 ec 04             	sub    esp,0x4
  10124d:	6a 0f                	push   0xf
  10124f:	6a 00                	push   0x0
  101251:	ff 75 e8             	push   DWORD PTR [ebp-0x18]
  101254:	e8 72 fa ff ff       	call   100ccb <b_sc_print_string_at_cursor>
  101259:	83 c4 10             	add    esp,0x10
  10125c:	eb 1f                	jmp    10127d <b_sc_kprintf+0x1a8>
  10125e:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
  101261:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101264:	01 d0                	add    eax,edx
  101266:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  101269:	0f be c0             	movsx  eax,al
  10126c:	83 ec 04             	sub    esp,0x4
  10126f:	6a 0f                	push   0xf
  101271:	6a 00                	push   0x0
  101273:	50                   	push   eax
  101274:	e8 d2 f1 ff ff       	call   10044b <b_sc_print_char_at_cursor>
  101279:	83 c4 10             	add    esp,0x10
  10127c:	90                   	nop
  10127d:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
  101281:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
  101284:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101287:	01 d0                	add    eax,edx
  101289:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  10128c:	84 c0                	test   al,al
  10128e:	0f 85 77 fe ff ff    	jne    10110b <b_sc_kprintf+0x36>
  101294:	83 ec 04             	sub    esp,0x4
  101297:	6a 0f                	push   0xf
  101299:	6a 00                	push   0x0
  10129b:	6a 0a                	push   0xa
  10129d:	e8 a9 f1 ff ff       	call   10044b <b_sc_print_char_at_cursor>
  1012a2:	83 c4 10             	add    esp,0x10
  1012a5:	0f b7 05 08 40 10 00 	movzx  eax,WORD PTR ds:0x104008
  1012ac:	0f b7 c0             	movzx  eax,ax
  1012af:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
  1012b2:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  1012b5:	83 c0 01             	add    eax,0x1
  1012b8:	3d cf 07 00 00       	cmp    eax,0x7cf
  1012bd:	76 0f                	jbe    1012ce <b_sc_kprintf+0x1f9>
  1012bf:	e8 11 fc ff ff       	call   100ed5 <b_sc_scroll_down>
  1012c4:	c7 45 f0 80 07 00 00 	mov    DWORD PTR [ebp-0x10],0x780
  1012cb:	eb 01                	jmp    1012ce <b_sc_kprintf+0x1f9>
  1012cd:	90                   	nop
  1012ce:	c9                   	leave
  1012cf:	c3                   	ret

001012d0 <b_strcmp>:
  1012d0:	55                   	push   ebp
  1012d1:	89 e5                	mov    ebp,esp
  1012d3:	83 ec 10             	sub    esp,0x10
  1012d6:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1012d9:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  1012dc:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  1012df:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
  1012e2:	eb 08                	jmp    1012ec <b_strcmp+0x1c>
  1012e4:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
  1012e8:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
  1012ec:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  1012ef:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1012f2:	84 c0                	test   al,al
  1012f4:	74 1a                	je     101310 <b_strcmp+0x40>
  1012f6:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  1012f9:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1012fc:	84 c0                	test   al,al
  1012fe:	74 10                	je     101310 <b_strcmp+0x40>
  101300:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  101303:	0f b6 10             	movzx  edx,BYTE PTR [eax]
  101306:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101309:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  10130c:	38 c2                	cmp    dl,al
  10130e:	74 d4                	je     1012e4 <b_strcmp+0x14>
  101310:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  101313:	0f b6 10             	movzx  edx,BYTE PTR [eax]
  101316:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101319:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  10131c:	38 d0                	cmp    al,dl
  10131e:	0f 92 c0             	setb   al
  101321:	0f b6 d0             	movzx  edx,al
  101324:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101327:	0f b6 08             	movzx  ecx,BYTE PTR [eax]
  10132a:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10132d:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  101330:	38 c8                	cmp    al,cl
  101332:	0f 92 c0             	setb   al
  101335:	0f b6 c0             	movzx  eax,al
  101338:	29 c2                	sub    edx,eax
  10133a:	89 d0                	mov    eax,edx
  10133c:	c9                   	leave
  10133d:	c3                   	ret

0010133e <b_strncmp>:
  10133e:	55                   	push   ebp
  10133f:	89 e5                	mov    ebp,esp
  101341:	83 ec 10             	sub    esp,0x10
  101344:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101347:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  10134a:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  10134d:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
  101350:	eb 08                	jmp    10135a <b_strncmp+0x1c>
  101352:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
  101356:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
  10135a:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
  10135d:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101360:	29 c2                	sub    edx,eax
  101362:	39 55 10             	cmp    DWORD PTR [ebp+0x10],edx
  101365:	7e 24                	jle    10138b <b_strncmp+0x4d>
  101367:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10136a:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  10136d:	84 c0                	test   al,al
  10136f:	74 1a                	je     10138b <b_strncmp+0x4d>
  101371:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101374:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  101377:	84 c0                	test   al,al
  101379:	74 10                	je     10138b <b_strncmp+0x4d>
  10137b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10137e:	0f b6 10             	movzx  edx,BYTE PTR [eax]
  101381:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101384:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  101387:	38 c2                	cmp    dl,al
  101389:	74 c7                	je     101352 <b_strncmp+0x14>
  10138b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10138e:	0f b6 10             	movzx  edx,BYTE PTR [eax]
  101391:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101394:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  101397:	38 d0                	cmp    al,dl
  101399:	0f 92 c0             	setb   al
  10139c:	0f b6 d0             	movzx  edx,al
  10139f:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  1013a2:	0f b6 08             	movzx  ecx,BYTE PTR [eax]
  1013a5:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  1013a8:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1013ab:	38 c8                	cmp    al,cl
  1013ad:	0f 92 c0             	setb   al
  1013b0:	0f b6 c0             	movzx  eax,al
  1013b3:	29 c2                	sub    edx,eax
  1013b5:	89 d0                	mov    eax,edx
  1013b7:	c9                   	leave
  1013b8:	c3                   	ret

001013b9 <b_strlen>:
  1013b9:	55                   	push   ebp
  1013ba:	89 e5                	mov    ebp,esp
  1013bc:	83 ec 10             	sub    esp,0x10
  1013bf:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  1013c2:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  1013c5:	eb 04                	jmp    1013cb <b_strlen+0x12>
  1013c7:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
  1013cb:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  1013ce:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  1013d1:	84 c0                	test   al,al
  1013d3:	75 f2                	jne    1013c7 <b_strlen+0xe>
  1013d5:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  1013d8:	2b 45 08             	sub    eax,DWORD PTR [ebp+0x8]
  1013db:	c9                   	leave
  1013dc:	c3                   	ret

001013dd <b_strncpy>:
  1013dd:	55                   	push   ebp
  1013de:	89 e5                	mov    ebp,esp
  1013e0:	83 ec 10             	sub    esp,0x10
  1013e3:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
  1013ea:	90                   	nop
  1013eb:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  1013ee:	8d 50 01             	lea    edx,[eax+0x1]
  1013f1:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
  1013f4:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
  1013f7:	39 d0                	cmp    eax,edx
  1013f9:	74 1e                	je     101419 <b_strncpy+0x3c>
  1013fb:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
  1013fe:	8d 42 01             	lea    eax,[edx+0x1]
  101401:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
  101404:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101407:	8d 48 01             	lea    ecx,[eax+0x1]
  10140a:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
  10140d:	0f b6 12             	movzx  edx,BYTE PTR [edx]
  101410:	88 10                	mov    BYTE PTR [eax],dl
  101412:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  101415:	84 c0                	test   al,al
  101417:	75 d2                	jne    1013eb <b_strncpy+0xe>
  101419:	90                   	nop
  10141a:	c9                   	leave
  10141b:	c3                   	ret

0010141c <b_memcomp>:
  10141c:	55                   	push   ebp
  10141d:	89 e5                	mov    ebp,esp
  10141f:	83 ec 10             	sub    esp,0x10
  101422:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101425:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
  101428:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  10142b:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  10142e:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
  101435:	eb 25                	jmp    10145c <b_memcomp+0x40>
  101437:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  10143a:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10143d:	01 d0                	add    eax,edx
  10143f:	0f b6 10             	movzx  edx,BYTE PTR [eax]
  101442:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
  101445:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  101448:	01 c8                	add    eax,ecx
  10144a:	0f b6 00             	movzx  eax,BYTE PTR [eax]
  10144d:	38 c2                	cmp    dl,al
  10144f:	74 07                	je     101458 <b_memcomp+0x3c>
  101451:	b8 00 00 00 00       	mov    eax,0x0
  101456:	eb 11                	jmp    101469 <b_memcomp+0x4d>
  101458:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
  10145c:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10145f:	3b 45 10             	cmp    eax,DWORD PTR [ebp+0x10]
  101462:	72 d3                	jb     101437 <b_memcomp+0x1b>
  101464:	b8 01 00 00 00       	mov    eax,0x1
  101469:	c9                   	leave
  10146a:	c3                   	ret

0010146b <b_memset>:
  10146b:	55                   	push   ebp
  10146c:	89 e5                	mov    ebp,esp
  10146e:	83 ec 14             	sub    esp,0x14
  101471:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  101474:	88 45 ec             	mov    BYTE PTR [ebp-0x14],al
  101477:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  10147a:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
  10147d:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
  101484:	eb 12                	jmp    101498 <b_memset+0x2d>
  101486:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
  101489:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10148c:	01 c2                	add    edx,eax
  10148e:	0f b6 45 ec          	movzx  eax,BYTE PTR [ebp-0x14]
  101492:	88 02                	mov    BYTE PTR [edx],al
  101494:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
  101498:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  10149b:	3b 45 10             	cmp    eax,DWORD PTR [ebp+0x10]
  10149e:	72 e6                	jb     101486 <b_memset+0x1b>
  1014a0:	90                   	nop
  1014a1:	90                   	nop
  1014a2:	c9                   	leave
  1014a3:	c3                   	ret

001014a4 <b_GDT_Initialize>:
  1014a4:	55                   	push   ebp
  1014a5:	89 e5                	mov    ebp,esp
  1014a7:	83 ec 18             	sub    esp,0x18
  1014aa:	66 c7 05 10 40 10 00 	mov    WORD PTR ds:0x104010,0x0
  1014b1:	00 00 
  1014b3:	66 c7 05 12 40 10 00 	mov    WORD PTR ds:0x104012,0x0
  1014ba:	00 00 
  1014bc:	c6 05 14 40 10 00 00 	mov    BYTE PTR ds:0x104014,0x0
  1014c3:	c6 05 15 40 10 00 00 	mov    BYTE PTR ds:0x104015,0x0
  1014ca:	c6 05 16 40 10 00 00 	mov    BYTE PTR ds:0x104016,0x0
  1014d1:	c6 05 17 40 10 00 00 	mov    BYTE PTR ds:0x104017,0x0
  1014d8:	66 c7 05 18 40 10 00 	mov    WORD PTR ds:0x104018,0xffff
  1014df:	ff ff 
  1014e1:	66 c7 05 1a 40 10 00 	mov    WORD PTR ds:0x10401a,0x0
  1014e8:	00 00 
  1014ea:	c6 05 1c 40 10 00 00 	mov    BYTE PTR ds:0x10401c,0x0
  1014f1:	c6 05 1d 40 10 00 9a 	mov    BYTE PTR ds:0x10401d,0x9a
  1014f8:	c6 05 1e 40 10 00 cf 	mov    BYTE PTR ds:0x10401e,0xcf
  1014ff:	c6 05 1f 40 10 00 00 	mov    BYTE PTR ds:0x10401f,0x0
  101506:	66 c7 05 20 40 10 00 	mov    WORD PTR ds:0x104020,0xffff
  10150d:	ff ff 
  10150f:	66 c7 05 22 40 10 00 	mov    WORD PTR ds:0x104022,0x0
  101516:	00 00 
  101518:	c6 05 24 40 10 00 00 	mov    BYTE PTR ds:0x104024,0x0
  10151f:	c6 05 25 40 10 00 92 	mov    BYTE PTR ds:0x104025,0x92
  101526:	c6 05 26 40 10 00 cf 	mov    BYTE PTR ds:0x104026,0xcf
  10152d:	c6 05 27 40 10 00 00 	mov    BYTE PTR ds:0x104027,0x0
  101534:	66 c7 45 f2 17 00    	mov    WORD PTR [ebp-0xe],0x17
  10153a:	b8 10 40 10 00       	mov    eax,0x104010
  10153f:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  101542:	83 ec 0c             	sub    esp,0xc
  101545:	8d 45 f2             	lea    eax,[ebp-0xe]
  101548:	50                   	push   eax
  101549:	e8 22 00 00 00       	call   101570 <b_GDT_load>
  10154e:	83 c4 10             	add    esp,0x10
  101551:	66 b8 10 00          	mov    ax,0x10
  101555:	8e d8                	mov    ds,eax
  101557:	8e c0                	mov    es,eax
  101559:	8e e0                	mov    fs,eax
  10155b:	8e e8                	mov    gs,eax
  10155d:	8e d0                	mov    ss,eax
  10155f:	ea 66 15 10 00 08 00 	jmp    0x8:0x101566

00101566 <.1>:
  101566:	90                   	nop
  101567:	c9                   	leave
  101568:	c3                   	ret
  101569:	66 90                	xchg   ax,ax
  10156b:	66 90                	xchg   ax,ax
  10156d:	66 90                	xchg   ax,ax
  10156f:	90                   	nop

00101570 <b_GDT_load>:
  101570:	55                   	push   ebp
  101571:	89 e5                	mov    ebp,esp
  101573:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101576:	0f 01 10             	lgdtd  [eax]
  101579:	89 ec                	mov    esp,ebp
  10157b:	5d                   	pop    ebp
  10157c:	c3                   	ret

0010157d <b_mmu_init>:
  10157d:	55                   	push   ebp
  10157e:	89 e5                	mov    ebp,esp
  101580:	83 ec 38             	sub    esp,0x38
  101583:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101586:	8b 50 30             	mov    edx,DWORD PTR [eax+0x30]
  101589:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  10158c:	8b 40 2c             	mov    eax,DWORD PTR [eax+0x2c]
  10158f:	01 d0                	add    eax,edx
  101591:	a3 10 b0 10 00       	mov    ds:0x10b010,eax
  101596:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101599:	8b 40 30             	mov    eax,DWORD PTR [eax+0x30]
  10159c:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  10159f:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
  1015a6:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
  1015ad:	a1 78 22 10 00       	mov    eax,ds:0x102278
  1015b2:	83 ec 08             	sub    esp,0x8
  1015b5:	50                   	push   eax
  1015b6:	68 a8 20 10 00       	push   0x1020a8
  1015bb:	e8 15 fb ff ff       	call   1010d5 <b_sc_kprintf>
  1015c0:	83 c4 10             	add    esp,0x10
  1015c3:	e9 23 01 00 00       	jmp    1016eb <b_mmu_init+0x16e>
  1015c8:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1015cb:	8b 50 08             	mov    edx,DWORD PTR [eax+0x8]
  1015ce:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
  1015d1:	89 c1                	mov    ecx,eax
  1015d3:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  1015d6:	89 d0                	mov    eax,edx
  1015d8:	01 c0                	add    eax,eax
  1015da:	01 d0                	add    eax,edx
  1015dc:	c1 e0 02             	shl    eax,0x2
  1015df:	05 00 50 10 00       	add    eax,0x105000
  1015e4:	89 08                	mov    DWORD PTR [eax],ecx
  1015e6:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1015e9:	8b 50 10             	mov    edx,DWORD PTR [eax+0x10]
  1015ec:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
  1015ef:	89 c1                	mov    ecx,eax
  1015f1:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  1015f4:	89 d0                	mov    eax,edx
  1015f6:	01 c0                	add    eax,eax
  1015f8:	01 d0                	add    eax,edx
  1015fa:	c1 e0 02             	shl    eax,0x2
  1015fd:	05 04 50 10 00       	add    eax,0x105004
  101602:	89 08                	mov    DWORD PTR [eax],ecx
  101604:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101607:	8b 48 14             	mov    ecx,DWORD PTR [eax+0x14]
  10160a:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  10160d:	89 d0                	mov    eax,edx
  10160f:	01 c0                	add    eax,eax
  101611:	01 d0                	add    eax,edx
  101613:	c1 e0 02             	shl    eax,0x2
  101616:	05 08 50 10 00       	add    eax,0x105008
  10161b:	89 08                	mov    DWORD PTR [eax],ecx
  10161d:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
  101620:	89 d0                	mov    eax,edx
  101622:	01 c0                	add    eax,eax
  101624:	01 d0                	add    eax,edx
  101626:	c1 e0 02             	shl    eax,0x2
  101629:	05 08 50 10 00       	add    eax,0x105008
  10162e:	8b 00                	mov    eax,DWORD PTR [eax]
  101630:	83 f8 01             	cmp    eax,0x1
  101633:	0f 85 9e 00 00 00    	jne    1016d7 <b_mmu_init+0x15a>
  101639:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  10163c:	8b 50 08             	mov    edx,DWORD PTR [eax+0x8]
  10163f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
  101642:	89 c1                	mov    ecx,eax
  101644:	8b 55 ec             	mov    edx,DWORD PTR [ebp-0x14]
  101647:	89 d0                	mov    eax,edx
  101649:	01 c0                	add    eax,eax
  10164b:	01 d0                	add    eax,edx
  10164d:	c1 e0 02             	shl    eax,0x2
  101650:	05 00 80 10 00       	add    eax,0x108000
  101655:	89 08                	mov    DWORD PTR [eax],ecx
  101657:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  10165a:	8b 50 10             	mov    edx,DWORD PTR [eax+0x10]
  10165d:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
  101660:	89 c1                	mov    ecx,eax
  101662:	8b 55 ec             	mov    edx,DWORD PTR [ebp-0x14]
  101665:	89 d0                	mov    eax,edx
  101667:	01 c0                	add    eax,eax
  101669:	01 d0                	add    eax,edx
  10166b:	c1 e0 02             	shl    eax,0x2
  10166e:	05 04 80 10 00       	add    eax,0x108004
  101673:	89 08                	mov    DWORD PTR [eax],ecx
  101675:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101678:	8b 48 14             	mov    ecx,DWORD PTR [eax+0x14]
  10167b:	8b 55 ec             	mov    edx,DWORD PTR [ebp-0x14]
  10167e:	89 d0                	mov    eax,edx
  101680:	01 c0                	add    eax,eax
  101682:	01 d0                	add    eax,edx
  101684:	c1 e0 02             	shl    eax,0x2
  101687:	05 08 80 10 00       	add    eax,0x108008
  10168c:	89 08                	mov    DWORD PTR [eax],ecx
  10168e:	83 7d ec 00          	cmp    DWORD PTR [ebp-0x14],0x0
  101692:	75 0a                	jne    10169e <b_mmu_init+0x121>
  101694:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  101697:	a3 00 b0 10 00       	mov    ds:0x10b000,eax
  10169c:	eb 35                	jmp    1016d3 <b_mmu_init+0x156>
  10169e:	8b 55 ec             	mov    edx,DWORD PTR [ebp-0x14]
  1016a1:	89 d0                	mov    eax,edx
  1016a3:	01 c0                	add    eax,eax
  1016a5:	01 d0                	add    eax,edx
  1016a7:	c1 e0 02             	shl    eax,0x2
  1016aa:	05 04 80 10 00       	add    eax,0x108004
  1016af:	8b 08                	mov    ecx,DWORD PTR [eax]
  1016b1:	8b 15 00 b0 10 00    	mov    edx,DWORD PTR ds:0x10b000
  1016b7:	89 d0                	mov    eax,edx
  1016b9:	01 c0                	add    eax,eax
  1016bb:	01 d0                	add    eax,edx
  1016bd:	c1 e0 02             	shl    eax,0x2
  1016c0:	05 04 80 10 00       	add    eax,0x108004
  1016c5:	8b 00                	mov    eax,DWORD PTR [eax]
  1016c7:	39 c8                	cmp    eax,ecx
  1016c9:	73 08                	jae    1016d3 <b_mmu_init+0x156>
  1016cb:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
  1016ce:	a3 00 b0 10 00       	mov    ds:0x10b000,eax
  1016d3:	83 45 ec 01          	add    DWORD PTR [ebp-0x14],0x1
  1016d7:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1016da:	8b 10                	mov    edx,DWORD PTR [eax]
  1016dc:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  1016df:	01 d0                	add    eax,edx
  1016e1:	83 c0 04             	add    eax,0x4
  1016e4:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  1016e7:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
  1016eb:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
  1016ee:	a1 10 b0 10 00       	mov    eax,ds:0x10b010
  1016f3:	39 c2                	cmp    edx,eax
  1016f5:	0f 82 cd fe ff ff    	jb     1015c8 <b_mmu_init+0x4b>
  1016fb:	83 ec 0c             	sub    esp,0xc
  1016fe:	68 be 20 10 00       	push   0x1020be
  101703:	e8 cd f9 ff ff       	call   1010d5 <b_sc_kprintf>
  101708:	83 c4 10             	add    esp,0x10
  10170b:	8b 15 00 b0 10 00    	mov    edx,DWORD PTR ds:0x10b000
  101711:	89 d0                	mov    eax,edx
  101713:	01 c0                	add    eax,eax
  101715:	01 d0                	add    eax,edx
  101717:	c1 e0 02             	shl    eax,0x2
  10171a:	05 00 80 10 00       	add    eax,0x108000
  10171f:	8b 00                	mov    eax,DWORD PTR [eax]
  101721:	05 00 10 00 00       	add    eax,0x1000
  101726:	25 00 f0 ff ff       	and    eax,0xfffff000
  10172b:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
  10172e:	eb 12                	jmp    101742 <b_mmu_init+0x1c5>
  101730:	b8 c8 2b 51 00       	mov    eax,0x512bc8
  101735:	05 00 10 00 00       	add    eax,0x1000
  10173a:	25 00 f0 ff ff       	and    eax,0xfffff000
  10173f:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
  101742:	b8 c8 2b 51 00       	mov    eax,0x512bc8
  101747:	05 00 10 00 00       	add    eax,0x1000
  10174c:	25 00 f0 ff ff       	and    eax,0xfffff000
  101751:	39 45 e8             	cmp    DWORD PTR [ebp-0x18],eax
  101754:	72 da                	jb     101730 <b_mmu_init+0x1b3>
  101756:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
  101759:	89 45 d0             	mov    DWORD PTR [ebp-0x30],eax
  10175c:	8b 45 d0             	mov    eax,DWORD PTR [ebp-0x30]
  10175f:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
  101762:	89 10                	mov    DWORD PTR [eax],edx
  101764:	8b 15 00 b0 10 00    	mov    edx,DWORD PTR ds:0x10b000
  10176a:	89 d0                	mov    eax,edx
  10176c:	01 c0                	add    eax,eax
  10176e:	01 d0                	add    eax,edx
  101770:	c1 e0 02             	shl    eax,0x2
  101773:	05 04 80 10 00       	add    eax,0x108004
  101778:	8b 08                	mov    ecx,DWORD PTR [eax]
  10177a:	8b 15 00 b0 10 00    	mov    edx,DWORD PTR ds:0x10b000
  101780:	89 d0                	mov    eax,edx
  101782:	01 c0                	add    eax,eax
  101784:	01 d0                	add    eax,edx
  101786:	c1 e0 02             	shl    eax,0x2
  101789:	05 00 80 10 00       	add    eax,0x108000
  10178e:	8b 00                	mov    eax,DWORD PTR [eax]
  101790:	01 c8                	add    eax,ecx
  101792:	2b 45 e8             	sub    eax,DWORD PTR [ebp-0x18]
  101795:	89 c2                	mov    edx,eax
  101797:	8b 45 d0             	mov    eax,DWORD PTR [ebp-0x30]
  10179a:	89 50 04             	mov    DWORD PTR [eax+0x4],edx
  10179d:	8b 45 d0             	mov    eax,DWORD PTR [ebp-0x30]
  1017a0:	c7 40 08 00 00 00 00 	mov    DWORD PTR [eax+0x8],0x0
  1017a7:	8b 45 d0             	mov    eax,DWORD PTR [ebp-0x30]
  1017aa:	c7 40 0c 00 00 00 00 	mov    DWORD PTR [eax+0xc],0x0
  1017b1:	8b 45 d0             	mov    eax,DWORD PTR [ebp-0x30]
  1017b4:	a3 78 22 10 00       	mov    ds:0x102278,eax
  1017b9:	b8 04 d0 50 00       	mov    eax,0x50d004
  1017be:	ba 00 00 10 00       	mov    edx,0x100000
  1017c3:	29 d0                	sub    eax,edx
  1017c5:	b9 04 d0 50 00       	mov    ecx,0x50d004
  1017ca:	ba 00 00 10 00       	mov    edx,0x100000
  1017cf:	50                   	push   eax
  1017d0:	51                   	push   ecx
  1017d1:	52                   	push   edx
  1017d2:	68 d8 20 10 00       	push   0x1020d8
  1017d7:	e8 f9 f8 ff ff       	call   1010d5 <b_sc_kprintf>
  1017dc:	83 c4 10             	add    esp,0x10
  1017df:	b8 c8 4b 00 c0       	mov    eax,0xc0004bc8
  1017e4:	ba 00 00 00 c0       	mov    edx,0xc0000000
  1017e9:	29 d0                	sub    eax,edx
  1017eb:	b9 c8 4b 00 c0       	mov    ecx,0xc0004bc8
  1017f0:	ba 00 00 00 c0       	mov    edx,0xc0000000
  1017f5:	50                   	push   eax
  1017f6:	51                   	push   ecx
  1017f7:	52                   	push   edx
  1017f8:	68 00 21 10 00       	push   0x102100
  1017fd:	e8 d3 f8 ff ff       	call   1010d5 <b_sc_kprintf>
  101802:	83 c4 10             	add    esp,0x10
  101805:	ba c8 2b 51 00       	mov    edx,0x512bc8
  10180a:	b8 00 e0 50 00       	mov    eax,0x50e000
  10180f:	83 ec 04             	sub    esp,0x4
  101812:	52                   	push   edx
  101813:	50                   	push   eax
  101814:	68 24 21 10 00       	push   0x102124
  101819:	e8 b7 f8 ff ff       	call   1010d5 <b_sc_kprintf>
  10181e:	83 c4 10             	add    esp,0x10
  101821:	b8 c8 2b 51 00       	mov    eax,0x512bc8
  101826:	ba 00 e0 50 00       	mov    edx,0x50e000
  10182b:	29 d0                	sub    eax,edx
  10182d:	83 ec 08             	sub    esp,0x8
  101830:	50                   	push   eax
  101831:	68 4b 21 10 00       	push   0x10214b
  101836:	e8 9a f8 ff ff       	call   1010d5 <b_sc_kprintf>
  10183b:	83 c4 10             	add    esp,0x10
  10183e:	b8 00 c0 10 00       	mov    eax,0x10c000
  101843:	83 ec 08             	sub    esp,0x8
  101846:	50                   	push   eax
  101847:	68 64 21 10 00       	push   0x102164
  10184c:	e8 84 f8 ff ff       	call   1010d5 <b_sc_kprintf>
  101851:	83 c4 10             	add    esp,0x10
  101854:	b8 00 d0 10 00       	mov    eax,0x10d000
  101859:	83 ec 08             	sub    esp,0x8
  10185c:	50                   	push   eax
  10185d:	68 77 21 10 00       	push   0x102177
  101862:	e8 6e f8 ff ff       	call   1010d5 <b_sc_kprintf>
  101867:	83 c4 10             	add    esp,0x10
  10186a:	83 ec 0c             	sub    esp,0xc
  10186d:	68 87 21 10 00       	push   0x102187
  101872:	e8 5e f8 ff ff       	call   1010d5 <b_sc_kprintf>
  101877:	83 c4 10             	add    esp,0x10
  10187a:	c7 45 e4 00 00 10 00 	mov    DWORD PTR [ebp-0x1c],0x100000
  101881:	eb 1a                	jmp    10189d <b_mmu_init+0x320>
  101883:	83 ec 04             	sub    esp,0x4
  101886:	6a 03                	push   0x3
  101888:	ff 75 e4             	push   DWORD PTR [ebp-0x1c]
  10188b:	ff 75 e4             	push   DWORD PTR [ebp-0x1c]
  10188e:	e8 dc 01 00 00       	call   101a6f <b_map_page>
  101893:	83 c4 10             	add    esp,0x10
  101896:	81 45 e4 00 10 00 00 	add    DWORD PTR [ebp-0x1c],0x1000
  10189d:	b8 c8 2b 51 00       	mov    eax,0x512bc8
  1018a2:	05 00 10 00 00       	add    eax,0x1000
  1018a7:	25 00 f0 ff ff       	and    eax,0xfffff000
  1018ac:	39 45 e4             	cmp    DWORD PTR [ebp-0x1c],eax
  1018af:	72 d2                	jb     101883 <b_mmu_init+0x306>
  1018b1:	83 ec 0c             	sub    esp,0xc
  1018b4:	68 9f 21 10 00       	push   0x10219f
  1018b9:	e8 17 f8 ff ff       	call   1010d5 <b_sc_kprintf>
  1018be:	83 c4 10             	add    esp,0x10
  1018c1:	c7 45 e0 00 80 0b 00 	mov    DWORD PTR [ebp-0x20],0xb8000
  1018c8:	eb 1a                	jmp    1018e4 <b_mmu_init+0x367>
  1018ca:	83 ec 04             	sub    esp,0x4
  1018cd:	6a 03                	push   0x3
  1018cf:	ff 75 e0             	push   DWORD PTR [ebp-0x20]
  1018d2:	ff 75 e0             	push   DWORD PTR [ebp-0x20]
  1018d5:	e8 95 01 00 00       	call   101a6f <b_map_page>
  1018da:	83 c4 10             	add    esp,0x10
  1018dd:	81 45 e0 00 10 00 00 	add    DWORD PTR [ebp-0x20],0x1000
  1018e4:	81 7d e0 ff 8f 0b 00 	cmp    DWORD PTR [ebp-0x20],0xb8fff
  1018eb:	76 dd                	jbe    1018ca <b_mmu_init+0x34d>
  1018ed:	83 ec 0c             	sub    esp,0xc
  1018f0:	68 b7 21 10 00       	push   0x1021b7
  1018f5:	e8 db f7 ff ff       	call   1010d5 <b_sc_kprintf>
  1018fa:	83 c4 10             	add    esp,0x10
  1018fd:	b8 00 e0 50 00       	mov    eax,0x50e000
  101902:	25 00 f0 ff ff       	and    eax,0xfffff000
  101907:	89 45 dc             	mov    DWORD PTR [ebp-0x24],eax
  10190a:	eb 2e                	jmp    10193a <b_mmu_init+0x3bd>
  10190c:	ba 00 00 00 c0       	mov    edx,0xc0000000
  101911:	b8 00 e0 50 00       	mov    eax,0x50e000
  101916:	25 00 f0 ff ff       	and    eax,0xfffff000
  10191b:	29 c2                	sub    edx,eax
  10191d:	8b 45 dc             	mov    eax,DWORD PTR [ebp-0x24]
  101920:	01 d0                	add    eax,edx
  101922:	83 ec 04             	sub    esp,0x4
  101925:	6a 03                	push   0x3
  101927:	50                   	push   eax
  101928:	ff 75 dc             	push   DWORD PTR [ebp-0x24]
  10192b:	e8 3f 01 00 00       	call   101a6f <b_map_page>
  101930:	83 c4 10             	add    esp,0x10
  101933:	81 45 dc 00 10 00 00 	add    DWORD PTR [ebp-0x24],0x1000
  10193a:	b8 c8 2b 51 00       	mov    eax,0x512bc8
  10193f:	05 00 10 00 00       	add    eax,0x1000
  101944:	25 00 f0 ff ff       	and    eax,0xfffff000
  101949:	39 45 dc             	cmp    DWORD PTR [ebp-0x24],eax
  10194c:	72 be                	jb     10190c <b_mmu_init+0x38f>
  10194e:	83 ec 0c             	sub    esp,0xc
  101951:	68 d2 21 10 00       	push   0x1021d2
  101956:	e8 7a f7 ff ff       	call   1010d5 <b_sc_kprintf>
  10195b:	83 c4 10             	add    esp,0x10
  10195e:	b8 c8 2b 51 00       	mov    eax,0x512bc8
  101963:	05 00 10 00 00       	add    eax,0x1000
  101968:	25 00 f0 ff ff       	and    eax,0xfffff000
  10196d:	83 ec 08             	sub    esp,0x8
  101970:	50                   	push   eax
  101971:	68 ec 21 10 00       	push   0x1021ec
  101976:	e8 5a f7 ff ff       	call   1010d5 <b_sc_kprintf>
  10197b:	83 c4 10             	add    esp,0x10
  10197e:	ba 00 50 00 c0       	mov    edx,0xc0005000
  101983:	a1 78 22 10 00       	mov    eax,ds:0x102278
  101988:	83 ec 04             	sub    esp,0x4
  10198b:	6a 03                	push   0x3
  10198d:	52                   	push   edx
  10198e:	50                   	push   eax
  10198f:	e8 db 00 00 00       	call   101a6f <b_map_page>
  101994:	83 c4 10             	add    esp,0x10
  101997:	b8 00 c0 10 00       	mov    eax,0x10c000
  10199c:	83 ec 0c             	sub    esp,0xc
  10199f:	50                   	push   eax
  1019a0:	e8 3f 02 00 00       	call   101be4 <__enable_paging>
  1019a5:	83 c4 10             	add    esp,0x10
  1019a8:	a1 78 22 10 00       	mov    eax,ds:0x102278
  1019ad:	a3 0c b0 10 00       	mov    ds:0x10b00c,eax
  1019b2:	c7 05 04 b0 10 00 00 	mov    DWORD PTR ds:0x10b004,0xfffff000
  1019b9:	f0 ff ff 
  1019bc:	c7 05 08 b0 10 00 00 	mov    DWORD PTR ds:0x10b008,0xffc00000
  1019c3:	00 c0 ff 
  1019c6:	83 ec 0c             	sub    esp,0xc
  1019c9:	68 0b 22 10 00       	push   0x10220b
  1019ce:	e8 02 f7 ff ff       	call   1010d5 <b_sc_kprintf>
  1019d3:	83 c4 10             	add    esp,0x10
  1019d6:	c7 45 d8 00 d0 10 00 	mov    DWORD PTR [ebp-0x28],0x10d000
  1019dd:	eb 29                	jmp    101a08 <b_mmu_init+0x48b>
  1019df:	b8 00 d0 10 00       	mov    eax,0x10d000
  1019e4:	ba 00 00 c0 ff       	mov    edx,0xffc00000
  1019e9:	29 c2                	sub    edx,eax
  1019eb:	8b 45 d8             	mov    eax,DWORD PTR [ebp-0x28]
  1019ee:	01 d0                	add    eax,edx
  1019f0:	83 ec 04             	sub    esp,0x4
  1019f3:	6a 03                	push   0x3
  1019f5:	50                   	push   eax
  1019f6:	ff 75 d8             	push   DWORD PTR [ebp-0x28]
  1019f9:	e8 71 00 00 00       	call   101a6f <b_map_page>
  1019fe:	83 c4 10             	add    esp,0x10
  101a01:	81 45 d8 00 10 00 00 	add    DWORD PTR [ebp-0x28],0x1000
  101a08:	b8 00 d0 10 00       	mov    eax,0x10d000
  101a0d:	05 00 00 40 00       	add    eax,0x400000
  101a12:	39 45 d8             	cmp    DWORD PTR [ebp-0x28],eax
  101a15:	72 c8                	jb     1019df <b_mmu_init+0x462>
  101a17:	83 ec 0c             	sub    esp,0xc
  101a1a:	68 1f 22 10 00       	push   0x10221f
  101a1f:	e8 b1 f6 ff ff       	call   1010d5 <b_sc_kprintf>
  101a24:	83 c4 10             	add    esp,0x10
  101a27:	c7 45 d4 00 c0 10 00 	mov    DWORD PTR [ebp-0x2c],0x10c000
  101a2e:	eb 29                	jmp    101a59 <b_mmu_init+0x4dc>
  101a30:	b8 00 c0 10 00       	mov    eax,0x10c000
  101a35:	ba 00 f0 ff ff       	mov    edx,0xfffff000
  101a3a:	29 c2                	sub    edx,eax
  101a3c:	8b 45 d4             	mov    eax,DWORD PTR [ebp-0x2c]
  101a3f:	01 d0                	add    eax,edx
  101a41:	83 ec 04             	sub    esp,0x4
  101a44:	6a 03                	push   0x3
  101a46:	50                   	push   eax
  101a47:	ff 75 d4             	push   DWORD PTR [ebp-0x2c]
  101a4a:	e8 20 00 00 00       	call   101a6f <b_map_page>
  101a4f:	83 c4 10             	add    esp,0x10
  101a52:	81 45 d4 00 10 00 00 	add    DWORD PTR [ebp-0x2c],0x1000
  101a59:	b8 00 c0 10 00       	mov    eax,0x10c000
  101a5e:	05 00 10 00 00       	add    eax,0x1000
  101a63:	39 45 d4             	cmp    DWORD PTR [ebp-0x2c],eax
  101a66:	72 c8                	jb     101a30 <b_mmu_init+0x4b3>
  101a68:	b8 04 b0 10 00       	mov    eax,0x10b004
  101a6d:	c9                   	leave
  101a6e:	c3                   	ret

00101a6f <b_map_page>:
  101a6f:	55                   	push   ebp
  101a70:	89 e5                	mov    ebp,esp
  101a72:	83 ec 10             	sub    esp,0x10
  101a75:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  101a78:	c1 e8 16             	shr    eax,0x16
  101a7b:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
  101a7e:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
  101a81:	c1 e8 0c             	shr    eax,0xc
  101a84:	25 ff 03 00 00       	and    eax,0x3ff
  101a89:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  101a8c:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101a8f:	8b 04 85 00 c0 10 00 	mov    eax,DWORD PTR [eax*4+0x10c000]
  101a96:	83 e0 01             	and    eax,0x1
  101a99:	85 c0                	test   eax,eax
  101a9b:	74 14                	je     101ab1 <b_map_page+0x42>
  101a9d:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101aa0:	8b 04 85 00 c0 10 00 	mov    eax,DWORD PTR [eax*4+0x10c000]
  101aa7:	25 00 f0 ff ff       	and    eax,0xfffff000
  101aac:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  101aaf:	eb 23                	jmp    101ad4 <b_map_page+0x65>
  101ab1:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101ab4:	c1 e0 0c             	shl    eax,0xc
  101ab7:	05 00 d0 10 00       	add    eax,0x10d000
  101abc:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
  101abf:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  101ac2:	0b 45 10             	or     eax,DWORD PTR [ebp+0x10]
  101ac5:	83 c8 01             	or     eax,0x1
  101ac8:	89 c2                	mov    edx,eax
  101aca:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
  101acd:	89 14 85 00 c0 10 00 	mov    DWORD PTR [eax*4+0x10c000],edx
  101ad4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101ad7:	25 00 f0 ff ff       	and    eax,0xfffff000
  101adc:	89 c2                	mov    edx,eax
  101ade:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
  101ae1:	25 ff 0f 00 00       	and    eax,0xfff
  101ae6:	09 c2                	or     edx,eax
  101ae8:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101aeb:	8d 0c 85 00 00 00 00 	lea    ecx,[eax*4+0x0]
  101af2:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
  101af5:	01 c8                	add    eax,ecx
  101af7:	83 ca 01             	or     edx,0x1
  101afa:	89 10                	mov    DWORD PTR [eax],edx
  101afc:	90                   	nop
  101afd:	c9                   	leave
  101afe:	c3                   	ret

00101aff <b_allocate_page>:
  101aff:	55                   	push   ebp
  101b00:	89 e5                	mov    ebp,esp
  101b02:	83 ec 18             	sub    esp,0x18
  101b05:	a1 78 22 10 00       	mov    eax,ds:0x102278
  101b0a:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  101b0d:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b10:	83 ec 08             	sub    esp,0x8
  101b13:	50                   	push   eax
  101b14:	68 36 22 10 00       	push   0x102236
  101b19:	e8 b7 f5 ff ff       	call   1010d5 <b_sc_kprintf>
  101b1e:	83 c4 10             	add    esp,0x10
  101b21:	eb 09                	jmp    101b2c <b_allocate_page+0x2d>
  101b23:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b26:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
  101b29:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
  101b2c:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b2f:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
  101b32:	85 c0                	test   eax,eax
  101b34:	75 ed                	jne    101b23 <b_allocate_page+0x24>
  101b36:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b39:	83 ec 08             	sub    esp,0x8
  101b3c:	50                   	push   eax
  101b3d:	68 4c 22 10 00       	push   0x10224c
  101b42:	e8 8e f5 ff ff       	call   1010d5 <b_sc_kprintf>
  101b47:	83 c4 10             	add    esp,0x10
  101b4a:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b4d:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
  101b50:	85 c0                	test   eax,eax
  101b52:	74 0d                	je     101b61 <b_allocate_page+0x62>
  101b54:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b57:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
  101b5a:	c7 40 0c 00 00 00 00 	mov    DWORD PTR [eax+0xc],0x0
  101b61:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b64:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
  101b67:	3d ff 0f 00 00       	cmp    eax,0xfff
  101b6c:	76 12                	jbe    101b80 <b_allocate_page+0x81>
  101b6e:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b71:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
  101b74:	8d 90 00 f0 ff ff    	lea    edx,[eax-0x1000]
  101b7a:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b7d:	89 50 04             	mov    DWORD PTR [eax+0x4],edx
  101b80:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b83:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
  101b86:	3d ff 0f 00 00       	cmp    eax,0xfff
  101b8b:	77 25                	ja     101bb2 <b_allocate_page+0xb3>
  101b8d:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b90:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
  101b93:	85 c0                	test   eax,eax
  101b95:	74 0f                	je     101ba6 <b_allocate_page+0xa7>
  101b97:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101b9a:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
  101b9d:	c7 40 0c 00 00 00 00 	mov    DWORD PTR [eax+0xc],0x0
  101ba4:	eb 0c                	jmp    101bb2 <b_allocate_page+0xb3>
  101ba6:	a1 78 22 10 00       	mov    eax,ds:0x102278
  101bab:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
  101bb2:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101bb5:	8b 10                	mov    edx,DWORD PTR [eax]
  101bb7:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
  101bba:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
  101bbd:	01 d0                	add    eax,edx
  101bbf:	83 c0 01             	add    eax,0x1
  101bc2:	25 00 f0 ff ff       	and    eax,0xfffff000
  101bc7:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
  101bca:	83 ec 04             	sub    esp,0x4
  101bcd:	68 00 10 00 00       	push   0x1000
  101bd2:	6a 00                	push   0x0
  101bd4:	ff 75 f0             	push   DWORD PTR [ebp-0x10]
  101bd7:	e8 8f f8 ff ff       	call   10146b <b_memset>
  101bdc:	83 c4 10             	add    esp,0x10
  101bdf:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
  101be2:	c9                   	leave
  101be3:	c3                   	ret

00101be4 <__enable_paging>:
  101be4:	55                   	push   ebp
  101be5:	89 e5                	mov    ebp,esp
  101be7:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
  101bea:	0f 22 d8             	mov    cr3,eax
  101bed:	0f 20 c0             	mov    eax,cr0
  101bf0:	0d 00 00 00 80       	or     eax,0x80000000
  101bf5:	0f 22 c0             	mov    cr0,eax
  101bf8:	5d                   	pop    ebp
  101bf9:	c3                   	ret

Disassembly of section .b_rodata:

00101bfc <B_RODATA_POS>:
  101bfc:	61                   	popa
  101bfd:	64 77 69             	fs ja  101c69 <B_RODATA_POS+0x6d>
  101c00:	64 75 4f             	fs jne 101c52 <B_RODATA_POS+0x56>
  101c03:	53                   	push   ebx
  101c04:	00 42 6f             	add    BYTE PTR [edx+0x6f],al
  101c07:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101c08:	74 69                	je     101c73 <B_RODATA_POS+0x77>
  101c0a:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101c0b:	67 20 25             	and    BYTE PTR [di],ah
  101c0e:	73 00                	jae    101c10 <B_RODATA_POS+0x14>
  101c10:	30 2e                	xor    BYTE PTR [esi],ch
  101c12:	30 2e                	xor    BYTE PTR [esi],ch
  101c14:	30 61 2d             	xor    BYTE PTR [ecx+0x2d],ah
  101c17:	41                   	inc    ecx
  101c18:	44                   	inc    esp
  101c19:	44                   	inc    esp
  101c1a:	2b 73 63             	sub    esi,DWORD PTR [ebx+0x63]
  101c1d:	68 65 64 75 6c       	push   0x6c756465
  101c22:	65 72 5f             	gs jb  101c84 <B_RODATA_POS+0x88>
  101c25:	7a 6f                	jp     101c96 <B_RODATA_POS+0x9a>
  101c27:	6d                   	ins    DWORD PTR es:[edi],dx
  101c28:	62 69 65             	bound  ebp,QWORD PTR [ecx+0x65]
  101c2b:	43                   	inc    ebx
  101c2c:	61                   	popa
  101c2d:	74 63                	je     101c92 <B_RODATA_POS+0x96>
  101c2f:	68 7e 67 69 74       	push   0x7469677e
  101c34:	32 30                	xor    dh,BYTE PTR [eax]
  101c36:	32 36                	xor    dh,BYTE PTR [esi]
  101c38:	30 31                	xor    BYTE PTR [ecx],dh
  101c3a:	31 36                	xor    DWORD PTR [esi],esi
  101c3c:	00 56 65             	add    BYTE PTR [esi+0x65],dl
  101c3f:	72 73                	jb     101cb4 <B_RODATA_POS+0xb8>
  101c41:	69 6f 6e 3a 20 25 73 	imul   ebp,DWORD PTR [edi+0x6e],0x7325203a
  101c48:	00 00                	add    BYTE PTR [eax],al
  101c4a:	00 00                	add    BYTE PTR [eax],al
  101c4c:	41                   	inc    ecx
  101c4d:	76 61                	jbe    101cb0 <B_RODATA_POS+0xb4>
  101c4f:	69 6c 61 62 6c 65 20 	imul   ebp,DWORD PTR [ecx+eiz*2+0x62],0x7320656c
  101c56:	73 
  101c57:	79 73                	jns    101ccc <B_RODATA_POS+0xd0>
  101c59:	74 65                	je     101cc0 <B_RODATA_POS+0xc4>
  101c5b:	6d                   	ins    DWORD PTR es:[edi],dx
  101c5c:	20 6d 65             	and    BYTE PTR [ebp+0x65],ch
  101c5f:	6d                   	ins    DWORD PTR es:[edi],dx
  101c60:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101c61:	72 79                	jb     101cdc <B_RODATA_POS+0xe0>
  101c63:	3a 20                	cmp    ah,BYTE PTR [eax]
  101c65:	25 69 20 42 79       	and    eax,0x79422069
  101c6a:	74 65                	je     101cd1 <B_RODATA_POS+0xd5>
  101c6c:	73 20                	jae    101c8e <B_RODATA_POS+0x92>
  101c6e:	28 25 69 4b 69 42    	sub    BYTE PTR ds:0x42694b69,ah
  101c74:	2c 20                	sub    al,0x20
  101c76:	25 69 4d 69 42       	and    eax,0x42694d69
  101c7b:	29 00                	sub    DWORD PTR [eax],eax
  101c7d:	00 00                	add    BYTE PTR [eax],al
  101c7f:	00 4e 6f             	add    BYTE PTR [esi+0x6f],cl
  101c82:	74 20                	je     101ca4 <B_RODATA_POS+0xa8>
  101c84:	65 6e                	outs   dx,BYTE PTR gs:[esi]
  101c86:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101c87:	75 67                	jne    101cf0 <B_RODATA_POS+0xf4>
  101c89:	68 20 6d 65 6d       	push   0x6d656d20
  101c8e:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101c8f:	72 79                	jb     101d0a <B_RODATA_POS+0x10e>
  101c91:	20 74 6f 20          	and    BYTE PTR [edi+ebp*2+0x20],dh
  101c95:	62 6f 6f             	bound  ebp,QWORD PTR [edi+0x6f]
  101c98:	74 20                	je     101cba <B_RODATA_POS+0xbe>
  101c9a:	41                   	inc    ecx
  101c9b:	64 77 69             	fs ja  101d07 <B_RODATA_POS+0x10b>
  101c9e:	64 75 4f             	fs jne 101cf0 <B_RODATA_POS+0xf4>
  101ca1:	53                   	push   ebx
  101ca2:	21 20                	and    DWORD PTR [eax],esp
  101ca4:	54                   	push   esp
  101ca5:	68 69 73 20 6d       	push   0x6d207369
  101caa:	61                   	popa
  101cab:	63 68 69             	arpl   WORD PTR [eax+0x69],ebp
  101cae:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101caf:	65 20 77 69          	and    BYTE PTR gs:[edi+0x69],dh
  101cb3:	6c                   	ins    BYTE PTR es:[edi],dx
  101cb4:	6c                   	ins    BYTE PTR es:[edi],dx
  101cb5:	20 6e 6f             	and    BYTE PTR [esi+0x6f],ch
  101cb8:	74 20                	je     101cda <B_RODATA_POS+0xde>
  101cba:	64 6f                	outs   dx,DWORD PTR fs:[esi]
  101cbc:	20 69 74             	and    BYTE PTR [ecx+0x74],ch
  101cbf:	20 3a                	and    BYTE PTR [edx],bh
  101cc1:	28 00                	sub    BYTE PTR [eax],al
  101cc3:	49                   	dec    ecx
  101cc4:	74 73                	je     101d39 <B_RODATA_POS+0x13d>
  101cc6:	20 6e 6f             	and    BYTE PTR [esi+0x6f],ch
  101cc9:	74 20                	je     101ceb <B_RODATA_POS+0xef>
  101ccb:	74 68                	je     101d35 <B_RODATA_POS+0x139>
  101ccd:	65 20 31             	and    BYTE PTR gs:[ecx],dh
  101cd0:	39 39                	cmp    DWORD PTR [ecx],edi
  101cd2:	30 73 20             	xor    BYTE PTR [ebx+0x20],dh
  101cd5:	61                   	popa
  101cd6:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101cd7:	79 6d                	jns    101d46 <B_RODATA_POS+0x14a>
  101cd9:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101cda:	72 65                	jb     101d41 <B_RODATA_POS+0x145>
  101cdc:	2e 2e 2e 00 77 68    	cs cs add BYTE PTR cs:[edi+0x68],dh
  101ce2:	79 20                	jns    101d04 <B_RODATA_POS+0x108>
  101ce4:	61                   	popa
  101ce5:	72 65                	jb     101d4c <B_RODATA_POS+0x150>
  101ce7:	20 79 6f             	and    BYTE PTR [ecx+0x6f],bh
  101cea:	75 20                	jne    101d0c <B_RODATA_POS+0x110>
  101cec:	74 72                	je     101d60 <B_RODATA_POS+0x164>
  101cee:	79 69                	jns    101d59 <B_RODATA_POS+0x15d>
  101cf0:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101cf1:	67 20 74 6f          	and    BYTE PTR [si+0x6f],dh
  101cf5:	20 62 6f             	and    BYTE PTR [edx+0x6f],ah
  101cf8:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101cf9:	74 20                	je     101d1b <B_RODATA_POS+0x11f>
  101cfb:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101cfc:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101cfd:	20 61 20             	and    BYTE PTR [ecx+0x20],ah
  101d00:	73 79                	jae    101d7b <B_RODATA_POS+0x17f>
  101d02:	73 74                	jae    101d78 <B_RODATA_POS+0x17c>
  101d04:	65 6d                	gs ins DWORD PTR es:[edi],dx
  101d06:	20 77 69             	and    BYTE PTR [edi+0x69],dh
  101d09:	74 68                	je     101d73 <B_RODATA_POS+0x177>
  101d0b:	20 6c 65 73          	and    BYTE PTR [ebp+eiz*2+0x73],ch
  101d0f:	73 20                	jae    101d31 <B_RODATA_POS+0x135>
  101d11:	74 68                	je     101d7b <B_RODATA_POS+0x17f>
  101d13:	61                   	popa
  101d14:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101d15:	20 33                	and    BYTE PTR [ebx],dh
  101d17:	32 4d 69             	xor    cl,BYTE PTR [ebp+0x69]
  101d1a:	42                   	inc    edx
  101d1b:	20 6f 66             	and    BYTE PTR [edi+0x66],ch
  101d1e:	20 52 41             	and    BYTE PTR [edx+0x41],dl
  101d21:	4d                   	dec    ebp
  101d22:	3f                   	aas
  101d23:	00 57 68             	add    BYTE PTR [edi+0x68],dl
  101d26:	79 20                	jns    101d48 <B_RODATA_POS+0x14c>
  101d28:	64 6f                	outs   dx,DWORD PTR fs:[esi]
  101d2a:	20 79 6f             	and    BYTE PTR [ecx+0x6f],bh
  101d2d:	75 20                	jne    101d4f <B_RODATA_POS+0x153>
  101d2f:	65 76 65             	gs jbe 101d97 <B_RODATA_POS+0x19b>
  101d32:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101d33:	20 68 61             	and    BYTE PTR [eax+0x61],ch
  101d36:	76 65                	jbe    101d9d <B_RODATA_POS+0x1a1>
  101d38:	20 73 75             	and    BYTE PTR [ebx+0x75],dh
  101d3b:	63 68 20             	arpl   WORD PTR [eax+0x20],ebp
  101d3e:	61                   	popa
  101d3f:	20 62 61             	and    BYTE PTR [edx+0x61],ah
  101d42:	64 20 73 79          	and    BYTE PTR fs:[ebx+0x79],dh
  101d46:	73 74                	jae    101dbc <B_RODATA_POS+0x1c0>
  101d48:	65 6d                	gs ins DWORD PTR es:[edi],dx
  101d4a:	3f                   	aas
  101d4b:	00 00                	add    BYTE PTR [eax],al
  101d4d:	00 00                	add    BYTE PTR [eax],al
  101d4f:	00 53 65             	add    BYTE PTR [ebx+0x65],dl
  101d52:	72 69                	jb     101dbd <B_RODATA_POS+0x1c1>
  101d54:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101d55:	75 73                	jne    101dca <B_RODATA_POS+0x1ce>
  101d57:	6c                   	ins    BYTE PTR es:[edi],dx
  101d58:	79 2c                	jns    101d86 <B_RODATA_POS+0x18a>
  101d5a:	20 67 65             	and    BYTE PTR [edi+0x65],ah
  101d5d:	74 20                	je     101d7f <B_RODATA_POS+0x183>
  101d5f:	61                   	popa
  101d60:	20 62 65             	and    BYTE PTR [edx+0x65],ah
  101d63:	74 74                	je     101dd9 <B_RODATA_POS+0x1dd>
  101d65:	65 72 20             	gs jb  101d88 <B_RODATA_POS+0x18c>
  101d68:	50                   	push   eax
  101d69:	43                   	inc    ebx
  101d6a:	2e 20 49 74          	and    BYTE PTR cs:[ecx+0x74],cl
  101d6e:	73 20                	jae    101d90 <B_RODATA_POS+0x194>
  101d70:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101d71:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101d72:	74 20                	je     101d94 <B_RODATA_POS+0x198>
  101d74:	74 68                	je     101dde <B_RODATA_POS+0x1e2>
  101d76:	61                   	popa
  101d77:	74 20                	je     101d99 <B_RODATA_POS+0x19d>
  101d79:	65 78 70             	gs js  101dec <B_RODATA_POS+0x1f0>
  101d7c:	65 6e                	outs   dx,BYTE PTR gs:[esi]
  101d7e:	73 69                	jae    101de9 <B_RODATA_POS+0x1ed>
  101d80:	76 65                	jbe    101de7 <B_RODATA_POS+0x1eb>
  101d82:	2e 00 79 6f          	add    BYTE PTR cs:[ecx+0x6f],bh
  101d86:	75 20                	jne    101da8 <B_RODATA_POS+0x1ac>
  101d88:	63 61 6e             	arpl   WORD PTR [ecx+0x6e],esp
  101d8b:	20 65 76             	and    BYTE PTR [ebp+0x76],ah
  101d8e:	65 6e                	outs   dx,BYTE PTR gs:[esi]
  101d90:	20 67 65             	and    BYTE PTR [edi+0x65],ah
  101d93:	74 20                	je     101db5 <B_RODATA_POS+0x1b9>
  101d95:	61                   	popa
  101d96:	20 75 73             	and    BYTE PTR [ebp+0x73],dh
  101d99:	65 64 20 6c 61 70    	gs and BYTE PTR fs:[ecx+eiz*2+0x70],ch
  101d9f:	74 6f                	je     101e10 <B_RODATA_POS+0x214>
  101da1:	70 20                	jo     101dc3 <B_RODATA_POS+0x1c7>
  101da3:	66 6f                	outs   dx,WORD PTR ds:[esi]
  101da5:	72 20                	jb     101dc7 <B_RODATA_POS+0x1cb>
  101da7:	6c                   	ins    BYTE PTR es:[edi],dx
  101da8:	69 6b 65 20 35 30 20 	imul   ebp,DWORD PTR [ebx+0x65],0x20303520
  101daf:	62 75 63             	bound  esi,QWORD PTR [ebp+0x63]
  101db2:	6b 73 00 69          	imul   esi,DWORD PTR [ebx+0x0],0x69
  101db6:	66 20 79 6f          	data16 and BYTE PTR [ecx+0x6f],bh
  101dba:	75 20                	jne    101ddc <B_RODATA_POS+0x1e0>
  101dbc:	64 6f                	outs   dx,DWORD PTR fs:[esi]
  101dbe:	20 73 6f             	and    BYTE PTR [ebx+0x6f],dh
  101dc1:	6d                   	ins    DWORD PTR es:[edi],dx
  101dc2:	65 20 72 65          	and    BYTE PTR gs:[edx+0x65],dh
  101dc6:	73 65                	jae    101e2d <B_RODATA_POS+0x231>
  101dc8:	61                   	popa
  101dc9:	72 63                	jb     101e2e <B_RODATA_POS+0x232>
  101dcb:	68 00 77 61 69       	push   0x69617700
  101dd0:	74 2e                	je     101e00 <B_RODATA_POS+0x204>
  101dd2:	2e 20 69 73          	and    BYTE PTR cs:[ecx+0x73],ch
  101dd6:	20 74 68 69          	and    BYTE PTR [eax+ebp*2+0x69],dh
  101dda:	73 20                	jae    101dfc <B_RODATA_POS+0x200>
  101ddc:	61                   	popa
  101ddd:	20 56 4d             	and    BYTE PTR [esi+0x4d],dl
  101de0:	3f                   	aas
  101de1:	00 00                	add    BYTE PTR [eax],al
  101de3:	00 69 66             	add    BYTE PTR [ecx+0x66],ch
  101de6:	20 73 6f             	and    BYTE PTR [ebx+0x6f],dh
  101de9:	2c 20                	sub    al,0x20
  101deb:	74 68                	je     101e55 <B_RODATA_POS+0x259>
  101ded:	61                   	popa
  101dee:	74 73                	je     101e63 <B_RODATA_POS+0x267>
  101df0:	20 70 72             	and    BYTE PTR [eax+0x72],dh
  101df3:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101df4:	62 61 62             	bound  esp,QWORD PTR [ecx+0x62]
  101df7:	6c                   	ins    BYTE PTR es:[edi],dx
  101df8:	79 20                	jns    101e1a <B_RODATA_POS+0x21e>
  101dfa:	77 68                	ja     101e64 <B_RODATA_POS+0x268>
  101dfc:	79 20                	jns    101e1e <B_RODATA_POS+0x222>
  101dfe:	79 6f                	jns    101e6f <B_RODATA_POS+0x273>
  101e00:	75 20                	jne    101e22 <B_RODATA_POS+0x226>
  101e02:	68 61 76 65 20       	push   0x20657661
  101e07:	73 6f                	jae    101e78 <B_RODATA_POS+0x27c>
  101e09:	20 6c 69 74          	and    BYTE PTR [ecx+ebp*2+0x74],ch
  101e0d:	74 6c                	je     101e7b <B_RODATA_POS+0x27f>
  101e0f:	65 20 52 41          	and    BYTE PTR gs:[edx+0x41],dl
  101e13:	4d                   	dec    ebp
  101e14:	2e 00 00             	add    BYTE PTR cs:[eax],al
  101e17:	00 50 6c             	add    BYTE PTR [eax+0x6c],dl
  101e1a:	65 61                	gs popa
  101e1c:	73 65                	jae    101e83 <B_RODATA_POS+0x287>
  101e1e:	20 61 6c             	and    BYTE PTR [ecx+0x6c],ah
  101e21:	6c                   	ins    BYTE PTR es:[edi],dx
  101e22:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101e23:	63 61 74             	arpl   WORD PTR [ecx+0x74],esp
  101e26:	65 20 61 74          	and    BYTE PTR gs:[ecx+0x74],ah
  101e2a:	20 6c 65 61          	and    BYTE PTR [ebp+eiz*2+0x61],ch
  101e2e:	73 74                	jae    101ea4 <B_RODATA_POS+0x2a8>
  101e30:	20 33                	and    BYTE PTR [ebx],dh
  101e32:	32 4d 69             	xor    cl,BYTE PTR [ebp+0x69]
  101e35:	42                   	inc    edx
  101e36:	20 6f 66             	and    BYTE PTR [edi+0x66],ch
  101e39:	20 52 41             	and    BYTE PTR [edx+0x41],dl
  101e3c:	4d                   	dec    ebp
  101e3d:	20 74 6f 20          	and    BYTE PTR [edi+ebp*2+0x20],dh
  101e41:	74 68                	je     101eab <B_RODATA_POS+0x2af>
  101e43:	65 20 56 4d          	and    BYTE PTR gs:[esi+0x4d],dl
  101e47:	2e 00 00             	add    BYTE PTR cs:[eax],al
  101e4a:	00 00                	add    BYTE PTR [eax],al
  101e4c:	41                   	inc    ecx
  101e4d:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101e4e:	64 20 69 6e          	and    BYTE PTR fs:[ecx+0x6e],ch
  101e52:	20 63 61             	and    BYTE PTR [ebx+0x61],ah
  101e55:	73 65                	jae    101ebc <B_RODATA_POS+0x2c0>
  101e57:	20 74 68 69          	and    BYTE PTR [eax+ebp*2+0x69],dh
  101e5b:	73 20                	jae    101e7d <B_RODATA_POS+0x281>
  101e5d:	69 73 20 61 6e 20 65 	imul   esi,DWORD PTR [ebx+0x20],0x65206e61
  101e64:	78 70                	js     101ed6 <B_RODATA_POS+0x2da>
  101e66:	65 72 69             	gs jb  101ed2 <B_RODATA_POS+0x2d6>
  101e69:	6d                   	ins    DWORD PTR es:[edi],dx
  101e6a:	65 6e                	outs   dx,BYTE PTR gs:[esi]
  101e6c:	74 3a                	je     101ea8 <B_RODATA_POS+0x2ac>
  101e6e:	00 00                	add    BYTE PTR [eax],al
  101e70:	69 20 77 69 6c 6c    	imul   esp,DWORD PTR [eax],0x6c6c6977
  101e76:	20 72 65             	and    BYTE PTR [edx+0x65],dh
  101e79:	66 75 73             	data16 jne 101eef <B_RODATA_POS+0x2f3>
  101e7c:	65 20 74 6f 20       	and    BYTE PTR gs:[edi+ebp*2+0x20],dh
  101e81:	62 6f 6f             	bound  ebp,QWORD PTR [edi+0x6f]
  101e84:	74 20                	je     101ea6 <B_RODATA_POS+0x2aa>
  101e86:	75 6e                	jne    101ef6 <B_RODATA_POS+0x2fa>
  101e88:	74 69                	je     101ef3 <B_RODATA_POS+0x2f7>
  101e8a:	6c                   	ins    BYTE PTR es:[edi],dx
  101e8b:	20 69 20             	and    BYTE PTR [ecx+0x20],ch
  101e8e:	68 61 76 65 20       	push   0x20657661
  101e93:	61                   	popa
  101e94:	74 20                	je     101eb6 <B_RODATA_POS+0x2ba>
  101e96:	6c                   	ins    BYTE PTR es:[edi],dx
  101e97:	65 61                	gs popa
  101e99:	73 74                	jae    101f0f <B_RODATA_POS+0x313>
  101e9b:	20 33                	and    BYTE PTR [ebx],dh
  101e9d:	32 4d 69             	xor    cl,BYTE PTR [ebp+0x69]
  101ea0:	42                   	inc    edx
  101ea1:	20 6f 66             	and    BYTE PTR [edi+0x66],ch
  101ea4:	20 55 53             	and    BYTE PTR [ebp+0x53],dl
  101ea7:	41                   	inc    ecx
  101ea8:	42                   	inc    edx
  101ea9:	4c                   	dec    esp
  101eaa:	45                   	inc    ebp
  101eab:	20 52 41             	and    BYTE PTR [edx+0x41],dl
  101eae:	4d                   	dec    ebp
  101eaf:	2e 00 00             	add    BYTE PTR cs:[eax],al
  101eb2:	00 00                	add    BYTE PTR [eax],al
  101eb4:	43                   	inc    ebx
  101eb5:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101eb6:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101eb7:	73 69                	jae    101f22 <B_RODATA_POS+0x326>
  101eb9:	64 65 72 20          	fs gs jb 101edd <B_RODATA_POS+0x2e1>
  101ebd:	67 69 76 69 6e 67 20 	imul   esi,DWORD PTR [bp+0x69],0x7420676e
  101ec4:	74 
  101ec5:	68 65 20 56 4d       	push   0x4d562065
  101eca:	20 61 74             	and    BYTE PTR [ecx+0x74],ah
  101ecd:	20 4c 45 41          	and    BYTE PTR [ebp+eax*2+0x41],cl
  101ed1:	53                   	push   ebx
  101ed2:	54                   	push   esp
  101ed3:	20 31                	and    BYTE PTR [ecx],dh
  101ed5:	32 38                	xor    bh,BYTE PTR [eax]
  101ed7:	4d                   	dec    ebp
  101ed8:	69 42 20 74 6f 20 62 	imul   eax,DWORD PTR [edx+0x20],0x62206f74
  101edf:	65 20 61 62          	and    BYTE PTR gs:[ecx+0x62],ah
  101ee3:	6c                   	ins    BYTE PTR es:[edi],dx
  101ee4:	65 00 74 6f 20       	add    BYTE PTR gs:[edi+ebp*2+0x20],dh
  101ee9:	61                   	popa
  101eea:	63 74 75 61          	arpl   WORD PTR [ebp+esi*2+0x61],esi
  101eee:	6c                   	ins    BYTE PTR es:[edi],dx
  101eef:	6c                   	ins    BYTE PTR es:[edi],dx
  101ef0:	79 20                	jns    101f12 <B_RODATA_POS+0x316>
  101ef2:	64 6f                	outs   dx,DWORD PTR fs:[esi]
  101ef4:	20 61 6e             	and    BYTE PTR [ecx+0x6e],ah
  101ef7:	79 74                	jns    101f6d <B_RODATA_POS+0x371>
  101ef9:	68 69 6e 67 20       	push   0x20676e69
  101efe:	6c                   	ins    BYTE PTR es:[edi],dx
  101eff:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101f00:	6c                   	ins    BYTE PTR es:[edi],dx
  101f01:	00 41 6e             	add    BYTE PTR [ecx+0x6e],al
  101f04:	64 20 69 66          	and    BYTE PTR fs:[ecx+0x66],ch
  101f08:	20 69 74             	and    BYTE PTR [ecx+0x74],ch
  101f0b:	20 69 73             	and    BYTE PTR [ecx+0x73],ch
  101f0e:	20 61 20             	and    BYTE PTR [ecx+0x20],ah
  101f11:	72 65                	jb     101f78 <B_RODATA_POS+0x37c>
  101f13:	61                   	popa
  101f14:	6c                   	ins    BYTE PTR es:[edi],dx
  101f15:	20 73 79             	and    BYTE PTR [ebx+0x79],dh
  101f18:	73 74                	jae    101f8e <B_RODATA_POS+0x392>
  101f1a:	65 6d                	gs ins DWORD PTR es:[edi],dx
  101f1c:	2e 2e 2e 00 57 68    	cs cs add BYTE PTR cs:[edi+0x68],dl
  101f22:	79 3f                	jns    101f63 <B_RODATA_POS+0x367>
  101f24:	20 6a 75             	and    BYTE PTR [edx+0x75],ch
  101f27:	73 74                	jae    101f9d <B_RODATA_POS+0x3a1>
  101f29:	20 77 68             	and    BYTE PTR [edi+0x68],dh
  101f2c:	79 3f                	jns    101f6d <B_RODATA_POS+0x371>
  101f2e:	00 00                	add    BYTE PTR [eax],al
  101f30:	52                   	push   edx
  101f31:	65 6d                	gs ins DWORD PTR es:[edi],dx
  101f33:	65 6d                	gs ins DWORD PTR es:[edi],dx
  101f35:	62 65 72             	bound  esp,QWORD PTR [ebp+0x72]
  101f38:	3a 20                	cmp    ah,BYTE PTR [eax]
  101f3a:	44                   	inc    esp
  101f3b:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101f3c:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101f3d:	27                   	daa
  101f3e:	74 20                	je     101f60 <B_RODATA_POS+0x364>
  101f40:	64 6f                	outs   dx,DWORD PTR fs:[esi]
  101f42:	77 6e                	ja     101fb2 <B_RODATA_POS+0x3b6>
  101f44:	6c                   	ins    BYTE PTR es:[edi],dx
  101f45:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101f46:	61                   	popa
  101f47:	64 20 52 41          	and    BYTE PTR fs:[edx+0x41],dl
  101f4b:	4d                   	dec    ebp
  101f4c:	20 66 72             	and    BYTE PTR [esi+0x72],ah
  101f4f:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101f50:	6d                   	ins    DWORD PTR es:[edi],dx
  101f51:	20 74 68 65          	and    BYTE PTR [eax+ebp*2+0x65],dh
  101f55:	20 69 6e             	and    BYTE PTR [ecx+0x6e],ch
  101f58:	74 65                	je     101fbf <B_RODATA_POS+0x3c3>
  101f5a:	72 6e                	jb     101fca <B_RODATA_POS+0x3ce>
  101f5c:	65 74 2e             	gs je  101f8d <B_RODATA_POS+0x391>
  101f5f:	20 55 6e             	and    BYTE PTR [ebp+0x6e],dl
  101f62:	6c                   	ins    BYTE PTR es:[edi],dx
  101f63:	65 73 73             	gs jae 101fd9 <B_RODATA_POS+0x3dd>
  101f66:	20 79 6f             	and    BYTE PTR [ecx+0x6f],bh
  101f69:	75 20                	jne    101f8b <B_RODATA_POS+0x38f>
  101f6b:	77 61                	ja     101fce <B_RODATA_POS+0x3d2>
  101f6d:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101f6e:	74 00                	je     101f70 <B_RODATA_POS+0x374>
  101f70:	74 6f                	je     101fe1 <B_RODATA_POS+0x3e5>
  101f72:	20 67 69             	and    BYTE PTR [edi+0x69],ah
  101f75:	76 65                	jbe    101fdc <B_RODATA_POS+0x3e0>
  101f77:	20 79 6f             	and    BYTE PTR [ecx+0x6f],bh
  101f7a:	75 72                	jne    101fee <B_RODATA_POS+0x3f2>
  101f7c:	20 63 6f             	and    BYTE PTR [ebx+0x6f],ah
  101f7f:	6d                   	ins    DWORD PTR es:[edi],dx
  101f80:	70 75                	jo     101ff7 <B_RODATA_POS+0x3fb>
  101f82:	74 65                	je     101fe9 <B_RODATA_POS+0x3ed>
  101f84:	72 20                	jb     101fa6 <B_RODATA_POS+0x3aa>
  101f86:	61                   	popa
  101f87:	20 76 69             	and    BYTE PTR [esi+0x69],dh
  101f8a:	72 75                	jb     102001 <B_RODATA_POS+0x405>
  101f8c:	73 2c                	jae    101fba <B_RODATA_POS+0x3be>
  101f8e:	20 61 6e             	and    BYTE PTR [ecx+0x6e],ah
  101f91:	64 20 73 63          	and    BYTE PTR fs:[ebx+0x63],dh
  101f95:	61                   	popa
  101f96:	6d                   	ins    DWORD PTR es:[edi],dx
  101f97:	6d                   	ins    DWORD PTR es:[edi],dx
  101f98:	65 72 73             	gs jb  10200e <B_RODATA_POS+0x412>
  101f9b:	20 79 6f             	and    BYTE PTR [ecx+0x6f],bh
  101f9e:	75 72                	jne    102012 <B_RODATA_POS+0x416>
  101fa0:	20 69 6e             	and    BYTE PTR [ecx+0x6e],ch
  101fa3:	66 6f                	outs   dx,WORD PTR ds:[esi]
  101fa5:	72 6d                	jb     102014 <B_RODATA_POS+0x418>
  101fa7:	61                   	popa
  101fa8:	74 69                	je     102013 <B_RODATA_POS+0x417>
  101faa:	6f                   	outs   dx,DWORD PTR ds:[esi]
  101fab:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101fac:	2e 00 00             	add    BYTE PTR cs:[eax],al
  101faf:	00 50 61             	add    BYTE PTR [eax+0x61],dl
  101fb2:	67 69 6e 67 20 69 73 	imul   ebp,DWORD PTR [bp+0x67],0x20736920
  101fb9:	20 
  101fba:	65 6e                	outs   dx,BYTE PTR gs:[esi]
  101fbc:	61                   	popa
  101fbd:	62 6c 65 64          	bound  ebp,QWORD PTR [ebp+eiz*2+0x64]
  101fc1:	21 2c 20             	and    DWORD PTR [eax+eiz*1],ebp
  101fc4:	74 72                	je     102038 <B_RODATA_POS+0x43c>
  101fc6:	79 69                	jns    102031 <B_RODATA_POS+0x435>
  101fc8:	6e                   	outs   dx,BYTE PTR ds:[esi]
  101fc9:	67 20 74 6f          	and    BYTE PTR [si+0x6f],dh
  101fcd:	20 6a 75             	and    BYTE PTR [edx+0x75],ch
  101fd0:	6d                   	ins    DWORD PTR es:[edi],dx
  101fd1:	70 20                	jo     101ff3 <B_RODATA_POS+0x3f7>
  101fd3:	66 72 6f             	data16 jb 102045 <B_RODATA_POS+0x449>
  101fd6:	6d                   	ins    DWORD PTR es:[edi],dx
  101fd7:	20 70 72             	and    BYTE PTR [eax+0x72],dh
  101fda:	65 6b 65 72 6e       	imul   esp,DWORD PTR gs:[ebp+0x72],0x6e
  101fdf:	65 6c                	gs ins BYTE PTR es:[edi],dx
  101fe1:	20 74 6f 20          	and    BYTE PTR [edi+ebp*2+0x20],dh
  101fe5:	6d                   	ins    DWORD PTR es:[edi],dx
  101fe6:	61                   	popa
  101fe7:	69 6e 00 00 00 48 65 	imul   ebp,DWORD PTR [esi+0x0],0x65480000
  101fee:	79 21                	jns    102011 <B_RODATA_POS+0x415>
  101ff0:	20 6b 4d             	and    BYTE PTR [ebx+0x4d],ch
  101ff3:	61                   	popa
  101ff4:	69 6e 20 73 65 65 6d 	imul   ebp,DWORD PTR [esi+0x20],0x6d656573
  101ffb:	73 20                	jae    10201d <B_RODATA_POS+0x421>
  101ffd:	6c                   	ins    BYTE PTR es:[edi],dx
  101ffe:	69 6b 65 20 61 20 76 	imul   ebp,DWORD PTR [ebx+0x65],0x76206120
  102005:	61                   	popa
  102006:	6c                   	ins    BYTE PTR es:[edi],dx
  102007:	69 64 20 66 75 6e 63 	imul   esp,DWORD PTR [eax+eiz*1+0x66],0x74636e75
  10200e:	74 
  10200f:	69 6f 6e 21 00 6b 4d 	imul   ebp,DWORD PTR [edi+0x6e],0x4d6b0021
  102016:	61                   	popa
  102017:	69 6e 20 64 6f 65 73 	imul   ebp,DWORD PTR [esi+0x20],0x73656f64
  10201e:	20 6e 6f             	and    BYTE PTR [esi+0x6f],ch
  102021:	74 20                	je     102043 <B_RODATA_POS+0x447>
  102023:	73 65                	jae    10208a <B_RODATA_POS+0x48e>
  102025:	65 6d                	gs ins DWORD PTR es:[edi],dx
  102027:	20 6c 69 6b          	and    BYTE PTR [ecx+ebp*2+0x6b],ch
  10202b:	65 20 61 20          	and    BYTE PTR gs:[ecx+0x20],ah
  10202f:	76 61                	jbe    102092 <B_RODATA_POS+0x496>
  102031:	6c                   	ins    BYTE PTR es:[edi],dx
  102032:	69 64 20 66 75 6e 63 	imul   esp,DWORD PTR [eax+eiz*1+0x66],0x74636e75
  102039:	74 
  10203a:	69 6f 6e 21 20 48 61 	imul   ebp,DWORD PTR [edi+0x6e],0x61482021
  102041:	6c                   	ins    BYTE PTR es:[edi],dx
  102042:	74 69                	je     1020ad <B_RODATA_POS+0x4b1>
  102044:	6e                   	outs   dx,BYTE PTR ds:[esi]
  102045:	67 21 00             	and    DWORD PTR [bx+si],eax
  102048:	44                   	inc    esp
  102049:	69 64 20 77 65 20 63 	imul   esp,DWORD PTR [eax+eiz*1+0x77],0x68632065
  102050:	68 
  102051:	61                   	popa
  102052:	6e                   	outs   dx,BYTE PTR ds:[esi]
  102053:	67 65 20 61 6e       	and    BYTE PTR gs:[bx+di+0x6e],ah
  102058:	79 74                	jns    1020ce <B_RODATA_POS+0x4d2>
  10205a:	68 69 6e 67 20       	push   0x20676e69
  10205f:	69 6e 20 74 68 65 20 	imul   ebp,DWORD PTR [esi+0x20],0x20656874
  102066:	70 61                	jo     1020c9 <B_RODATA_POS+0x4cd>
  102068:	67 69 6e 67 20 73 65 	imul   ebp,DWORD PTR [bp+0x67],0x74657320
  10206f:	74 
  102070:	75 70                	jne    1020e2 <B_RODATA_POS+0x4e6>
  102072:	20 6f 72             	and    BYTE PTR [edi+0x72],ch
  102075:	20 74 68 65          	and    BYTE PTR [eax+ebp*2+0x65],dh
  102079:	20 6c 69 6e          	and    BYTE PTR [ecx+ebp*2+0x6e],ch
  10207d:	6b 65 72 20          	imul   esp,DWORD PTR [ebp+0x72],0x20
  102081:	73 63                	jae    1020e6 <B_RODATA_POS+0x4ea>
  102083:	72 69                	jb     1020ee <B_RODATA_POS+0x4f2>
  102085:	70 74                	jo     1020fb <B_RODATA_POS+0x4ff>
  102087:	3f                   	aas
  102088:	00 30                	add    BYTE PTR [eax],dh
  10208a:	31 32                	xor    DWORD PTR [edx],esi
  10208c:	33 34 35 36 37 38 39 	xor    esi,DWORD PTR [esi*1+0x39383736]
  102093:	41                   	inc    ecx
  102094:	42                   	inc    edx
  102095:	43                   	inc    ebx
  102096:	44                   	inc    esp
  102097:	45                   	inc    ebp
  102098:	46                   	inc    esi
  102099:	00 5b 50             	add    BYTE PTR [ebx+0x50],bl
  10209c:	52                   	push   edx
  10209d:	45                   	inc    ebp
  10209e:	4b                   	dec    ebx
  10209f:	45                   	inc    ebp
  1020a0:	52                   	push   edx
  1020a1:	4e                   	dec    esi
  1020a2:	45                   	inc    ebp
  1020a3:	4c                   	dec    esp
  1020a4:	5d                   	pop    ebp
  1020a5:	20 00                	and    BYTE PTR [eax],al
  1020a7:	00 46 72             	add    BYTE PTR [esi+0x72],al
  1020aa:	65 65 6c             	gs gs ins BYTE PTR es:[edi],dx
  1020ad:	69 73 74 20 68 65 61 	imul   esi,DWORD PTR [ebx+0x74],0x61656820
  1020b4:	64 20 61 74          	and    BYTE PTR fs:[ecx+0x74],ah
  1020b8:	20 30                	and    BYTE PTR [eax],dh
  1020ba:	78 25                	js     1020e1 <B_RODATA_POS+0x4e5>
  1020bc:	78 00                	js     1020be <B_RODATA_POS+0x4c2>
  1020be:	50                   	push   eax
  1020bf:	6f                   	outs   dx,DWORD PTR ds:[esi]
  1020c0:	70 75                	jo     102137 <B_RODATA_POS+0x53b>
  1020c2:	6c                   	ins    BYTE PTR es:[edi],dx
  1020c3:	61                   	popa
  1020c4:	74 69                	je     10212f <B_RODATA_POS+0x533>
  1020c6:	6e                   	outs   dx,BYTE PTR ds:[esi]
  1020c7:	67 20 66 72          	and    BYTE PTR [bp+0x72],ah
  1020cb:	65 65 6c             	gs gs ins BYTE PTR es:[edi],dx
  1020ce:	69 73 74 2e 2e 2e 00 	imul   esi,DWORD PTR [ebx+0x74],0x2e2e2e
  1020d5:	00 00                	add    BYTE PTR [eax],al
  1020d7:	00 70 72             	add    BYTE PTR [eax+0x72],dh
  1020da:	65 6b 65 72 6e       	imul   esp,DWORD PTR gs:[ebp+0x72],0x6e
  1020df:	65 6c                	gs ins BYTE PTR es:[edi],dx
  1020e1:	3a 20                	cmp    ah,BYTE PTR [eax]
  1020e3:	30 78 25             	xor    BYTE PTR [eax+0x25],bh
  1020e6:	78 20                	js     102108 <B_RODATA_POS+0x50c>
  1020e8:	74 6f                	je     102159 <B_RODATA_POS+0x55d>
  1020ea:	20 30                	and    BYTE PTR [eax],dh
  1020ec:	78 25                	js     102113 <B_RODATA_POS+0x517>
  1020ee:	78 20                	js     102110 <B_RODATA_POS+0x514>
  1020f0:	28 53 69             	sub    BYTE PTR [ebx+0x69],dl
  1020f3:	7a 65                	jp     10215a <B_RODATA_POS+0x55e>
  1020f5:	3a 20                	cmp    ah,BYTE PTR [eax]
  1020f7:	30 78 25             	xor    BYTE PTR [eax+0x25],bh
  1020fa:	78 29                	js     102125 <B_RODATA_POS+0x529>
  1020fc:	00 00                	add    BYTE PTR [eax],al
  1020fe:	00 00                	add    BYTE PTR [eax],al
  102100:	6b 65 72 6e          	imul   esp,DWORD PTR [ebp+0x72],0x6e
  102104:	65 6c                	gs ins BYTE PTR es:[edi],dx
  102106:	3a 20                	cmp    ah,BYTE PTR [eax]
  102108:	30 78 25             	xor    BYTE PTR [eax+0x25],bh
  10210b:	78 20                	js     10212d <B_RODATA_POS+0x531>
  10210d:	74 6f                	je     10217e <B_RODATA_POS+0x582>
  10210f:	20 30                	and    BYTE PTR [eax],dh
  102111:	78 25                	js     102138 <B_RODATA_POS+0x53c>
  102113:	78 20                	js     102135 <B_RODATA_POS+0x539>
  102115:	28 53 69             	sub    BYTE PTR [ebx+0x69],dl
  102118:	7a 65                	jp     10217f <B_RODATA_POS+0x583>
  10211a:	3a 20                	cmp    ah,BYTE PTR [eax]
  10211c:	30 78 25             	xor    BYTE PTR [eax+0x25],bh
  10211f:	78 29                	js     10214a <B_RODATA_POS+0x54e>
  102121:	00 00                	add    BYTE PTR [eax],al
  102123:	00 6b 65             	add    BYTE PTR [ebx+0x65],ch
  102126:	72 6e                	jb     102196 <B_RODATA_POS+0x59a>
  102128:	65 6c                	gs ins BYTE PTR es:[edi],dx
  10212a:	20 70 68             	and    BYTE PTR [eax+0x68],dh
  10212d:	79 73                	jns    1021a2 <B_RODATA_POS+0x5a6>
  10212f:	69 63 61 6c 20 70 6f 	imul   esp,DWORD PTR [ebx+0x61],0x6f70206c
  102136:	73 69                	jae    1021a1 <B_RODATA_POS+0x5a5>
  102138:	74 69                	je     1021a3 <B_RODATA_POS+0x5a7>
  10213a:	6f                   	outs   dx,DWORD PTR ds:[esi]
  10213b:	6e                   	outs   dx,BYTE PTR ds:[esi]
  10213c:	3a 20                	cmp    ah,BYTE PTR [eax]
  10213e:	30 78 25             	xor    BYTE PTR [eax+0x25],bh
  102141:	78 20                	js     102163 <B_RODATA_POS+0x567>
  102143:	74 6f                	je     1021b4 <B_RODATA_POS+0x5b8>
  102145:	20 30                	and    BYTE PTR [eax],dh
  102147:	78 25                	js     10216e <B_RODATA_POS+0x572>
  102149:	78 00                	js     10214b <B_RODATA_POS+0x54f>
  10214b:	6b 65 72 6e          	imul   esp,DWORD PTR [ebp+0x72],0x6e
  10214f:	65 6c                	gs ins BYTE PTR es:[edi],dx
  102151:	20 70 68             	and    BYTE PTR [eax+0x68],dh
  102154:	79 73                	jns    1021c9 <B_RODATA_POS+0x5cd>
  102156:	69 63 61 6c 20 73 69 	imul   esp,DWORD PTR [ebx+0x61],0x6973206c
  10215d:	7a 65                	jp     1021c4 <B_RODATA_POS+0x5c8>
  10215f:	3a 20                	cmp    ah,BYTE PTR [eax]
  102161:	25 78 00 50 61       	and    eax,0x61500078
  102166:	67 65 20 64 69       	and    BYTE PTR gs:[si+0x69],ah
  10216b:	72 65                	jb     1021d2 <B_RODATA_POS+0x5d6>
  10216d:	63 74 6f 72          	arpl   WORD PTR [edi+ebp*2+0x72],esi
  102171:	79 3a                	jns    1021ad <B_RODATA_POS+0x5b1>
  102173:	20 25 78 00 50 61    	and    BYTE PTR ds:0x61500078,ah
  102179:	67 65 20 74 61       	and    BYTE PTR gs:[si+0x61],dh
  10217e:	62 6c 65 73          	bound  ebp,QWORD PTR [ebp+eiz*2+0x73]
  102182:	3a 20                	cmp    ah,BYTE PTR [eax]
  102184:	25 78 00 49 64       	and    eax,0x64490078
  102189:	65 6e                	outs   dx,BYTE PTR gs:[esi]
  10218b:	74 69                	je     1021f6 <B_RODATA_POS+0x5fa>
  10218d:	74 79                	je     102208 <B_RODATA_POS+0x60c>
  10218f:	20 6d 61             	and    BYTE PTR [ebp+0x61],ch
  102192:	70 70                	jo     102204 <B_RODATA_POS+0x608>
  102194:	69 6e 67 20 6b 65 72 	imul   ebp,DWORD PTR [esi+0x67],0x72656b20
  10219b:	6e                   	outs   dx,BYTE PTR ds:[esi]
  10219c:	65 6c                	gs ins BYTE PTR es:[edi],dx
  10219e:	00 4d 61             	add    BYTE PTR [ebp+0x61],cl
  1021a1:	70 70                	jo     102213 <B_RODATA_POS+0x617>
  1021a3:	69 6e 67 20 56 47 41 	imul   ebp,DWORD PTR [esi+0x67],0x41475620
  1021aa:	20 74 65 78          	and    BYTE PTR [ebp+eiz*2+0x78],dh
  1021ae:	74 20                	je     1021d0 <B_RODATA_POS+0x5d4>
  1021b0:	6d                   	ins    DWORD PTR es:[edi],dx
  1021b1:	65 6d                	gs ins DWORD PTR es:[edi],dx
  1021b3:	6f                   	outs   dx,DWORD PTR ds:[esi]
  1021b4:	72 79                	jb     10222f <B_RODATA_POS+0x633>
  1021b6:	00 4d 61             	add    BYTE PTR [ebp+0x61],cl
  1021b9:	70 70                	jo     10222b <B_RODATA_POS+0x62f>
  1021bb:	69 6e 67 20 48 69 67 	imul   ebp,DWORD PTR [esi+0x67],0x67694820
  1021c2:	68 65 72 20 68       	push   0x68207265
  1021c7:	61                   	popa
  1021c8:	6c                   	ins    BYTE PTR es:[edi],dx
  1021c9:	66 20 6b 65          	data16 and BYTE PTR [ebx+0x65],ch
  1021cd:	72 6e                	jb     10223d <B_RODATA_POS+0x641>
  1021cf:	65 6c                	gs ins BYTE PTR es:[edi],dx
  1021d1:	00 4d 61             	add    BYTE PTR [ebp+0x61],cl
  1021d4:	70 70                	jo     102246 <B_RODATA_POS+0x64a>
  1021d6:	69 6e 67 20 61 6c 6c 	imul   ebp,DWORD PTR [esi+0x67],0x6c6c6120
  1021dd:	6f                   	outs   dx,DWORD PTR ds:[esi]
  1021de:	63 61 74             	arpl   WORD PTR [ecx+0x74],esp
  1021e1:	6f                   	outs   dx,DWORD PTR ds:[esi]
  1021e2:	72 20                	jb     102204 <B_RODATA_POS+0x608>
  1021e4:	6d                   	ins    DWORD PTR es:[edi],dx
  1021e5:	65 6d                	gs ins DWORD PTR es:[edi],dx
  1021e7:	6f                   	outs   dx,DWORD PTR ds:[esi]
  1021e8:	72 79                	jb     102263 <B_RODATA_POS+0x667>
  1021ea:	00 00                	add    BYTE PTR [eax],al
  1021ec:	61                   	popa
  1021ed:	6c                   	ins    BYTE PTR es:[edi],dx
  1021ee:	6c                   	ins    BYTE PTR es:[edi],dx
  1021ef:	6f                   	outs   dx,DWORD PTR ds:[esi]
  1021f0:	63 61 74             	arpl   WORD PTR [ecx+0x74],esp
  1021f3:	6f                   	outs   dx,DWORD PTR ds:[esi]
  1021f4:	72 20                	jb     102216 <B_RODATA_POS+0x61a>
  1021f6:	70 68                	jo     102260 <B_RODATA_POS+0x664>
  1021f8:	79 73                	jns    10226d <B_RODATA_POS+0x671>
  1021fa:	69 63 61 6c 20 61 64 	imul   esp,DWORD PTR [ebx+0x61],0x6461206c
  102201:	64 72 65             	fs jb  102269 <B_RODATA_POS+0x66d>
  102204:	73 73                	jae    102279 <_freelist_head+0x1>
  102206:	3a 20                	cmp    ah,BYTE PTR [eax]
  102208:	25 78 00 4d 61       	and    eax,0x614d0078
  10220d:	70 70                	jo     10227f <_freelist_head+0x7>
  10220f:	69 6e 67 20 70 61 67 	imul   ebp,DWORD PTR [esi+0x67],0x67617020
  102216:	65 20 74 61 62       	and    BYTE PTR gs:[ecx+eiz*2+0x62],dh
  10221b:	6c                   	ins    BYTE PTR es:[edi],dx
  10221c:	65 73 00             	gs jae 10221f <B_RODATA_POS+0x623>
  10221f:	4d                   	dec    ebp
  102220:	61                   	popa
  102221:	70 70                	jo     102293 <_freelist_head+0x1b>
  102223:	69 6e 67 20 70 61 67 	imul   ebp,DWORD PTR [esi+0x67],0x67617020
  10222a:	65 20 64 69 72       	and    BYTE PTR gs:[ecx+ebp*2+0x72],ah
  10222f:	65 63 74 6f 72       	arpl   WORD PTR gs:[edi+ebp*2+0x72],esi
  102234:	79 00                	jns    102236 <B_RODATA_POS+0x63a>
  102236:	66 72 65             	data16 jb 10229e <_freelist_head+0x26>
  102239:	65 6c                	gs ins BYTE PTR es:[edi],dx
  10223b:	69 73 74 20 65 6e 74 	imul   esi,DWORD PTR [ebx+0x74],0x746e6520
  102242:	72 79                	jb     1022bd <_freelist_head+0x45>
  102244:	20 61 74             	and    BYTE PTR [ecx+0x74],ah
  102247:	20 25 78 00 00 41    	and    BYTE PTR ds:0x41000078,ah
  10224d:	6c                   	ins    BYTE PTR es:[edi],dx
  10224e:	6c                   	ins    BYTE PTR es:[edi],dx
  10224f:	6f                   	outs   dx,DWORD PTR ds:[esi]
  102250:	63 61 74             	arpl   WORD PTR [ecx+0x74],esp
  102253:	69 6e 67 20 70 61 67 	imul   ebp,DWORD PTR [esi+0x67],0x67617020
  10225a:	65 20 66 72          	and    BYTE PTR gs:[esi+0x72],ah
  10225e:	6f                   	outs   dx,DWORD PTR ds:[esi]
  10225f:	6d                   	ins    DWORD PTR es:[edi],dx
  102260:	20 66 72             	and    BYTE PTR [esi+0x72],ah
  102263:	65 65 6c             	gs gs ins BYTE PTR es:[edi],dx
  102266:	69 73 74 20 65 6e 74 	imul   esi,DWORD PTR [ebx+0x74],0x746e6520
  10226d:	72 79                	jb     1022e8 <_freelist_head+0x70>
  10226f:	20 61 74             	and    BYTE PTR [ecx+0x74],ah
  102272:	20                   	.byte 0x20
  102273:	25                   	.byte 0x25
  102274:	78 00                	js     102276 <B_RODATA_POS+0x67a>

Disassembly of section .b_data:

00102278 <_freelist_head>:
  102278:	00 50 00             	add    BYTE PTR [eax+0x0],dl
  10227b:	c0                   	.byte 0xc0

Disassembly of section .text:

c0000000 <call_grub_module>:
c0000000:	55                   	push   ebp
c0000001:	89 e5                	mov    ebp,esp
c0000003:	83 ec 08             	sub    esp,0x8
c0000006:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
c000000a:	74 05                	je     c0000011 <call_grub_module+0x11>
c000000c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000000f:	ff d0                	call   eax
c0000011:	90                   	nop
c0000012:	c9                   	leave
c0000013:	c3                   	ret
c0000014:	66 90                	xchg   ax,ax
c0000016:	66 90                	xchg   ax,ax
c0000018:	66 90                	xchg   ax,ax
c000001a:	66 90                	xchg   ax,ax
c000001c:	66 90                	xchg   ax,ax
c000001e:	66 90                	xchg   ax,ax

c0000020 <GDT_load>:
c0000020:	55                   	push   ebp
c0000021:	89 e5                	mov    ebp,esp
c0000023:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000026:	0f 01 10             	lgdtd  [eax]
c0000029:	89 ec                	mov    esp,ebp
c000002b:	5d                   	pop    ebp
c000002c:	c3                   	ret

c000002d <GDT_Initialize>:
c000002d:	55                   	push   ebp
c000002e:	89 e5                	mov    ebp,esp
c0000030:	83 ec 18             	sub    esp,0x18
c0000033:	66 c7 05 40 3f 00 c0 	mov    WORD PTR ds:0xc0003f40,0x0
c000003a:	00 00 
c000003c:	66 c7 05 42 3f 00 c0 	mov    WORD PTR ds:0xc0003f42,0x0
c0000043:	00 00 
c0000045:	c6 05 44 3f 00 c0 00 	mov    BYTE PTR ds:0xc0003f44,0x0
c000004c:	c6 05 45 3f 00 c0 00 	mov    BYTE PTR ds:0xc0003f45,0x0
c0000053:	c6 05 46 3f 00 c0 00 	mov    BYTE PTR ds:0xc0003f46,0x0
c000005a:	c6 05 47 3f 00 c0 00 	mov    BYTE PTR ds:0xc0003f47,0x0
c0000061:	66 c7 05 48 3f 00 c0 	mov    WORD PTR ds:0xc0003f48,0xffff
c0000068:	ff ff 
c000006a:	66 c7 05 4a 3f 00 c0 	mov    WORD PTR ds:0xc0003f4a,0x0
c0000071:	00 00 
c0000073:	c6 05 4c 3f 00 c0 00 	mov    BYTE PTR ds:0xc0003f4c,0x0
c000007a:	c6 05 4d 3f 00 c0 9a 	mov    BYTE PTR ds:0xc0003f4d,0x9a
c0000081:	c6 05 4e 3f 00 c0 cf 	mov    BYTE PTR ds:0xc0003f4e,0xcf
c0000088:	c6 05 4f 3f 00 c0 00 	mov    BYTE PTR ds:0xc0003f4f,0x0
c000008f:	66 c7 05 50 3f 00 c0 	mov    WORD PTR ds:0xc0003f50,0xffff
c0000096:	ff ff 
c0000098:	66 c7 05 52 3f 00 c0 	mov    WORD PTR ds:0xc0003f52,0x0
c000009f:	00 00 
c00000a1:	c6 05 54 3f 00 c0 00 	mov    BYTE PTR ds:0xc0003f54,0x0
c00000a8:	c6 05 55 3f 00 c0 92 	mov    BYTE PTR ds:0xc0003f55,0x92
c00000af:	c6 05 56 3f 00 c0 cf 	mov    BYTE PTR ds:0xc0003f56,0xcf
c00000b6:	c6 05 57 3f 00 c0 00 	mov    BYTE PTR ds:0xc0003f57,0x0
c00000bd:	66 c7 45 f2 17 00    	mov    WORD PTR [ebp-0xe],0x17
c00000c3:	b8 40 3f 00 c0       	mov    eax,0xc0003f40
c00000c8:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c00000cb:	83 ec 0c             	sub    esp,0xc
c00000ce:	8d 45 f2             	lea    eax,[ebp-0xe]
c00000d1:	50                   	push   eax
c00000d2:	e8 49 ff ff ff       	call   c0000020 <GDT_load>
c00000d7:	83 c4 10             	add    esp,0x10
c00000da:	66 b8 10 00          	mov    ax,0x10
c00000de:	8e d8                	mov    ds,eax
c00000e0:	8e c0                	mov    es,eax
c00000e2:	8e e0                	mov    fs,eax
c00000e4:	8e e8                	mov    gs,eax
c00000e6:	8e d0                	mov    ss,eax
c00000e8:	ea ef 00 00 c0 08 00 	jmp    0x8:0xc00000ef

c00000ef <.1>:
c00000ef:	90                   	nop
c00000f0:	c9                   	leave
c00000f1:	c3                   	ret
c00000f2:	66 90                	xchg   ax,ax
c00000f4:	66 90                	xchg   ax,ax
c00000f6:	66 90                	xchg   ax,ax
c00000f8:	66 90                	xchg   ax,ax
c00000fa:	66 90                	xchg   ax,ax
c00000fc:	66 90                	xchg   ax,ax
c00000fe:	66 90                	xchg   ax,ax

c0000100 <IDT_load>:
c0000100:	8b 44 24 04          	mov    eax,DWORD PTR [esp+0x4]
c0000104:	0f 01 18             	lidtd  [eax]
c0000107:	c3                   	ret

c0000108 <IDT_SetGate>:
c0000108:	55                   	push   ebp
c0000109:	89 e5                	mov    ebp,esp
c000010b:	83 ec 08             	sub    esp,0x8
c000010e:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
c0000111:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
c0000114:	66 89 55 fc          	mov    WORD PTR [ebp-0x4],dx
c0000118:	88 45 f8             	mov    BYTE PTR [ebp-0x8],al
c000011b:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c000011e:	89 c2                	mov    edx,eax
c0000120:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000123:	66 89 14 c5 60 3f 00 	mov    WORD PTR [eax*8-0x3fffc0a0],dx
c000012a:	c0 
c000012b:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c000012e:	c1 e8 10             	shr    eax,0x10
c0000131:	89 c2                	mov    edx,eax
c0000133:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000136:	66 89 14 c5 66 3f 00 	mov    WORD PTR [eax*8-0x3fffc09a],dx
c000013d:	c0 
c000013e:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000141:	0f b7 55 fc          	movzx  edx,WORD PTR [ebp-0x4]
c0000145:	66 89 14 c5 62 3f 00 	mov    WORD PTR [eax*8-0x3fffc09e],dx
c000014c:	c0 
c000014d:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000150:	c6 04 c5 64 3f 00 c0 	mov    BYTE PTR [eax*8-0x3fffc09c],0x0
c0000157:	00 
c0000158:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000015b:	0f b6 55 f8          	movzx  edx,BYTE PTR [ebp-0x8]
c000015f:	88 14 c5 65 3f 00 c0 	mov    BYTE PTR [eax*8-0x3fffc09b],dl
c0000166:	90                   	nop
c0000167:	c9                   	leave
c0000168:	c3                   	ret

c0000169 <IDT_EnableGate>:
c0000169:	55                   	push   ebp
c000016a:	89 e5                	mov    ebp,esp
c000016c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000016f:	0f b6 04 c5 65 3f 00 	movzx  eax,BYTE PTR [eax*8-0x3fffc09b]
c0000176:	c0 
c0000177:	83 c8 80             	or     eax,0xffffff80
c000017a:	89 c2                	mov    edx,eax
c000017c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000017f:	88 14 c5 65 3f 00 c0 	mov    BYTE PTR [eax*8-0x3fffc09b],dl
c0000186:	90                   	nop
c0000187:	5d                   	pop    ebp
c0000188:	c3                   	ret

c0000189 <IDT_DisableGate>:
c0000189:	55                   	push   ebp
c000018a:	89 e5                	mov    ebp,esp
c000018c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000018f:	0f b6 04 c5 65 3f 00 	movzx  eax,BYTE PTR [eax*8-0x3fffc09b]
c0000196:	c0 
c0000197:	83 e0 7f             	and    eax,0x7f
c000019a:	89 c2                	mov    edx,eax
c000019c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000019f:	88 14 c5 65 3f 00 c0 	mov    BYTE PTR [eax*8-0x3fffc09b],dl
c00001a6:	90                   	nop
c00001a7:	5d                   	pop    ebp
c00001a8:	c3                   	ret

c00001a9 <IDT_Initialize>:
c00001a9:	55                   	push   ebp
c00001aa:	89 e5                	mov    ebp,esp
c00001ac:	83 ec 18             	sub    esp,0x18
c00001af:	83 ec 08             	sub    esp,0x8
c00001b2:	6a 11                	push   0x11
c00001b4:	6a 20                	push   0x20
c00001b6:	e8 c3 13 00 00       	call   c000157e <outb>
c00001bb:	83 c4 10             	add    esp,0x10
c00001be:	e8 1a 14 00 00       	call   c00015dd <io_wait>
c00001c3:	83 ec 08             	sub    esp,0x8
c00001c6:	6a 11                	push   0x11
c00001c8:	68 a0 00 00 00       	push   0xa0
c00001cd:	e8 ac 13 00 00       	call   c000157e <outb>
c00001d2:	83 c4 10             	add    esp,0x10
c00001d5:	e8 03 14 00 00       	call   c00015dd <io_wait>
c00001da:	83 ec 08             	sub    esp,0x8
c00001dd:	6a 20                	push   0x20
c00001df:	6a 21                	push   0x21
c00001e1:	e8 98 13 00 00       	call   c000157e <outb>
c00001e6:	83 c4 10             	add    esp,0x10
c00001e9:	e8 ef 13 00 00       	call   c00015dd <io_wait>
c00001ee:	83 ec 08             	sub    esp,0x8
c00001f1:	6a 28                	push   0x28
c00001f3:	68 a1 00 00 00       	push   0xa1
c00001f8:	e8 81 13 00 00       	call   c000157e <outb>
c00001fd:	83 c4 10             	add    esp,0x10
c0000200:	e8 d8 13 00 00       	call   c00015dd <io_wait>
c0000205:	83 ec 08             	sub    esp,0x8
c0000208:	6a 01                	push   0x1
c000020a:	6a 21                	push   0x21
c000020c:	e8 6d 13 00 00       	call   c000157e <outb>
c0000211:	83 c4 10             	add    esp,0x10
c0000214:	e8 c4 13 00 00       	call   c00015dd <io_wait>
c0000219:	83 ec 08             	sub    esp,0x8
c000021c:	6a 01                	push   0x1
c000021e:	68 a1 00 00 00       	push   0xa1
c0000223:	e8 56 13 00 00       	call   c000157e <outb>
c0000228:	83 c4 10             	add    esp,0x10
c000022b:	e8 ad 13 00 00       	call   c00015dd <io_wait>
c0000230:	66 c7 05 60 47 00 c0 	mov    WORD PTR ds:0xc0004760,0x7ff
c0000237:	ff 07 
c0000239:	c7 05 62 47 00 c0 60 	mov    DWORD PTR ds:0xc0004762,0xc0003f60
c0000240:	3f 00 c0 
c0000243:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
c000024a:	eb 21                	jmp    c000026d <IDT_Initialize+0xc4>
c000024c:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000024f:	8b 04 85 20 3b 00 c0 	mov    eax,DWORD PTR [eax*4-0x3fffc4e0]
c0000256:	68 8e 00 00 00       	push   0x8e
c000025b:	6a 08                	push   0x8
c000025d:	50                   	push   eax
c000025e:	ff 75 f4             	push   DWORD PTR [ebp-0xc]
c0000261:	e8 a2 fe ff ff       	call   c0000108 <IDT_SetGate>
c0000266:	83 c4 10             	add    esp,0x10
c0000269:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
c000026d:	81 7d f4 ff 00 00 00 	cmp    DWORD PTR [ebp-0xc],0xff
c0000274:	7e d6                	jle    c000024c <IDT_Initialize+0xa3>
c0000276:	e8 d1 08 00 00       	call   c0000b4c <int_init_call_hook_array>
c000027b:	83 ec 08             	sub    esp,0x8
c000027e:	6a 00                	push   0x0
c0000280:	6a 21                	push   0x21
c0000282:	e8 f7 12 00 00       	call   c000157e <outb>
c0000287:	83 c4 10             	add    esp,0x10
c000028a:	83 ec 08             	sub    esp,0x8
c000028d:	6a 00                	push   0x0
c000028f:	68 a1 00 00 00       	push   0xa1
c0000294:	e8 e5 12 00 00       	call   c000157e <outb>
c0000299:	83 c4 10             	add    esp,0x10
c000029c:	b8 60 47 00 c0       	mov    eax,0xc0004760
c00002a1:	83 ec 0c             	sub    esp,0xc
c00002a4:	50                   	push   eax
c00002a5:	e8 56 fe ff ff       	call   c0000100 <IDT_load>
c00002aa:	83 c4 10             	add    esp,0x10
c00002ad:	90                   	nop
c00002ae:	c9                   	leave
c00002af:	c3                   	ret

c00002b0 <common_exception_handler>:
c00002b0:	60                   	pusha
c00002b1:	54                   	push   esp
c00002b2:	e8 60 09 00 00       	call   c0000c17 <int_err_handle_internal>
c00002b7:	83 c4 04             	add    esp,0x4
c00002ba:	5f                   	pop    edi
c00002bb:	5e                   	pop    esi
c00002bc:	5d                   	pop    ebp
c00002bd:	5c                   	pop    esp
c00002be:	5b                   	pop    ebx
c00002bf:	5a                   	pop    edx
c00002c0:	59                   	pop    ecx
c00002c1:	58                   	pop    eax
c00002c2:	83 c4 08             	add    esp,0x8
c00002c5:	cf                   	iret

c00002c6 <common_int_handle_internal>:
c00002c6:	60                   	pusha
c00002c7:	54                   	push   esp
c00002c8:	e8 ca 08 00 00       	call   c0000b97 <int_handle_internal>
c00002cd:	83 c4 04             	add    esp,0x4
c00002d0:	85 c0                	test   eax,eax
c00002d2:	74 02                	je     c00002d6 <common_int_handle_internal.int_handle_end_no_switch>
c00002d4:	89 c4                	mov    esp,eax

c00002d6 <common_int_handle_internal.int_handle_end_no_switch>:
c00002d6:	61                   	popa
c00002d7:	83 c4 08             	add    esp,0x8
c00002da:	cf                   	iret

c00002db <interrupt_handler_0>:
c00002db:	6a 00                	push   0x0
c00002dd:	eb d1                	jmp    c00002b0 <common_exception_handler>

c00002df <interrupt_handler_1>:
c00002df:	6a 01                	push   0x1
c00002e1:	eb cd                	jmp    c00002b0 <common_exception_handler>

c00002e3 <interrupt_handler_2>:
c00002e3:	6a 02                	push   0x2
c00002e5:	eb c9                	jmp    c00002b0 <common_exception_handler>

c00002e7 <interrupt_handler_3>:
c00002e7:	6a 03                	push   0x3
c00002e9:	eb c5                	jmp    c00002b0 <common_exception_handler>

c00002eb <interrupt_handler_4>:
c00002eb:	6a 04                	push   0x4
c00002ed:	eb c1                	jmp    c00002b0 <common_exception_handler>

c00002ef <interrupt_handler_5>:
c00002ef:	6a 05                	push   0x5
c00002f1:	eb bd                	jmp    c00002b0 <common_exception_handler>

c00002f3 <interrupt_handler_6>:
c00002f3:	6a 06                	push   0x6
c00002f5:	eb b9                	jmp    c00002b0 <common_exception_handler>

c00002f7 <interrupt_handler_7>:
c00002f7:	6a 07                	push   0x7
c00002f9:	eb b5                	jmp    c00002b0 <common_exception_handler>

c00002fb <interrupt_handler_8>:
c00002fb:	6a 08                	push   0x8
c00002fd:	eb b1                	jmp    c00002b0 <common_exception_handler>

c00002ff <interrupt_handler_9>:
c00002ff:	6a 09                	push   0x9
c0000301:	eb ad                	jmp    c00002b0 <common_exception_handler>

c0000303 <interrupt_handler_10>:
c0000303:	6a 0a                	push   0xa
c0000305:	eb a9                	jmp    c00002b0 <common_exception_handler>

c0000307 <interrupt_handler_11>:
c0000307:	6a 0b                	push   0xb
c0000309:	eb a5                	jmp    c00002b0 <common_exception_handler>

c000030b <interrupt_handler_12>:
c000030b:	6a 0c                	push   0xc
c000030d:	eb a1                	jmp    c00002b0 <common_exception_handler>

c000030f <interrupt_handler_13>:
c000030f:	6a 0d                	push   0xd
c0000311:	eb 9d                	jmp    c00002b0 <common_exception_handler>

c0000313 <interrupt_handler_14>:
c0000313:	6a 0e                	push   0xe
c0000315:	eb 99                	jmp    c00002b0 <common_exception_handler>

c0000317 <interrupt_handler_15>:
c0000317:	6a 0f                	push   0xf
c0000319:	eb 95                	jmp    c00002b0 <common_exception_handler>

c000031b <interrupt_handler_16>:
c000031b:	6a 10                	push   0x10
c000031d:	eb 91                	jmp    c00002b0 <common_exception_handler>

c000031f <interrupt_handler_17>:
c000031f:	6a 11                	push   0x11
c0000321:	eb 8d                	jmp    c00002b0 <common_exception_handler>

c0000323 <interrupt_handler_18>:
c0000323:	6a 12                	push   0x12
c0000325:	eb 89                	jmp    c00002b0 <common_exception_handler>

c0000327 <interrupt_handler_19>:
c0000327:	6a 13                	push   0x13
c0000329:	eb 85                	jmp    c00002b0 <common_exception_handler>

c000032b <interrupt_handler_20>:
c000032b:	6a 14                	push   0x14
c000032d:	eb 81                	jmp    c00002b0 <common_exception_handler>

c000032f <interrupt_handler_21>:
c000032f:	6a 15                	push   0x15
c0000331:	e9 7a ff ff ff       	jmp    c00002b0 <common_exception_handler>

c0000336 <interrupt_handler_22>:
c0000336:	6a 16                	push   0x16
c0000338:	e9 73 ff ff ff       	jmp    c00002b0 <common_exception_handler>

c000033d <interrupt_handler_23>:
c000033d:	6a 17                	push   0x17
c000033f:	e9 6c ff ff ff       	jmp    c00002b0 <common_exception_handler>

c0000344 <interrupt_handler_24>:
c0000344:	6a 18                	push   0x18
c0000346:	e9 65 ff ff ff       	jmp    c00002b0 <common_exception_handler>

c000034b <interrupt_handler_25>:
c000034b:	6a 19                	push   0x19
c000034d:	e9 5e ff ff ff       	jmp    c00002b0 <common_exception_handler>

c0000352 <interrupt_handler_26>:
c0000352:	6a 1a                	push   0x1a
c0000354:	e9 57 ff ff ff       	jmp    c00002b0 <common_exception_handler>

c0000359 <interrupt_handler_27>:
c0000359:	6a 1b                	push   0x1b
c000035b:	e9 50 ff ff ff       	jmp    c00002b0 <common_exception_handler>

c0000360 <interrupt_handler_28>:
c0000360:	6a 1c                	push   0x1c
c0000362:	e9 49 ff ff ff       	jmp    c00002b0 <common_exception_handler>

c0000367 <interrupt_handler_29>:
c0000367:	6a 1d                	push   0x1d
c0000369:	e9 42 ff ff ff       	jmp    c00002b0 <common_exception_handler>

c000036e <interrupt_handler_30>:
c000036e:	6a 1e                	push   0x1e
c0000370:	e9 3b ff ff ff       	jmp    c00002b0 <common_exception_handler>

c0000375 <interrupt_handler_31>:
c0000375:	6a 1f                	push   0x1f
c0000377:	e9 34 ff ff ff       	jmp    c00002b0 <common_exception_handler>

c000037c <interrupt_handler_32>:
c000037c:	6a 00                	push   0x0
c000037e:	6a 20                	push   0x20
c0000380:	e9 41 ff ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000385 <interrupt_handler_33>:
c0000385:	6a 00                	push   0x0
c0000387:	6a 21                	push   0x21
c0000389:	e9 38 ff ff ff       	jmp    c00002c6 <common_int_handle_internal>

c000038e <interrupt_handler_34>:
c000038e:	6a 00                	push   0x0
c0000390:	6a 22                	push   0x22
c0000392:	e9 2f ff ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000397 <interrupt_handler_35>:
c0000397:	6a 00                	push   0x0
c0000399:	6a 23                	push   0x23
c000039b:	e9 26 ff ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003a0 <interrupt_handler_36>:
c00003a0:	6a 00                	push   0x0
c00003a2:	6a 24                	push   0x24
c00003a4:	e9 1d ff ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003a9 <interrupt_handler_37>:
c00003a9:	6a 00                	push   0x0
c00003ab:	6a 25                	push   0x25
c00003ad:	e9 14 ff ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003b2 <interrupt_handler_38>:
c00003b2:	6a 00                	push   0x0
c00003b4:	6a 26                	push   0x26
c00003b6:	e9 0b ff ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003bb <interrupt_handler_39>:
c00003bb:	6a 00                	push   0x0
c00003bd:	6a 27                	push   0x27
c00003bf:	e9 02 ff ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003c4 <interrupt_handler_40>:
c00003c4:	6a 00                	push   0x0
c00003c6:	6a 28                	push   0x28
c00003c8:	e9 f9 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003cd <interrupt_handler_41>:
c00003cd:	6a 00                	push   0x0
c00003cf:	6a 29                	push   0x29
c00003d1:	e9 f0 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003d6 <interrupt_handler_42>:
c00003d6:	6a 00                	push   0x0
c00003d8:	6a 2a                	push   0x2a
c00003da:	e9 e7 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003df <interrupt_handler_43>:
c00003df:	6a 00                	push   0x0
c00003e1:	6a 2b                	push   0x2b
c00003e3:	e9 de fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003e8 <interrupt_handler_44>:
c00003e8:	6a 00                	push   0x0
c00003ea:	6a 2c                	push   0x2c
c00003ec:	e9 d5 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003f1 <interrupt_handler_45>:
c00003f1:	6a 00                	push   0x0
c00003f3:	6a 2d                	push   0x2d
c00003f5:	e9 cc fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c00003fa <interrupt_handler_46>:
c00003fa:	6a 00                	push   0x0
c00003fc:	6a 2e                	push   0x2e
c00003fe:	e9 c3 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000403 <interrupt_handler_47>:
c0000403:	6a 00                	push   0x0
c0000405:	6a 2f                	push   0x2f
c0000407:	e9 ba fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c000040c <interrupt_handler_48>:
c000040c:	6a 00                	push   0x0
c000040e:	6a 30                	push   0x30
c0000410:	e9 b1 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000415 <interrupt_handler_49>:
c0000415:	6a 00                	push   0x0
c0000417:	6a 31                	push   0x31
c0000419:	e9 a8 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c000041e <interrupt_handler_50>:
c000041e:	6a 00                	push   0x0
c0000420:	6a 32                	push   0x32
c0000422:	e9 9f fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000427 <interrupt_handler_51>:
c0000427:	6a 00                	push   0x0
c0000429:	6a 33                	push   0x33
c000042b:	e9 96 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000430 <interrupt_handler_52>:
c0000430:	6a 00                	push   0x0
c0000432:	6a 34                	push   0x34
c0000434:	e9 8d fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000439 <interrupt_handler_53>:
c0000439:	6a 00                	push   0x0
c000043b:	6a 35                	push   0x35
c000043d:	e9 84 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000442 <interrupt_handler_54>:
c0000442:	6a 36                	push   0x36
c0000444:	e9 67 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c0000449 <interrupt_handler_55>:
c0000449:	6a 37                	push   0x37
c000044b:	e9 60 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c0000450 <interrupt_handler_56>:
c0000450:	6a 38                	push   0x38
c0000452:	e9 59 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c0000457 <interrupt_handler_57>:
c0000457:	6a 39                	push   0x39
c0000459:	e9 52 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c000045e <interrupt_handler_58>:
c000045e:	6a 3a                	push   0x3a
c0000460:	e9 4b fe ff ff       	jmp    c00002b0 <common_exception_handler>

c0000465 <interrupt_handler_59>:
c0000465:	6a 3b                	push   0x3b
c0000467:	e9 44 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c000046c <interrupt_handler_60>:
c000046c:	6a 3c                	push   0x3c
c000046e:	e9 3d fe ff ff       	jmp    c00002b0 <common_exception_handler>

c0000473 <interrupt_handler_61>:
c0000473:	6a 3d                	push   0x3d
c0000475:	e9 36 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c000047a <interrupt_handler_62>:
c000047a:	6a 3e                	push   0x3e
c000047c:	e9 2f fe ff ff       	jmp    c00002b0 <common_exception_handler>

c0000481 <interrupt_handler_63>:
c0000481:	6a 3f                	push   0x3f
c0000483:	e9 28 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c0000488 <interrupt_handler_64>:
c0000488:	6a 00                	push   0x0
c000048a:	6a 40                	push   0x40
c000048c:	e9 35 fe ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000491 <interrupt_handler_65>:
c0000491:	6a 41                	push   0x41
c0000493:	e9 18 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c0000498 <interrupt_handler_66>:
c0000498:	6a 42                	push   0x42
c000049a:	e9 11 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c000049f <interrupt_handler_67>:
c000049f:	6a 43                	push   0x43
c00004a1:	e9 0a fe ff ff       	jmp    c00002b0 <common_exception_handler>

c00004a6 <interrupt_handler_68>:
c00004a6:	6a 44                	push   0x44
c00004a8:	e9 03 fe ff ff       	jmp    c00002b0 <common_exception_handler>

c00004ad <interrupt_handler_69>:
c00004ad:	6a 45                	push   0x45
c00004af:	e9 fc fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004b4 <interrupt_handler_70>:
c00004b4:	6a 46                	push   0x46
c00004b6:	e9 f5 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004bb <interrupt_handler_71>:
c00004bb:	6a 47                	push   0x47
c00004bd:	e9 ee fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004c2 <interrupt_handler_72>:
c00004c2:	6a 48                	push   0x48
c00004c4:	e9 e7 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004c9 <interrupt_handler_73>:
c00004c9:	6a 49                	push   0x49
c00004cb:	e9 e0 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004d0 <interrupt_handler_74>:
c00004d0:	6a 4a                	push   0x4a
c00004d2:	e9 d9 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004d7 <interrupt_handler_75>:
c00004d7:	6a 4b                	push   0x4b
c00004d9:	e9 d2 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004de <interrupt_handler_76>:
c00004de:	6a 4c                	push   0x4c
c00004e0:	e9 cb fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004e5 <interrupt_handler_77>:
c00004e5:	6a 4d                	push   0x4d
c00004e7:	e9 c4 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004ec <interrupt_handler_78>:
c00004ec:	6a 4e                	push   0x4e
c00004ee:	e9 bd fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004f3 <interrupt_handler_79>:
c00004f3:	6a 4f                	push   0x4f
c00004f5:	e9 b6 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00004fa <interrupt_handler_80>:
c00004fa:	6a 50                	push   0x50
c00004fc:	e9 af fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000501 <interrupt_handler_81>:
c0000501:	6a 51                	push   0x51
c0000503:	e9 a8 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000508 <interrupt_handler_82>:
c0000508:	6a 52                	push   0x52
c000050a:	e9 a1 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c000050f <interrupt_handler_83>:
c000050f:	6a 53                	push   0x53
c0000511:	e9 9a fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000516 <interrupt_handler_84>:
c0000516:	6a 54                	push   0x54
c0000518:	e9 93 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c000051d <interrupt_handler_85>:
c000051d:	6a 55                	push   0x55
c000051f:	e9 8c fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000524 <interrupt_handler_86>:
c0000524:	6a 56                	push   0x56
c0000526:	e9 85 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c000052b <interrupt_handler_87>:
c000052b:	6a 57                	push   0x57
c000052d:	e9 7e fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000532 <interrupt_handler_88>:
c0000532:	6a 58                	push   0x58
c0000534:	e9 77 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000539 <interrupt_handler_89>:
c0000539:	6a 59                	push   0x59
c000053b:	e9 70 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000540 <interrupt_handler_90>:
c0000540:	6a 5a                	push   0x5a
c0000542:	e9 69 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000547 <interrupt_handler_91>:
c0000547:	6a 5b                	push   0x5b
c0000549:	e9 62 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c000054e <interrupt_handler_92>:
c000054e:	6a 5c                	push   0x5c
c0000550:	e9 5b fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000555 <interrupt_handler_93>:
c0000555:	6a 5d                	push   0x5d
c0000557:	e9 54 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c000055c <interrupt_handler_94>:
c000055c:	6a 5e                	push   0x5e
c000055e:	e9 4d fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000563 <interrupt_handler_95>:
c0000563:	6a 5f                	push   0x5f
c0000565:	e9 46 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c000056a <interrupt_handler_96>:
c000056a:	6a 60                	push   0x60
c000056c:	e9 3f fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000571 <interrupt_handler_97>:
c0000571:	6a 61                	push   0x61
c0000573:	e9 38 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000578 <interrupt_handler_98>:
c0000578:	6a 62                	push   0x62
c000057a:	e9 31 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c000057f <interrupt_handler_99>:
c000057f:	6a 63                	push   0x63
c0000581:	e9 2a fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000586 <interrupt_handler_100>:
c0000586:	6a 64                	push   0x64
c0000588:	e9 23 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c000058d <interrupt_handler_101>:
c000058d:	6a 65                	push   0x65
c000058f:	e9 1c fd ff ff       	jmp    c00002b0 <common_exception_handler>

c0000594 <interrupt_handler_102>:
c0000594:	6a 66                	push   0x66
c0000596:	e9 15 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c000059b <interrupt_handler_103>:
c000059b:	6a 67                	push   0x67
c000059d:	e9 0e fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00005a2 <interrupt_handler_104>:
c00005a2:	6a 68                	push   0x68
c00005a4:	e9 07 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00005a9 <interrupt_handler_105>:
c00005a9:	6a 69                	push   0x69
c00005ab:	e9 00 fd ff ff       	jmp    c00002b0 <common_exception_handler>

c00005b0 <interrupt_handler_106>:
c00005b0:	6a 6a                	push   0x6a
c00005b2:	e9 f9 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005b7 <interrupt_handler_107>:
c00005b7:	6a 6b                	push   0x6b
c00005b9:	e9 f2 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005be <interrupt_handler_108>:
c00005be:	6a 6c                	push   0x6c
c00005c0:	e9 eb fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005c5 <interrupt_handler_109>:
c00005c5:	6a 6d                	push   0x6d
c00005c7:	e9 e4 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005cc <interrupt_handler_110>:
c00005cc:	6a 6e                	push   0x6e
c00005ce:	e9 dd fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005d3 <interrupt_handler_111>:
c00005d3:	6a 6f                	push   0x6f
c00005d5:	e9 d6 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005da <interrupt_handler_112>:
c00005da:	6a 70                	push   0x70
c00005dc:	e9 cf fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005e1 <interrupt_handler_113>:
c00005e1:	6a 71                	push   0x71
c00005e3:	e9 c8 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005e8 <interrupt_handler_114>:
c00005e8:	6a 72                	push   0x72
c00005ea:	e9 c1 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005ef <interrupt_handler_115>:
c00005ef:	6a 73                	push   0x73
c00005f1:	e9 ba fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005f6 <interrupt_handler_116>:
c00005f6:	6a 74                	push   0x74
c00005f8:	e9 b3 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00005fd <interrupt_handler_117>:
c00005fd:	6a 75                	push   0x75
c00005ff:	e9 ac fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000604 <interrupt_handler_118>:
c0000604:	6a 76                	push   0x76
c0000606:	e9 a5 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c000060b <interrupt_handler_119>:
c000060b:	6a 77                	push   0x77
c000060d:	e9 9e fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000612 <interrupt_handler_120>:
c0000612:	6a 78                	push   0x78
c0000614:	e9 97 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000619 <interrupt_handler_121>:
c0000619:	6a 79                	push   0x79
c000061b:	e9 90 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000620 <interrupt_handler_122>:
c0000620:	6a 7a                	push   0x7a
c0000622:	e9 89 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000627 <interrupt_handler_123>:
c0000627:	6a 7b                	push   0x7b
c0000629:	e9 82 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c000062e <interrupt_handler_124>:
c000062e:	6a 7c                	push   0x7c
c0000630:	e9 7b fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000635 <interrupt_handler_125>:
c0000635:	6a 7d                	push   0x7d
c0000637:	e9 74 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c000063c <interrupt_handler_126>:
c000063c:	6a 7e                	push   0x7e
c000063e:	e9 6d fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000643 <interrupt_handler_127>:
c0000643:	6a 7f                	push   0x7f
c0000645:	e9 66 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c000064a <interrupt_handler_128>:
c000064a:	68 80 00 00 00       	push   0x80
c000064f:	e9 5c fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000654 <interrupt_handler_129>:
c0000654:	68 81 00 00 00       	push   0x81
c0000659:	e9 52 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c000065e <interrupt_handler_130>:
c000065e:	68 82 00 00 00       	push   0x82
c0000663:	e9 48 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000668 <interrupt_handler_131>:
c0000668:	68 83 00 00 00       	push   0x83
c000066d:	e9 3e fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000672 <interrupt_handler_132>:
c0000672:	68 84 00 00 00       	push   0x84
c0000677:	e9 34 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c000067c <interrupt_handler_133>:
c000067c:	68 85 00 00 00       	push   0x85
c0000681:	e9 2a fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000686 <interrupt_handler_134>:
c0000686:	68 86 00 00 00       	push   0x86
c000068b:	e9 20 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c0000690 <interrupt_handler_135>:
c0000690:	68 87 00 00 00       	push   0x87
c0000695:	e9 16 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c000069a <interrupt_handler_136>:
c000069a:	68 88 00 00 00       	push   0x88
c000069f:	e9 0c fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00006a4 <interrupt_handler_137>:
c00006a4:	68 89 00 00 00       	push   0x89
c00006a9:	e9 02 fc ff ff       	jmp    c00002b0 <common_exception_handler>

c00006ae <interrupt_handler_138>:
c00006ae:	68 8a 00 00 00       	push   0x8a
c00006b3:	e9 f8 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c00006b8 <interrupt_handler_139>:
c00006b8:	68 8b 00 00 00       	push   0x8b
c00006bd:	e9 ee fb ff ff       	jmp    c00002b0 <common_exception_handler>

c00006c2 <interrupt_handler_140>:
c00006c2:	68 8c 00 00 00       	push   0x8c
c00006c7:	e9 e4 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c00006cc <interrupt_handler_141>:
c00006cc:	68 8d 00 00 00       	push   0x8d
c00006d1:	e9 da fb ff ff       	jmp    c00002b0 <common_exception_handler>

c00006d6 <interrupt_handler_142>:
c00006d6:	68 8e 00 00 00       	push   0x8e
c00006db:	e9 d0 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c00006e0 <interrupt_handler_143>:
c00006e0:	68 8f 00 00 00       	push   0x8f
c00006e5:	e9 c6 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c00006ea <interrupt_handler_144>:
c00006ea:	68 90 00 00 00       	push   0x90
c00006ef:	e9 bc fb ff ff       	jmp    c00002b0 <common_exception_handler>

c00006f4 <interrupt_handler_145>:
c00006f4:	68 91 00 00 00       	push   0x91
c00006f9:	e9 b2 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c00006fe <interrupt_handler_146>:
c00006fe:	68 92 00 00 00       	push   0x92
c0000703:	e9 a8 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000708 <interrupt_handler_147>:
c0000708:	68 93 00 00 00       	push   0x93
c000070d:	e9 9e fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000712 <interrupt_handler_148>:
c0000712:	68 94 00 00 00       	push   0x94
c0000717:	e9 94 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c000071c <interrupt_handler_149>:
c000071c:	68 95 00 00 00       	push   0x95
c0000721:	e9 8a fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000726 <interrupt_handler_150>:
c0000726:	68 96 00 00 00       	push   0x96
c000072b:	e9 80 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000730 <interrupt_handler_151>:
c0000730:	68 97 00 00 00       	push   0x97
c0000735:	e9 76 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c000073a <interrupt_handler_152>:
c000073a:	68 98 00 00 00       	push   0x98
c000073f:	e9 6c fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000744 <interrupt_handler_153>:
c0000744:	68 99 00 00 00       	push   0x99
c0000749:	e9 62 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c000074e <interrupt_handler_154>:
c000074e:	68 9a 00 00 00       	push   0x9a
c0000753:	e9 58 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000758 <interrupt_handler_155>:
c0000758:	68 9b 00 00 00       	push   0x9b
c000075d:	e9 4e fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000762 <interrupt_handler_156>:
c0000762:	68 9c 00 00 00       	push   0x9c
c0000767:	e9 44 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c000076c <interrupt_handler_157>:
c000076c:	68 9d 00 00 00       	push   0x9d
c0000771:	e9 3a fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000776 <interrupt_handler_158>:
c0000776:	68 9e 00 00 00       	push   0x9e
c000077b:	e9 30 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000780 <interrupt_handler_159>:
c0000780:	68 9f 00 00 00       	push   0x9f
c0000785:	e9 26 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c000078a <interrupt_handler_160>:
c000078a:	68 a0 00 00 00       	push   0xa0
c000078f:	e9 1c fb ff ff       	jmp    c00002b0 <common_exception_handler>

c0000794 <interrupt_handler_161>:
c0000794:	68 a1 00 00 00       	push   0xa1
c0000799:	e9 12 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c000079e <interrupt_handler_162>:
c000079e:	68 a2 00 00 00       	push   0xa2
c00007a3:	e9 08 fb ff ff       	jmp    c00002b0 <common_exception_handler>

c00007a8 <interrupt_handler_163>:
c00007a8:	68 a3 00 00 00       	push   0xa3
c00007ad:	e9 fe fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00007b2 <interrupt_handler_164>:
c00007b2:	68 a4 00 00 00       	push   0xa4
c00007b7:	e9 f4 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00007bc <interrupt_handler_165>:
c00007bc:	68 a5 00 00 00       	push   0xa5
c00007c1:	e9 ea fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00007c6 <interrupt_handler_166>:
c00007c6:	68 a6 00 00 00       	push   0xa6
c00007cb:	e9 e0 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00007d0 <interrupt_handler_167>:
c00007d0:	68 a7 00 00 00       	push   0xa7
c00007d5:	e9 d6 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00007da <interrupt_handler_168>:
c00007da:	68 a8 00 00 00       	push   0xa8
c00007df:	e9 cc fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00007e4 <interrupt_handler_169>:
c00007e4:	68 a9 00 00 00       	push   0xa9
c00007e9:	e9 c2 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00007ee <interrupt_handler_170>:
c00007ee:	68 aa 00 00 00       	push   0xaa
c00007f3:	e9 b8 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00007f8 <interrupt_handler_171>:
c00007f8:	68 ab 00 00 00       	push   0xab
c00007fd:	e9 ae fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000802 <interrupt_handler_172>:
c0000802:	68 ac 00 00 00       	push   0xac
c0000807:	e9 a4 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c000080c <interrupt_handler_173>:
c000080c:	68 ad 00 00 00       	push   0xad
c0000811:	e9 9a fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000816 <interrupt_handler_174>:
c0000816:	68 ae 00 00 00       	push   0xae
c000081b:	e9 90 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000820 <interrupt_handler_175>:
c0000820:	68 af 00 00 00       	push   0xaf
c0000825:	e9 86 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c000082a <interrupt_handler_176>:
c000082a:	68 b0 00 00 00       	push   0xb0
c000082f:	e9 7c fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000834 <interrupt_handler_177>:
c0000834:	68 b1 00 00 00       	push   0xb1
c0000839:	e9 72 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c000083e <interrupt_handler_178>:
c000083e:	68 b2 00 00 00       	push   0xb2
c0000843:	e9 68 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000848 <interrupt_handler_179>:
c0000848:	68 b3 00 00 00       	push   0xb3
c000084d:	e9 5e fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000852 <interrupt_handler_180>:
c0000852:	68 b4 00 00 00       	push   0xb4
c0000857:	e9 54 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c000085c <interrupt_handler_181>:
c000085c:	68 b5 00 00 00       	push   0xb5
c0000861:	e9 4a fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000866 <interrupt_handler_182>:
c0000866:	68 b6 00 00 00       	push   0xb6
c000086b:	e9 40 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000870 <interrupt_handler_183>:
c0000870:	68 b7 00 00 00       	push   0xb7
c0000875:	e9 36 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c000087a <interrupt_handler_184>:
c000087a:	68 b8 00 00 00       	push   0xb8
c000087f:	e9 2c fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000884 <interrupt_handler_185>:
c0000884:	68 b9 00 00 00       	push   0xb9
c0000889:	e9 22 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c000088e <interrupt_handler_186>:
c000088e:	68 ba 00 00 00       	push   0xba
c0000893:	e9 18 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c0000898 <interrupt_handler_187>:
c0000898:	68 bb 00 00 00       	push   0xbb
c000089d:	e9 0e fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00008a2 <interrupt_handler_188>:
c00008a2:	68 bc 00 00 00       	push   0xbc
c00008a7:	e9 04 fa ff ff       	jmp    c00002b0 <common_exception_handler>

c00008ac <interrupt_handler_189>:
c00008ac:	68 bd 00 00 00       	push   0xbd
c00008b1:	e9 fa f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c00008b6 <interrupt_handler_190>:
c00008b6:	68 be 00 00 00       	push   0xbe
c00008bb:	e9 f0 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c00008c0 <interrupt_handler_191>:
c00008c0:	68 bf 00 00 00       	push   0xbf
c00008c5:	e9 e6 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c00008ca <interrupt_handler_192>:
c00008ca:	68 c0 00 00 00       	push   0xc0
c00008cf:	e9 dc f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c00008d4 <interrupt_handler_193>:
c00008d4:	68 c1 00 00 00       	push   0xc1
c00008d9:	e9 d2 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c00008de <interrupt_handler_194>:
c00008de:	68 c2 00 00 00       	push   0xc2
c00008e3:	e9 c8 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c00008e8 <interrupt_handler_195>:
c00008e8:	68 c3 00 00 00       	push   0xc3
c00008ed:	e9 be f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c00008f2 <interrupt_handler_196>:
c00008f2:	68 c4 00 00 00       	push   0xc4
c00008f7:	e9 b4 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c00008fc <interrupt_handler_197>:
c00008fc:	68 c5 00 00 00       	push   0xc5
c0000901:	e9 aa f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000906 <interrupt_handler_198>:
c0000906:	68 c6 00 00 00       	push   0xc6
c000090b:	e9 a0 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000910 <interrupt_handler_199>:
c0000910:	68 c7 00 00 00       	push   0xc7
c0000915:	e9 96 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c000091a <interrupt_handler_200>:
c000091a:	68 c8 00 00 00       	push   0xc8
c000091f:	e9 8c f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000924 <interrupt_handler_201>:
c0000924:	68 c9 00 00 00       	push   0xc9
c0000929:	e9 82 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c000092e <interrupt_handler_202>:
c000092e:	68 ca 00 00 00       	push   0xca
c0000933:	e9 78 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000938 <interrupt_handler_203>:
c0000938:	68 cb 00 00 00       	push   0xcb
c000093d:	e9 6e f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000942 <interrupt_handler_204>:
c0000942:	68 cc 00 00 00       	push   0xcc
c0000947:	e9 64 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c000094c <interrupt_handler_205>:
c000094c:	6a 00                	push   0x0
c000094e:	68 cd 00 00 00       	push   0xcd
c0000953:	e9 6e f9 ff ff       	jmp    c00002c6 <common_int_handle_internal>

c0000958 <interrupt_handler_206>:
c0000958:	68 ce 00 00 00       	push   0xce
c000095d:	e9 4e f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000962 <interrupt_handler_207>:
c0000962:	68 cf 00 00 00       	push   0xcf
c0000967:	e9 44 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c000096c <interrupt_handler_208>:
c000096c:	68 d0 00 00 00       	push   0xd0
c0000971:	e9 3a f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000976 <interrupt_handler_209>:
c0000976:	68 d1 00 00 00       	push   0xd1
c000097b:	e9 30 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000980 <interrupt_handler_210>:
c0000980:	68 d2 00 00 00       	push   0xd2
c0000985:	e9 26 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c000098a <interrupt_handler_211>:
c000098a:	68 d3 00 00 00       	push   0xd3
c000098f:	e9 1c f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000994 <interrupt_handler_212>:
c0000994:	68 d4 00 00 00       	push   0xd4
c0000999:	e9 12 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c000099e <interrupt_handler_213>:
c000099e:	68 d5 00 00 00       	push   0xd5
c00009a3:	e9 08 f9 ff ff       	jmp    c00002b0 <common_exception_handler>

c00009a8 <interrupt_handler_214>:
c00009a8:	68 d6 00 00 00       	push   0xd6
c00009ad:	e9 fe f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c00009b2 <interrupt_handler_215>:
c00009b2:	68 d7 00 00 00       	push   0xd7
c00009b7:	e9 f4 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c00009bc <interrupt_handler_216>:
c00009bc:	68 d8 00 00 00       	push   0xd8
c00009c1:	e9 ea f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c00009c6 <interrupt_handler_217>:
c00009c6:	68 d9 00 00 00       	push   0xd9
c00009cb:	e9 e0 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c00009d0 <interrupt_handler_218>:
c00009d0:	68 da 00 00 00       	push   0xda
c00009d5:	e9 d6 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c00009da <interrupt_handler_219>:
c00009da:	68 db 00 00 00       	push   0xdb
c00009df:	e9 cc f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c00009e4 <interrupt_handler_220>:
c00009e4:	68 dc 00 00 00       	push   0xdc
c00009e9:	e9 c2 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c00009ee <interrupt_handler_221>:
c00009ee:	68 dd 00 00 00       	push   0xdd
c00009f3:	e9 b8 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c00009f8 <interrupt_handler_222>:
c00009f8:	68 de 00 00 00       	push   0xde
c00009fd:	e9 ae f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a02 <interrupt_handler_223>:
c0000a02:	68 df 00 00 00       	push   0xdf
c0000a07:	e9 a4 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a0c <interrupt_handler_224>:
c0000a0c:	68 e0 00 00 00       	push   0xe0
c0000a11:	e9 9a f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a16 <interrupt_handler_225>:
c0000a16:	68 e1 00 00 00       	push   0xe1
c0000a1b:	e9 90 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a20 <interrupt_handler_226>:
c0000a20:	68 e2 00 00 00       	push   0xe2
c0000a25:	e9 86 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a2a <interrupt_handler_227>:
c0000a2a:	68 e3 00 00 00       	push   0xe3
c0000a2f:	e9 7c f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a34 <interrupt_handler_228>:
c0000a34:	68 e4 00 00 00       	push   0xe4
c0000a39:	e9 72 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a3e <interrupt_handler_229>:
c0000a3e:	68 e5 00 00 00       	push   0xe5
c0000a43:	e9 68 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a48 <interrupt_handler_230>:
c0000a48:	68 e6 00 00 00       	push   0xe6
c0000a4d:	e9 5e f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a52 <interrupt_handler_231>:
c0000a52:	68 e7 00 00 00       	push   0xe7
c0000a57:	e9 54 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a5c <interrupt_handler_232>:
c0000a5c:	68 e8 00 00 00       	push   0xe8
c0000a61:	e9 4a f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a66 <interrupt_handler_233>:
c0000a66:	68 e9 00 00 00       	push   0xe9
c0000a6b:	e9 40 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a70 <interrupt_handler_234>:
c0000a70:	68 ea 00 00 00       	push   0xea
c0000a75:	e9 36 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a7a <interrupt_handler_235>:
c0000a7a:	68 eb 00 00 00       	push   0xeb
c0000a7f:	e9 2c f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a84 <interrupt_handler_236>:
c0000a84:	68 ec 00 00 00       	push   0xec
c0000a89:	e9 22 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a8e <interrupt_handler_237>:
c0000a8e:	68 ed 00 00 00       	push   0xed
c0000a93:	e9 18 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000a98 <interrupt_handler_238>:
c0000a98:	68 ee 00 00 00       	push   0xee
c0000a9d:	e9 0e f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000aa2 <interrupt_handler_239>:
c0000aa2:	68 ef 00 00 00       	push   0xef
c0000aa7:	e9 04 f8 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000aac <interrupt_handler_240>:
c0000aac:	68 f0 00 00 00       	push   0xf0
c0000ab1:	e9 fa f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000ab6 <interrupt_handler_241>:
c0000ab6:	68 f1 00 00 00       	push   0xf1
c0000abb:	e9 f0 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000ac0 <interrupt_handler_242>:
c0000ac0:	68 f2 00 00 00       	push   0xf2
c0000ac5:	e9 e6 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000aca <interrupt_handler_243>:
c0000aca:	68 f3 00 00 00       	push   0xf3
c0000acf:	e9 dc f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000ad4 <interrupt_handler_244>:
c0000ad4:	68 f4 00 00 00       	push   0xf4
c0000ad9:	e9 d2 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000ade <interrupt_handler_245>:
c0000ade:	68 f5 00 00 00       	push   0xf5
c0000ae3:	e9 c8 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000ae8 <interrupt_handler_246>:
c0000ae8:	68 f6 00 00 00       	push   0xf6
c0000aed:	e9 be f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000af2 <interrupt_handler_247>:
c0000af2:	68 f7 00 00 00       	push   0xf7
c0000af7:	e9 b4 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000afc <interrupt_handler_248>:
c0000afc:	68 f8 00 00 00       	push   0xf8
c0000b01:	e9 aa f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000b06 <interrupt_handler_249>:
c0000b06:	68 f9 00 00 00       	push   0xf9
c0000b0b:	e9 a0 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000b10 <interrupt_handler_250>:
c0000b10:	68 fa 00 00 00       	push   0xfa
c0000b15:	e9 96 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000b1a <interrupt_handler_251>:
c0000b1a:	68 fb 00 00 00       	push   0xfb
c0000b1f:	e9 8c f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000b24 <interrupt_handler_252>:
c0000b24:	68 fc 00 00 00       	push   0xfc
c0000b29:	e9 82 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000b2e <interrupt_handler_253>:
c0000b2e:	68 fd 00 00 00       	push   0xfd
c0000b33:	e9 78 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000b38 <interrupt_handler_254>:
c0000b38:	68 fe 00 00 00       	push   0xfe
c0000b3d:	e9 6e f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000b42 <interrupt_handler_255>:
c0000b42:	68 ff 00 00 00       	push   0xff
c0000b47:	e9 64 f7 ff ff       	jmp    c00002b0 <common_exception_handler>

c0000b4c <int_init_call_hook_array>:
c0000b4c:	55                   	push   ebp
c0000b4d:	89 e5                	mov    ebp,esp
c0000b4f:	83 ec 10             	sub    esp,0x10
c0000b52:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0000b59:	eb 12                	jmp    c0000b6d <int_init_call_hook_array+0x21>
c0000b5b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000b5e:	c7 04 85 80 47 00 c0 	mov    DWORD PTR [eax*4-0x3fffb880],0x0
c0000b65:	00 00 00 00 
c0000b69:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0000b6d:	81 7d fc ff 00 00 00 	cmp    DWORD PTR [ebp-0x4],0xff
c0000b74:	7e e5                	jle    c0000b5b <int_init_call_hook_array+0xf>
c0000b76:	90                   	nop
c0000b77:	90                   	nop
c0000b78:	c9                   	leave
c0000b79:	c3                   	ret

c0000b7a <int_hook_call>:
c0000b7a:	55                   	push   ebp
c0000b7b:	89 e5                	mov    ebp,esp
c0000b7d:	83 ec 04             	sub    esp,0x4
c0000b80:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000b83:	88 45 fc             	mov    BYTE PTR [ebp-0x4],al
c0000b86:	0f b6 45 fc          	movzx  eax,BYTE PTR [ebp-0x4]
c0000b8a:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c0000b8d:	89 14 85 80 47 00 c0 	mov    DWORD PTR [eax*4-0x3fffb880],edx
c0000b94:	90                   	nop
c0000b95:	c9                   	leave
c0000b96:	c3                   	ret

c0000b97 <int_handle_internal>:
c0000b97:	55                   	push   ebp
c0000b98:	89 e5                	mov    ebp,esp
c0000b9a:	83 ec 18             	sub    esp,0x18
c0000b9d:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000ba0:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
c0000ba3:	83 f8 1f             	cmp    eax,0x1f
c0000ba6:	76 37                	jbe    c0000bdf <int_handle_internal+0x48>
c0000ba8:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000bab:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
c0000bae:	83 f8 2f             	cmp    eax,0x2f
c0000bb1:	77 2c                	ja     c0000bdf <int_handle_internal+0x48>
c0000bb3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000bb6:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
c0000bb9:	83 f8 27             	cmp    eax,0x27
c0000bbc:	76 12                	jbe    c0000bd0 <int_handle_internal+0x39>
c0000bbe:	83 ec 08             	sub    esp,0x8
c0000bc1:	6a 20                	push   0x20
c0000bc3:	68 a0 00 00 00       	push   0xa0
c0000bc8:	e8 b1 09 00 00       	call   c000157e <outb>
c0000bcd:	83 c4 10             	add    esp,0x10
c0000bd0:	83 ec 08             	sub    esp,0x8
c0000bd3:	6a 20                	push   0x20
c0000bd5:	6a 20                	push   0x20
c0000bd7:	e8 a2 09 00 00       	call   c000157e <outb>
c0000bdc:	83 c4 10             	add    esp,0x10
c0000bdf:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
c0000be6:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000be9:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
c0000bec:	8b 04 85 80 47 00 c0 	mov    eax,DWORD PTR [eax*4-0x3fffb880]
c0000bf3:	85 c0                	test   eax,eax
c0000bf5:	74 1b                	je     c0000c12 <int_handle_internal+0x7b>
c0000bf7:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000bfa:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
c0000bfd:	8b 04 85 80 47 00 c0 	mov    eax,DWORD PTR [eax*4-0x3fffb880]
c0000c04:	83 ec 0c             	sub    esp,0xc
c0000c07:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0000c0a:	ff d0                	call   eax
c0000c0c:	83 c4 10             	add    esp,0x10
c0000c0f:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0000c12:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0000c15:	c9                   	leave
c0000c16:	c3                   	ret

c0000c17 <int_err_handle_internal>:
c0000c17:	55                   	push   ebp
c0000c18:	89 e5                	mov    ebp,esp
c0000c1a:	57                   	push   edi
c0000c1b:	56                   	push   esi
c0000c1c:	53                   	push   ebx
c0000c1d:	83 ec 2c             	sub    esp,0x2c
c0000c20:	e8 cd 09 00 00       	call   c00015f2 <tty_get_current_handle>
c0000c25:	89 45 e4             	mov    DWORD PTR [ebp-0x1c],eax
c0000c28:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
c0000c2b:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c0000c2f:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
c0000c32:	c6 40 11 00          	mov    BYTE PTR [eax+0x11],0x0
c0000c36:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
c0000c39:	c7 40 0c 4f 00 00 00 	mov    DWORD PTR [eax+0xc],0x4f
c0000c40:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c43:	8b 50 20             	mov    edx,DWORD PTR [eax+0x20]
c0000c46:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c49:	8b 40 24             	mov    eax,DWORD PTR [eax+0x24]
c0000c4c:	83 ec 04             	sub    esp,0x4
c0000c4f:	52                   	push   edx
c0000c50:	50                   	push   eax
c0000c51:	68 dc 39 00 c0       	push   0xc00039dc
c0000c56:	e8 63 11 00 00       	call   c0001dbe <kprintf>
c0000c5b:	83 c4 10             	add    esp,0x10
c0000c5e:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c61:	8b 48 28             	mov    ecx,DWORD PTR [eax+0x28]
c0000c64:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c67:	8b 70 08             	mov    esi,DWORD PTR [eax+0x8]
c0000c6a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c6d:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
c0000c70:	89 45 d4             	mov    DWORD PTR [ebp-0x2c],eax
c0000c73:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c76:	8b 18                	mov    ebx,DWORD PTR [eax]
c0000c78:	89 5d d0             	mov    DWORD PTR [ebp-0x30],ebx
c0000c7b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c7e:	8b 78 04             	mov    edi,DWORD PTR [eax+0x4]
c0000c81:	89 7d cc             	mov    DWORD PTR [ebp-0x34],edi
c0000c84:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c87:	8b 78 14             	mov    edi,DWORD PTR [eax+0x14]
c0000c8a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c8d:	8b 58 18             	mov    ebx,DWORD PTR [eax+0x18]
c0000c90:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c93:	8b 50 10             	mov    edx,DWORD PTR [eax+0x10]
c0000c96:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000c99:	8b 40 1c             	mov    eax,DWORD PTR [eax+0x1c]
c0000c9c:	83 ec 08             	sub    esp,0x8
c0000c9f:	51                   	push   ecx
c0000ca0:	56                   	push   esi
c0000ca1:	ff 75 d4             	push   DWORD PTR [ebp-0x2c]
c0000ca4:	ff 75 d0             	push   DWORD PTR [ebp-0x30]
c0000ca7:	ff 75 cc             	push   DWORD PTR [ebp-0x34]
c0000caa:	57                   	push   edi
c0000cab:	53                   	push   ebx
c0000cac:	52                   	push   edx
c0000cad:	50                   	push   eax
c0000cae:	68 08 3a 00 c0       	push   0xc0003a08
c0000cb3:	e8 06 11 00 00       	call   c0001dbe <kprintf>
c0000cb8:	83 c4 30             	add    esp,0x30
c0000cbb:	e8 9c 25 00 00       	call   c000325c <sc_poll_tty_buf>
c0000cc0:	0f 20 c0             	mov    eax,cr0
c0000cc3:	89 c2                	mov    edx,eax
c0000cc5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000cc8:	89 50 1c             	mov    DWORD PTR [eax+0x1c],edx
c0000ccb:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000cce:	8b 40 1c             	mov    eax,DWORD PTR [eax+0x1c]
c0000cd1:	83 ec 08             	sub    esp,0x8
c0000cd4:	50                   	push   eax
c0000cd5:	68 59 3a 00 c0       	push   0xc0003a59
c0000cda:	e8 df 10 00 00       	call   c0001dbe <kprintf>
c0000cdf:	83 c4 10             	add    esp,0x10
c0000ce2:	e8 75 25 00 00       	call   c000325c <sc_poll_tty_buf>
c0000ce7:	0f 20 d0             	mov    eax,cr2
c0000cea:	89 c2                	mov    edx,eax
c0000cec:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000cef:	89 50 1c             	mov    DWORD PTR [eax+0x1c],edx
c0000cf2:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000cf5:	8b 40 1c             	mov    eax,DWORD PTR [eax+0x1c]
c0000cf8:	83 ec 08             	sub    esp,0x8
c0000cfb:	50                   	push   eax
c0000cfc:	68 63 3a 00 c0       	push   0xc0003a63
c0000d01:	e8 b8 10 00 00       	call   c0001dbe <kprintf>
c0000d06:	83 c4 10             	add    esp,0x10
c0000d09:	e8 4e 25 00 00       	call   c000325c <sc_poll_tty_buf>
c0000d0e:	eb fe                	jmp    c0000d0e <int_err_handle_internal+0xf7>

c0000d10 <freeIDPages>:
c0000d10:	54                   	push   esp
c0000d11:	89 e5                	mov    ebp,esp
c0000d13:	b8 04 d0 50 00       	mov    eax,0x50d004
c0000d18:	05 00 10 00 00       	add    eax,0x1000
c0000d1d:	25 00 f0 ff 0f       	and    eax,0xffff000
c0000d22:	bb 00 00 10 00       	mov    ebx,0x100000
c0000d27:	50                   	push   eax
c0000d28:	53                   	push   ebx

c0000d29 <freeIDPages.for_start>:
c0000d29:	68 6c 3a 00 c0       	push   0xc0003a6c
c0000d2e:	e8 8b 10 00 00       	call   c0001dbe <kprintf>
c0000d33:	83 c4 04             	add    esp,0x4
c0000d36:	e8 c4 2a 00 00       	call   c00037ff <free_page_noset>
c0000d3b:	5b                   	pop    ebx
c0000d3c:	81 c3 00 10 00 00    	add    ebx,0x1000
c0000d42:	58                   	pop    eax
c0000d43:	39 c3                	cmp    ebx,eax
c0000d45:	50                   	push   eax
c0000d46:	53                   	push   ebx
c0000d47:	7c e0                	jl     c0000d29 <freeIDPages.for_start>
c0000d49:	83 c4 08             	add    esp,0x8
c0000d4c:	e8 0b 25 00 00       	call   c000325c <sc_poll_tty_buf>
c0000d51:	5d                   	pop    ebp
c0000d52:	c3                   	ret

c0000d53 <kmemcmp>:
c0000d53:	55                   	push   ebp
c0000d54:	89 e5                	mov    ebp,esp
c0000d56:	83 ec 10             	sub    esp,0x10
c0000d59:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0000d60:	eb 25                	jmp    c0000d87 <kmemcmp+0x34>
c0000d62:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c0000d65:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000d68:	01 d0                	add    eax,edx
c0000d6a:	0f b6 10             	movzx  edx,BYTE PTR [eax]
c0000d6d:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
c0000d70:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000d73:	01 c8                	add    eax,ecx
c0000d75:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000d78:	38 c2                	cmp    dl,al
c0000d7a:	74 07                	je     c0000d83 <kmemcmp+0x30>
c0000d7c:	b8 00 00 00 00       	mov    eax,0x0
c0000d81:	eb 11                	jmp    c0000d94 <kmemcmp+0x41>
c0000d83:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0000d87:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000d8a:	3b 45 10             	cmp    eax,DWORD PTR [ebp+0x10]
c0000d8d:	72 d3                	jb     c0000d62 <kmemcmp+0xf>
c0000d8f:	b8 01 00 00 00       	mov    eax,0x1
c0000d94:	c9                   	leave
c0000d95:	c3                   	ret

c0000d96 <kmemset>:
c0000d96:	55                   	push   ebp
c0000d97:	89 e5                	mov    ebp,esp
c0000d99:	83 ec 14             	sub    esp,0x14
c0000d9c:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0000d9f:	88 45 ec             	mov    BYTE PTR [ebp-0x14],al
c0000da2:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000da5:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c0000da8:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0000daf:	eb 12                	jmp    c0000dc3 <kmemset+0x2d>
c0000db1:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0000db4:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000db7:	01 c2                	add    edx,eax
c0000db9:	0f b6 45 ec          	movzx  eax,BYTE PTR [ebp-0x14]
c0000dbd:	88 02                	mov    BYTE PTR [edx],al
c0000dbf:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0000dc3:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000dc6:	3b 45 10             	cmp    eax,DWORD PTR [ebp+0x10]
c0000dc9:	72 e6                	jb     c0000db1 <kmemset+0x1b>
c0000dcb:	90                   	nop
c0000dcc:	90                   	nop
c0000dcd:	c9                   	leave
c0000dce:	c3                   	ret

c0000dcf <kmalloc>:
c0000dcf:	55                   	push   ebp
c0000dd0:	89 e5                	mov    ebp,esp
c0000dd2:	83 ec 18             	sub    esp,0x18
c0000dd5:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
c0000dd9:	75 07                	jne    c0000de2 <kmalloc+0x13>
c0000ddb:	b8 00 00 00 00       	mov    eax,0x0
c0000de0:	eb 5f                	jmp    c0000e41 <kmalloc+0x72>
c0000de2:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
c0000de9:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000dec:	25 ff 0f 00 00       	and    eax,0xfff
c0000df1:	85 c0                	test   eax,eax
c0000df3:	74 10                	je     c0000e05 <kmalloc+0x36>
c0000df5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000df8:	05 00 10 00 00       	add    eax,0x1000
c0000dfd:	25 00 f0 ff ff       	and    eax,0xfffff000
c0000e02:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
c0000e05:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
c0000e0c:	eb 25                	jmp    c0000e33 <kmalloc+0x64>
c0000e0e:	e8 21 27 00 00       	call   c0003534 <get_next_free_page>
c0000e13:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c0000e16:	83 7d ec 00          	cmp    DWORD PTR [ebp-0x14],0x0
c0000e1a:	75 07                	jne    c0000e23 <kmalloc+0x54>
c0000e1c:	b8 00 00 00 00       	mov    eax,0x0
c0000e21:	eb 1e                	jmp    c0000e41 <kmalloc+0x72>
c0000e23:	83 7d f0 00          	cmp    DWORD PTR [ebp-0x10],0x0
c0000e27:	75 06                	jne    c0000e2f <kmalloc+0x60>
c0000e29:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0000e2c:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0000e2f:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
c0000e33:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000e36:	c1 e8 0c             	shr    eax,0xc
c0000e39:	39 45 f0             	cmp    DWORD PTR [ebp-0x10],eax
c0000e3c:	72 d0                	jb     c0000e0e <kmalloc+0x3f>
c0000e3e:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0000e41:	c9                   	leave
c0000e42:	c3                   	ret

c0000e43 <kfree>:
c0000e43:	55                   	push   ebp
c0000e44:	89 e5                	mov    ebp,esp
c0000e46:	83 ec 18             	sub    esp,0x18
c0000e49:	83 7d 0c 00          	cmp    DWORD PTR [ebp+0xc],0x0
c0000e4d:	0f 84 8c 00 00 00    	je     c0000edf <kfree+0x9c>
c0000e53:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
c0000e57:	0f 84 82 00 00 00    	je     c0000edf <kfree+0x9c>
c0000e5d:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0000e60:	25 ff 0f 00 00       	and    eax,0xfff
c0000e65:	85 c0                	test   eax,eax
c0000e67:	74 10                	je     c0000e79 <kfree+0x36>
c0000e69:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0000e6c:	05 00 10 00 00       	add    eax,0x1000
c0000e71:	25 00 f0 ff ff       	and    eax,0xfffff000
c0000e76:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
c0000e79:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
c0000e80:	eb 53                	jmp    c0000ed5 <kfree+0x92>
c0000e82:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c0000e85:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0000e88:	01 d0                	add    eax,edx
c0000e8a:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c0000e8d:	83 ec 0c             	sub    esp,0xc
c0000e90:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c0000e93:	e8 26 26 00 00       	call   c00034be <mem_check_allocated>
c0000e98:	83 c4 10             	add    esp,0x10
c0000e9b:	84 c0                	test   al,al
c0000e9d:	74 2f                	je     c0000ece <kfree+0x8b>
c0000e9f:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
c0000ea6:	eb 0f                	jmp    c0000eb7 <kfree+0x74>
c0000ea8:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c0000eab:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0000eae:	01 d0                	add    eax,edx
c0000eb0:	c6 00 00             	mov    BYTE PTR [eax],0x0
c0000eb3:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
c0000eb7:	81 7d f0 ff 0f 00 00 	cmp    DWORD PTR [ebp-0x10],0xfff
c0000ebe:	7e e8                	jle    c0000ea8 <kfree+0x65>
c0000ec0:	83 ec 0c             	sub    esp,0xc
c0000ec3:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c0000ec6:	e8 97 28 00 00       	call   c0003762 <free_page>
c0000ecb:	83 c4 10             	add    esp,0x10
c0000ece:	81 45 f4 00 10 00 00 	add    DWORD PTR [ebp-0xc],0x1000
c0000ed5:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0000ed8:	3b 45 0c             	cmp    eax,DWORD PTR [ebp+0xc]
c0000edb:	72 a5                	jb     c0000e82 <kfree+0x3f>
c0000edd:	eb 01                	jmp    c0000ee0 <kfree+0x9d>
c0000edf:	90                   	nop
c0000ee0:	c9                   	leave
c0000ee1:	c3                   	ret

c0000ee2 <kmemcpy>:
c0000ee2:	55                   	push   ebp
c0000ee3:	89 e5                	mov    ebp,esp
c0000ee5:	83 ec 10             	sub    esp,0x10
c0000ee8:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000eeb:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c0000eee:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0000ef1:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0000ef4:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0000efb:	eb 19                	jmp    c0000f16 <kmemcpy+0x34>
c0000efd:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
c0000f00:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000f03:	01 d0                	add    eax,edx
c0000f05:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
c0000f08:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
c0000f0b:	01 ca                	add    edx,ecx
c0000f0d:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000f10:	88 02                	mov    BYTE PTR [edx],al
c0000f12:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0000f16:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000f19:	3b 45 10             	cmp    eax,DWORD PTR [ebp+0x10]
c0000f1c:	72 df                	jb     c0000efd <kmemcpy+0x1b>
c0000f1e:	90                   	nop
c0000f1f:	90                   	nop
c0000f20:	c9                   	leave
c0000f21:	c3                   	ret

c0000f22 <kstrcmp>:
c0000f22:	55                   	push   ebp
c0000f23:	89 e5                	mov    ebp,esp
c0000f25:	83 ec 10             	sub    esp,0x10
c0000f28:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000f2b:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c0000f2e:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0000f31:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c0000f34:	eb 08                	jmp    c0000f3e <kstrcmp+0x1c>
c0000f36:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0000f3a:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
c0000f3e:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000f41:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000f44:	84 c0                	test   al,al
c0000f46:	74 1a                	je     c0000f62 <kstrcmp+0x40>
c0000f48:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0000f4b:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000f4e:	84 c0                	test   al,al
c0000f50:	74 10                	je     c0000f62 <kstrcmp+0x40>
c0000f52:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000f55:	0f b6 10             	movzx  edx,BYTE PTR [eax]
c0000f58:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0000f5b:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000f5e:	38 c2                	cmp    dl,al
c0000f60:	74 d4                	je     c0000f36 <kstrcmp+0x14>
c0000f62:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000f65:	0f b6 10             	movzx  edx,BYTE PTR [eax]
c0000f68:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0000f6b:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000f6e:	38 d0                	cmp    al,dl
c0000f70:	0f 92 c0             	setb   al
c0000f73:	0f b6 d0             	movzx  edx,al
c0000f76:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0000f79:	0f b6 08             	movzx  ecx,BYTE PTR [eax]
c0000f7c:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000f7f:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000f82:	38 c8                	cmp    al,cl
c0000f84:	0f 92 c0             	setb   al
c0000f87:	0f b6 c0             	movzx  eax,al
c0000f8a:	29 c2                	sub    edx,eax
c0000f8c:	89 d0                	mov    eax,edx
c0000f8e:	c9                   	leave
c0000f8f:	c3                   	ret

c0000f90 <kstrncmp>:
c0000f90:	55                   	push   ebp
c0000f91:	89 e5                	mov    ebp,esp
c0000f93:	83 ec 10             	sub    esp,0x10
c0000f96:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000f99:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c0000f9c:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0000f9f:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c0000fa2:	eb 08                	jmp    c0000fac <kstrncmp+0x1c>
c0000fa4:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0000fa8:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
c0000fac:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
c0000faf:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0000fb2:	29 c2                	sub    edx,eax
c0000fb4:	39 55 10             	cmp    DWORD PTR [ebp+0x10],edx
c0000fb7:	7e 24                	jle    c0000fdd <kstrncmp+0x4d>
c0000fb9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000fbc:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000fbf:	84 c0                	test   al,al
c0000fc1:	74 1a                	je     c0000fdd <kstrncmp+0x4d>
c0000fc3:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0000fc6:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000fc9:	84 c0                	test   al,al
c0000fcb:	74 10                	je     c0000fdd <kstrncmp+0x4d>
c0000fcd:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000fd0:	0f b6 10             	movzx  edx,BYTE PTR [eax]
c0000fd3:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0000fd6:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000fd9:	38 c2                	cmp    dl,al
c0000fdb:	74 c7                	je     c0000fa4 <kstrncmp+0x14>
c0000fdd:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000fe0:	0f b6 10             	movzx  edx,BYTE PTR [eax]
c0000fe3:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0000fe6:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000fe9:	38 d0                	cmp    al,dl
c0000feb:	0f 92 c0             	setb   al
c0000fee:	0f b6 d0             	movzx  edx,al
c0000ff1:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0000ff4:	0f b6 08             	movzx  ecx,BYTE PTR [eax]
c0000ff7:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0000ffa:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0000ffd:	38 c8                	cmp    al,cl
c0000fff:	0f 92 c0             	setb   al
c0001002:	0f b6 c0             	movzx  eax,al
c0001005:	29 c2                	sub    edx,eax
c0001007:	89 d0                	mov    eax,edx
c0001009:	c9                   	leave
c000100a:	c3                   	ret

c000100b <kstrlen>:
c000100b:	55                   	push   ebp
c000100c:	89 e5                	mov    ebp,esp
c000100e:	83 ec 10             	sub    esp,0x10
c0001011:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001014:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c0001017:	eb 04                	jmp    c000101d <kstrlen+0x12>
c0001019:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c000101d:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001020:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001023:	84 c0                	test   al,al
c0001025:	75 f2                	jne    c0001019 <kstrlen+0xe>
c0001027:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000102a:	2b 45 08             	sub    eax,DWORD PTR [ebp+0x8]
c000102d:	83 c0 01             	add    eax,0x1
c0001030:	c9                   	leave
c0001031:	c3                   	ret

c0001032 <kstrncpy>:
c0001032:	55                   	push   ebp
c0001033:	89 e5                	mov    ebp,esp
c0001035:	83 ec 10             	sub    esp,0x10
c0001038:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c000103f:	90                   	nop
c0001040:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001043:	8d 50 01             	lea    edx,[eax+0x1]
c0001046:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
c0001049:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
c000104c:	39 d0                	cmp    eax,edx
c000104e:	74 1e                	je     c000106e <kstrncpy+0x3c>
c0001050:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c0001053:	8d 42 01             	lea    eax,[edx+0x1]
c0001056:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
c0001059:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000105c:	8d 48 01             	lea    ecx,[eax+0x1]
c000105f:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
c0001062:	0f b6 12             	movzx  edx,BYTE PTR [edx]
c0001065:	88 10                	mov    BYTE PTR [eax],dl
c0001067:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c000106a:	84 c0                	test   al,al
c000106c:	75 d2                	jne    c0001040 <kstrncpy+0xe>
c000106e:	90                   	nop
c000106f:	c9                   	leave
c0001070:	c3                   	ret

c0001071 <sched_Initialize>:
c0001071:	55                   	push   ebp
c0001072:	89 e5                	mov    ebp,esp
c0001074:	83 ec 08             	sub    esp,0x8
c0001077:	e8 0c 18 00 00       	call   c0002888 <pit_init>
c000107c:	83 ec 08             	sub    esp,0x8
c000107f:	68 92 11 00 c0       	push   0xc0001192
c0001084:	6a 20                	push   0x20
c0001086:	e8 ef fa ff ff       	call   c0000b7a <int_hook_call>
c000108b:	83 c4 10             	add    esp,0x10
c000108e:	90                   	nop
c000108f:	c9                   	leave
c0001090:	c3                   	ret

c0001091 <sched_AddProc>:
c0001091:	55                   	push   ebp
c0001092:	89 e5                	mov    ebp,esp
c0001094:	83 ec 18             	sub    esp,0x18
c0001097:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c000109c:	85 c0                	test   eax,eax
c000109e:	75 7b                	jne    c000111b <sched_AddProc+0x8a>
c00010a0:	83 ec 0c             	sub    esp,0xc
c00010a3:	6a 20                	push   0x20
c00010a5:	e8 25 fd ff ff       	call   c0000dcf <kmalloc>
c00010aa:	83 c4 10             	add    esp,0x10
c00010ad:	a3 88 4b 00 c0       	mov    ds:0xc0004b88,eax
c00010b2:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c00010b7:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c00010ba:	89 50 04             	mov    DWORD PTR [eax+0x4],edx
c00010bd:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c00010c2:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c00010c5:	89 10                	mov    DWORD PTR [eax],edx
c00010c7:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c00010cc:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c00010cf:	89 50 08             	mov    DWORD PTR [eax+0x8],edx
c00010d2:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c00010d7:	8b 15 88 4b 00 c0    	mov    edx,DWORD PTR ds:0xc0004b88
c00010dd:	89 50 14             	mov    DWORD PTR [eax+0x14],edx
c00010e0:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c00010e5:	8b 15 88 4b 00 c0    	mov    edx,DWORD PTR ds:0xc0004b88
c00010eb:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
c00010ee:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c00010f3:	8b 15 88 4b 00 c0    	mov    edx,DWORD PTR ds:0xc0004b88
c00010f9:	89 50 1c             	mov    DWORD PTR [eax+0x1c],edx
c00010fc:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c0001101:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
c0001108:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c000110d:	83 ec 0c             	sub    esp,0xc
c0001110:	50                   	push   eax
c0001111:	e8 6d 01 00 00       	call   c0001283 <sched_CreateTask>
c0001116:	83 c4 10             	add    esp,0x10
c0001119:	eb 75                	jmp    c0001190 <sched_AddProc+0xff>
c000111b:	83 ec 0c             	sub    esp,0xc
c000111e:	6a 20                	push   0x20
c0001120:	e8 aa fc ff ff       	call   c0000dcf <kmalloc>
c0001125:	83 c4 10             	add    esp,0x10
c0001128:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c000112b:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000112e:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c0001131:	89 50 04             	mov    DWORD PTR [eax+0x4],edx
c0001134:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0001137:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c000113a:	89 10                	mov    DWORD PTR [eax],edx
c000113c:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000113f:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c0001142:	89 50 08             	mov    DWORD PTR [eax+0x8],edx
c0001145:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0001148:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
c000114f:	8b 15 88 4b 00 c0    	mov    edx,DWORD PTR ds:0xc0004b88
c0001155:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0001158:	89 50 14             	mov    DWORD PTR [eax+0x14],edx
c000115b:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c0001160:	8b 50 1c             	mov    edx,DWORD PTR [eax+0x1c]
c0001163:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0001166:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
c0001169:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c000116e:	8b 40 1c             	mov    eax,DWORD PTR [eax+0x1c]
c0001171:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
c0001174:	89 50 14             	mov    DWORD PTR [eax+0x14],edx
c0001177:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c000117c:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
c000117f:	89 50 1c             	mov    DWORD PTR [eax+0x1c],edx
c0001182:	83 ec 0c             	sub    esp,0xc
c0001185:	ff 75 f4             	push   DWORD PTR [ebp-0xc]
c0001188:	e8 f6 00 00 00       	call   c0001283 <sched_CreateTask>
c000118d:	83 c4 10             	add    esp,0x10
c0001190:	c9                   	leave
c0001191:	c3                   	ret

c0001192 <sched_hook>:
c0001192:	55                   	push   ebp
c0001193:	89 e5                	mov    ebp,esp
c0001195:	83 ec 18             	sub    esp,0x18
c0001198:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c000119d:	85 c0                	test   eax,eax
c000119f:	75 0a                	jne    c00011ab <sched_hook+0x19>
c00011a1:	b8 00 00 00 00       	mov    eax,0x0
c00011a6:	e9 cc 00 00 00       	jmp    c0001277 <sched_hook+0xe5>
c00011ab:	a1 84 4b 00 c0       	mov    eax,ds:0xc0004b84
c00011b0:	83 c0 01             	add    eax,0x1
c00011b3:	a3 84 4b 00 c0       	mov    ds:0xc0004b84,eax
c00011b8:	c7 05 84 4b 00 c0 00 	mov    DWORD PTR ds:0xc0004b84,0x0
c00011bf:	00 00 00 
c00011c2:	c6 45 f7 00          	mov    BYTE PTR [ebp-0x9],0x0
c00011c6:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c00011cb:	85 c0                	test   eax,eax
c00011cd:	75 11                	jne    c00011e0 <sched_hook+0x4e>
c00011cf:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c00011d4:	8b 40 1c             	mov    eax,DWORD PTR [eax+0x1c]
c00011d7:	a3 8c 4b 00 c0       	mov    ds:0xc0004b8c,eax
c00011dc:	c6 45 f7 01          	mov    BYTE PTR [ebp-0x9],0x1
c00011e0:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00011e3:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c00011e6:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c00011eb:	85 c0                	test   eax,eax
c00011ed:	74 25                	je     c0001214 <sched_hook+0x82>
c00011ef:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c00011f4:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c00011f7:	85 c0                	test   eax,eax
c00011f9:	74 19                	je     c0001214 <sched_hook+0x82>
c00011fb:	0f b6 45 f7          	movzx  eax,BYTE PTR [ebp-0x9]
c00011ff:	83 f0 01             	xor    eax,0x1
c0001202:	84 c0                	test   al,al
c0001204:	74 0e                	je     c0001214 <sched_hook+0x82>
c0001206:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c000120b:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c000120e:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c0001211:	89 50 0c             	mov    DWORD PTR [eax+0xc],edx
c0001214:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c0001219:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c000121c:	a3 8c 4b 00 c0       	mov    ds:0xc0004b8c,eax
c0001221:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c0001226:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c0001229:	eb 1c                	jmp    c0001247 <sched_hook+0xb5>
c000122b:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c0001230:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c0001233:	a3 8c 4b 00 c0       	mov    ds:0xc0004b8c,eax
c0001238:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c000123d:	39 45 ec             	cmp    DWORD PTR [ebp-0x14],eax
c0001240:	75 05                	jne    c0001247 <sched_hook+0xb5>
c0001242:	e8 69 01 00 00       	call   c00013b0 <sched_NoTasksLeftError>
c0001247:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c000124c:	85 c0                	test   eax,eax
c000124e:	74 1c                	je     c000126c <sched_hook+0xda>
c0001250:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c0001255:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c0001258:	85 c0                	test   eax,eax
c000125a:	74 10                	je     c000126c <sched_hook+0xda>
c000125c:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c0001261:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c0001264:	0f b6 40 08          	movzx  eax,BYTE PTR [eax+0x8]
c0001268:	3c 02                	cmp    al,0x2
c000126a:	74 bf                	je     c000122b <sched_hook+0x99>
c000126c:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c0001271:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c0001274:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
c0001277:	c9                   	leave
c0001278:	c3                   	ret

c0001279 <sched_get_call_count_internal>:
c0001279:	55                   	push   ebp
c000127a:	89 e5                	mov    ebp,esp
c000127c:	a1 84 4b 00 c0       	mov    eax,ds:0xc0004b84
c0001281:	5d                   	pop    ebp
c0001282:	c3                   	ret

c0001283 <sched_CreateTask>:
c0001283:	55                   	push   ebp
c0001284:	89 e5                	mov    ebp,esp
c0001286:	83 ec 18             	sub    esp,0x18
c0001289:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000128c:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c000128f:	85 c0                	test   eax,eax
c0001291:	0f 85 ee 00 00 00    	jne    c0001385 <sched_CreateTask+0x102>
c0001297:	83 ec 0c             	sub    esp,0xc
c000129a:	6a 10                	push   0x10
c000129c:	e8 2e fb ff ff       	call   c0000dcf <kmalloc>
c00012a1:	83 c4 10             	add    esp,0x10
c00012a4:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c00012a7:	89 42 10             	mov    DWORD PTR [edx+0x10],eax
c00012aa:	83 ec 0c             	sub    esp,0xc
c00012ad:	68 00 10 00 00       	push   0x1000
c00012b2:	e8 18 fb ff ff       	call   c0000dcf <kmalloc>
c00012b7:	83 c4 10             	add    esp,0x10
c00012ba:	89 c2                	mov    edx,eax
c00012bc:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00012bf:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c00012c2:	89 50 04             	mov    DWORD PTR [eax+0x4],edx
c00012c5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00012c8:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c00012cb:	83 c0 0c             	add    eax,0xc
c00012ce:	83 ec 04             	sub    esp,0x4
c00012d1:	6a 04                	push   0x4
c00012d3:	6a 00                	push   0x0
c00012d5:	50                   	push   eax
c00012d6:	e8 bb fa ff ff       	call   c0000d96 <kmemset>
c00012db:	83 c4 10             	add    esp,0x10
c00012de:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00012e1:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c00012e4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c00012e7:	05 00 10 00 00       	add    eax,0x1000
c00012ec:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c00012ef:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00012f2:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c00012f5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00012f8:	8b 00                	mov    eax,DWORD PTR [eax]
c00012fa:	83 6d f0 04          	sub    DWORD PTR [ebp-0x10],0x4
c00012fe:	89 c2                	mov    edx,eax
c0001300:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c0001303:	89 10                	mov    DWORD PTR [eax],edx
c0001305:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c0001308:	2d d4 00 00 00       	sub    eax,0xd4
c000130d:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c0001310:	83 ec 04             	sub    esp,0x4
c0001313:	6a 34                	push   0x34
c0001315:	6a 00                	push   0x0
c0001317:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c000131a:	e8 77 fa ff ff       	call   c0000d96 <kmemset>
c000131f:	83 c4 10             	add    esp,0x10
c0001322:	ba 88 13 00 c0       	mov    edx,0xc0001388
c0001327:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000132a:	89 50 28             	mov    DWORD PTR [eax+0x28],edx
c000132d:	8b 15 24 3f 00 c0    	mov    edx,DWORD PTR ds:0xc0003f24
c0001333:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001336:	89 50 2c             	mov    DWORD PTR [eax+0x2c],edx
c0001339:	a1 20 3f 00 c0       	mov    eax,ds:0xc0003f20
c000133e:	80 cc 02             	or     ah,0x2
c0001341:	89 c2                	mov    edx,eax
c0001343:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001346:	89 50 30             	mov    DWORD PTR [eax+0x30],edx
c0001349:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000134c:	c7 40 20 00 00 00 00 	mov    DWORD PTR [eax+0x20],0x0
c0001353:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001356:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
c000135d:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001360:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
c0001363:	89 50 08             	mov    DWORD PTR [eax+0x8],edx
c0001366:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001369:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
c000136c:	89 50 0c             	mov    DWORD PTR [eax+0xc],edx
c000136f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001372:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c0001375:	8b 55 ec             	mov    edx,DWORD PTR [ebp-0x14]
c0001378:	89 50 0c             	mov    DWORD PTR [eax+0xc],edx
c000137b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000137e:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c0001381:	c6 40 08 00          	mov    BYTE PTR [eax+0x8],0x0
c0001385:	90                   	nop
c0001386:	c9                   	leave
c0001387:	c3                   	ret

c0001388 <sched_taskTrampoline>:
c0001388:	55                   	push   ebp
c0001389:	89 e5                	mov    ebp,esp
c000138b:	83 ec 18             	sub    esp,0x18
c000138e:	fa                   	cli
c000138f:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c0001394:	8b 00                	mov    eax,DWORD PTR [eax]
c0001396:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0001399:	fb                   	sti
c000139a:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000139d:	ff d0                	call   eax
c000139f:	fa                   	cli
c00013a0:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c00013a5:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c00013a8:	c6 40 08 01          	mov    BYTE PTR [eax+0x8],0x1
c00013ac:	fb                   	sti
c00013ad:	f4                   	hlt
c00013ae:	eb fd                	jmp    c00013ad <sched_taskTrampoline+0x25>

c00013b0 <sched_NoTasksLeftError>:
c00013b0:	55                   	push   ebp
c00013b1:	89 e5                	mov    ebp,esp
c00013b3:	83 ec 08             	sub    esp,0x8
c00013b6:	e8 37 02 00 00       	call   c00015f2 <tty_get_current_handle>
c00013bb:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c00013bf:	e8 2e 02 00 00       	call   c00015f2 <tty_get_current_handle>
c00013c4:	c6 40 11 18          	mov    BYTE PTR [eax+0x11],0x18
c00013c8:	e8 25 02 00 00       	call   c00015f2 <tty_get_current_handle>
c00013cd:	c7 40 14 00 00 00 00 	mov    DWORD PTR [eax+0x14],0x0
c00013d4:	e8 19 02 00 00       	call   c00015f2 <tty_get_current_handle>
c00013d9:	c7 40 0c 4f 00 00 00 	mov    DWORD PTR [eax+0xc],0x4f
c00013e0:	83 ec 0c             	sub    esp,0xc
c00013e3:	68 94 3a 00 c0       	push   0xc0003a94
c00013e8:	e8 d1 09 00 00       	call   c0001dbe <kprintf>
c00013ed:	83 c4 10             	add    esp,0x10
c00013f0:	e8 67 1e 00 00       	call   c000325c <sc_poll_tty_buf>
c00013f5:	fa                   	cli
c00013f6:	f4                   	hlt
c00013f7:	90                   	nop
c00013f8:	c9                   	leave
c00013f9:	c3                   	ret

c00013fa <sched_ZombieCatcher>:
c00013fa:	55                   	push   ebp
c00013fb:	89 e5                	mov    ebp,esp
c00013fd:	83 ec 28             	sub    esp,0x28
c0001400:	fa                   	cli
c0001401:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c0001406:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c0001409:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c000140c:	e9 ca 00 00 00       	jmp    c00014db <sched_ZombieCatcher+0xe1>
c0001411:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0001414:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c0001417:	89 45 e4             	mov    DWORD PTR [ebp-0x1c],eax
c000141a:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000141d:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c0001420:	0f b6 40 08          	movzx  eax,BYTE PTR [eax+0x8]
c0001424:	3c 01                	cmp    al,0x1
c0001426:	0f 85 a9 00 00 00    	jne    c00014d5 <sched_ZombieCatcher+0xdb>
c000142c:	a1 90 4b 00 c0       	mov    eax,ds:0xc0004b90
c0001431:	85 c0                	test   eax,eax
c0001433:	74 3c                	je     c0001471 <sched_ZombieCatcher+0x77>
c0001435:	a1 90 4b 00 c0       	mov    eax,ds:0xc0004b90
c000143a:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c000143d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c0001440:	83 ec 08             	sub    esp,0x8
c0001443:	68 00 10 00 00       	push   0x1000
c0001448:	50                   	push   eax
c0001449:	e8 f5 f9 ff ff       	call   c0000e43 <kfree>
c000144e:	83 c4 10             	add    esp,0x10
c0001451:	a1 90 4b 00 c0       	mov    eax,ds:0xc0004b90
c0001456:	83 ec 08             	sub    esp,0x8
c0001459:	68 00 10 00 00       	push   0x1000
c000145e:	50                   	push   eax
c000145f:	e8 df f9 ff ff       	call   c0000e43 <kfree>
c0001464:	83 c4 10             	add    esp,0x10
c0001467:	c7 05 90 4b 00 c0 00 	mov    DWORD PTR ds:0xc0004b90,0x0
c000146e:	00 00 00 
c0001471:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0001474:	a3 90 4b 00 c0       	mov    ds:0xc0004b90,eax
c0001479:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c000147e:	8b 50 1c             	mov    edx,DWORD PTR [eax+0x1c]
c0001481:	a1 90 4b 00 c0       	mov    eax,ds:0xc0004b90
c0001486:	39 c2                	cmp    edx,eax
c0001488:	0f 94 c0             	sete   al
c000148b:	88 45 e3             	mov    BYTE PTR [ebp-0x1d],al
c000148e:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c0001493:	39 45 f4             	cmp    DWORD PTR [ebp-0xc],eax
c0001496:	75 08                	jne    c00014a0 <sched_ZombieCatcher+0xa6>
c0001498:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
c000149b:	a3 88 4b 00 c0       	mov    ds:0xc0004b88,eax
c00014a0:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00014a3:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
c00014a6:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
c00014a9:	8b 52 14             	mov    edx,DWORD PTR [edx+0x14]
c00014ac:	89 50 14             	mov    DWORD PTR [eax+0x14],edx
c00014af:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00014b2:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c00014b5:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
c00014b8:	8b 52 18             	mov    edx,DWORD PTR [edx+0x18]
c00014bb:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
c00014be:	80 7d e3 00          	cmp    BYTE PTR [ebp-0x1d],0x0
c00014c2:	74 11                	je     c00014d5 <sched_ZombieCatcher+0xdb>
c00014c4:	8b 15 90 4b 00 c0    	mov    edx,DWORD PTR ds:0xc0004b90
c00014ca:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c00014cf:	8b 52 18             	mov    edx,DWORD PTR [edx+0x18]
c00014d2:	89 50 1c             	mov    DWORD PTR [eax+0x1c],edx
c00014d5:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
c00014d8:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c00014db:	83 7d f4 00          	cmp    DWORD PTR [ebp-0xc],0x0
c00014df:	74 18                	je     c00014f9 <sched_ZombieCatcher+0xff>
c00014e1:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00014e4:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c00014e7:	85 c0                	test   eax,eax
c00014e9:	74 0e                	je     c00014f9 <sched_ZombieCatcher+0xff>
c00014eb:	a1 8c 4b 00 c0       	mov    eax,ds:0xc0004b8c
c00014f0:	39 45 f4             	cmp    DWORD PTR [ebp-0xc],eax
c00014f3:	0f 85 18 ff ff ff    	jne    c0001411 <sched_ZombieCatcher+0x17>
c00014f9:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c00014fe:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c0001501:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
c0001508:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
c000150f:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c0001512:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
c0001515:	3d b9 3a 00 c0       	cmp    eax,0xc0003ab9
c000151a:	75 06                	jne    c0001522 <sched_ZombieCatcher+0x128>
c000151c:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c000151f:	89 45 dc             	mov    DWORD PTR [ebp-0x24],eax
c0001522:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c0001525:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
c0001528:	0f b6 40 08          	movzx  eax,BYTE PTR [eax+0x8]
c000152c:	84 c0                	test   al,al
c000152e:	74 04                	je     c0001534 <sched_ZombieCatcher+0x13a>
c0001530:	83 45 e8 01          	add    DWORD PTR [ebp-0x18],0x1
c0001534:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c0001537:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c000153a:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c000153d:	83 45 ec 01          	add    DWORD PTR [ebp-0x14],0x1
c0001541:	a1 88 4b 00 c0       	mov    eax,ds:0xc0004b88
c0001546:	39 45 f0             	cmp    DWORD PTR [ebp-0x10],eax
c0001549:	75 c4                	jne    c000150f <sched_ZombieCatcher+0x115>
c000154b:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000154e:	83 e8 01             	sub    eax,0x1
c0001551:	39 45 e8             	cmp    DWORD PTR [ebp-0x18],eax
c0001554:	75 05                	jne    c000155b <sched_ZombieCatcher+0x161>
c0001556:	e8 55 fe ff ff       	call   c00013b0 <sched_NoTasksLeftError>
c000155b:	fb                   	sti
c000155c:	e9 9f fe ff ff       	jmp    c0001400 <sched_ZombieCatcher+0x6>

c0001561 <inb>:
c0001561:	55                   	push   ebp
c0001562:	89 e5                	mov    ebp,esp
c0001564:	83 ec 14             	sub    esp,0x14
c0001567:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000156a:	66 89 45 ec          	mov    WORD PTR [ebp-0x14],ax
c000156e:	0f b7 45 ec          	movzx  eax,WORD PTR [ebp-0x14]
c0001572:	89 c2                	mov    edx,eax
c0001574:	ec                   	in     al,dx
c0001575:	88 45 ff             	mov    BYTE PTR [ebp-0x1],al
c0001578:	0f b6 45 ff          	movzx  eax,BYTE PTR [ebp-0x1]
c000157c:	c9                   	leave
c000157d:	c3                   	ret

c000157e <outb>:
c000157e:	55                   	push   ebp
c000157f:	89 e5                	mov    ebp,esp
c0001581:	83 ec 08             	sub    esp,0x8
c0001584:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c0001587:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c000158a:	66 89 55 fc          	mov    WORD PTR [ebp-0x4],dx
c000158e:	88 45 f8             	mov    BYTE PTR [ebp-0x8],al
c0001591:	0f b6 45 f8          	movzx  eax,BYTE PTR [ebp-0x8]
c0001595:	0f b7 55 fc          	movzx  edx,WORD PTR [ebp-0x4]
c0001599:	ee                   	out    dx,al
c000159a:	90                   	nop
c000159b:	c9                   	leave
c000159c:	c3                   	ret

c000159d <inw>:
c000159d:	55                   	push   ebp
c000159e:	89 e5                	mov    ebp,esp
c00015a0:	83 ec 14             	sub    esp,0x14
c00015a3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00015a6:	66 89 45 ec          	mov    WORD PTR [ebp-0x14],ax
c00015aa:	0f b7 45 ec          	movzx  eax,WORD PTR [ebp-0x14]
c00015ae:	89 c2                	mov    edx,eax
c00015b0:	66 ed                	in     ax,dx
c00015b2:	66 89 45 fe          	mov    WORD PTR [ebp-0x2],ax
c00015b6:	0f b7 45 fe          	movzx  eax,WORD PTR [ebp-0x2]
c00015ba:	c9                   	leave
c00015bb:	c3                   	ret

c00015bc <outw>:
c00015bc:	55                   	push   ebp
c00015bd:	89 e5                	mov    ebp,esp
c00015bf:	83 ec 08             	sub    esp,0x8
c00015c2:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
c00015c5:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00015c8:	66 89 55 fc          	mov    WORD PTR [ebp-0x4],dx
c00015cc:	66 89 45 f8          	mov    WORD PTR [ebp-0x8],ax
c00015d0:	0f b7 45 f8          	movzx  eax,WORD PTR [ebp-0x8]
c00015d4:	0f b7 55 fc          	movzx  edx,WORD PTR [ebp-0x4]
c00015d8:	66 ef                	out    dx,ax
c00015da:	90                   	nop
c00015db:	c9                   	leave
c00015dc:	c3                   	ret

c00015dd <io_wait>:
c00015dd:	55                   	push   ebp
c00015de:	89 e5                	mov    ebp,esp
c00015e0:	6a 00                	push   0x0
c00015e2:	68 80 00 00 00       	push   0x80
c00015e7:	e8 92 ff ff ff       	call   c000157e <outb>
c00015ec:	83 c4 08             	add    esp,0x8
c00015ef:	90                   	nop
c00015f0:	c9                   	leave
c00015f1:	c3                   	ret

c00015f2 <tty_get_current_handle>:
c00015f2:	55                   	push   ebp
c00015f3:	89 e5                	mov    ebp,esp
c00015f5:	a1 98 4b 00 c0       	mov    eax,ds:0xc0004b98
c00015fa:	5d                   	pop    ebp
c00015fb:	c3                   	ret

c00015fc <tty_set_current_handle>:
c00015fc:	55                   	push   ebp
c00015fd:	89 e5                	mov    ebp,esp
c00015ff:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001602:	a3 98 4b 00 c0       	mov    ds:0xc0004b98,eax
c0001607:	90                   	nop
c0001608:	5d                   	pop    ebp
c0001609:	c3                   	ret

c000160a <tty_get_new_handle>:
c000160a:	55                   	push   ebp
c000160b:	89 e5                	mov    ebp,esp
c000160d:	83 ec 18             	sub    esp,0x18
c0001610:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c0001615:	85 c0                	test   eax,eax
c0001617:	0f 85 99 00 00 00    	jne    c00016b6 <tty_get_new_handle+0xac>
c000161d:	83 ec 0c             	sub    esp,0xc
c0001620:	68 58 1f 00 00       	push   0x1f58
c0001625:	e8 a5 f7 ff ff       	call   c0000dcf <kmalloc>
c000162a:	83 c4 10             	add    esp,0x10
c000162d:	a3 94 4b 00 c0       	mov    ds:0xc0004b94,eax
c0001632:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c0001637:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
c000163d:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c0001642:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c0001646:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c000164b:	c6 40 11 00          	mov    BYTE PTR [eax+0x11],0x0
c000164f:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c0001654:	c7 40 14 00 00 00 00 	mov    DWORD PTR [eax+0x14],0x0
c000165b:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c0001660:	c7 40 0c 0f 00 00 00 	mov    DWORD PTR [eax+0xc],0xf
c0001667:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c000166c:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
c0001673:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
c000167a:	eb 16                	jmp    c0001692 <tty_get_new_handle+0x88>
c000167c:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c0001681:	8b 55 f4             	mov    edx,DWORD PTR [ebp-0xc]
c0001684:	83 c2 08             	add    edx,0x8
c0001687:	66 c7 44 50 08 20 0f 	mov    WORD PTR [eax+edx*2+0x8],0xf20
c000168e:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
c0001692:	81 7d f4 9f 0f 00 00 	cmp    DWORD PTR [ebp-0xc],0xf9f
c0001699:	7e e1                	jle    c000167c <tty_get_new_handle+0x72>
c000169b:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c00016a0:	83 ec 0c             	sub    esp,0xc
c00016a3:	50                   	push   eax
c00016a4:	e8 b4 1a 00 00       	call   c000315d <sc_request_show_tty>
c00016a9:	83 c4 10             	add    esp,0x10
c00016ac:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c00016b1:	e9 a5 00 00 00       	jmp    c000175b <tty_get_new_handle+0x151>
c00016b6:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c00016bb:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c00016be:	e9 8e 00 00 00       	jmp    c0001751 <tty_get_new_handle+0x147>
c00016c3:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00016c6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c00016c9:	85 c0                	test   eax,eax
c00016cb:	75 7b                	jne    c0001748 <tty_get_new_handle+0x13e>
c00016cd:	83 ec 0c             	sub    esp,0xc
c00016d0:	68 58 1f 00 00       	push   0x1f58
c00016d5:	e8 f5 f6 ff ff       	call   c0000dcf <kmalloc>
c00016da:	83 c4 10             	add    esp,0x10
c00016dd:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
c00016e0:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c00016e3:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c00016e6:	89 10                	mov    DWORD PTR [eax],edx
c00016e8:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c00016eb:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
c00016f2:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00016f5:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
c00016f8:	89 50 04             	mov    DWORD PTR [eax+0x4],edx
c00016fb:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c00016fe:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c0001702:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c0001705:	c6 40 11 00          	mov    BYTE PTR [eax+0x11],0x0
c0001709:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c000170c:	c7 40 0c 0f 00 00 00 	mov    DWORD PTR [eax+0xc],0xf
c0001713:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c0001716:	c7 40 14 00 00 00 00 	mov    DWORD PTR [eax+0x14],0x0
c000171d:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
c0001724:	eb 14                	jmp    c000173a <tty_get_new_handle+0x130>
c0001726:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c0001729:	8b 55 ec             	mov    edx,DWORD PTR [ebp-0x14]
c000172c:	83 c2 08             	add    edx,0x8
c000172f:	66 c7 44 50 08 20 0f 	mov    WORD PTR [eax+edx*2+0x8],0xf20
c0001736:	83 45 ec 01          	add    DWORD PTR [ebp-0x14],0x1
c000173a:	81 7d ec 9f 0f 00 00 	cmp    DWORD PTR [ebp-0x14],0xf9f
c0001741:	7e e3                	jle    c0001726 <tty_get_new_handle+0x11c>
c0001743:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c0001746:	eb 13                	jmp    c000175b <tty_get_new_handle+0x151>
c0001748:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c000174b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c000174e:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c0001751:	83 7d f0 00          	cmp    DWORD PTR [ebp-0x10],0x0
c0001755:	0f 85 68 ff ff ff    	jne    c00016c3 <tty_get_new_handle+0xb9>
c000175b:	c9                   	leave
c000175c:	c3                   	ret

c000175d <tty_release_handle>:
c000175d:	55                   	push   ebp
c000175e:	89 e5                	mov    ebp,esp
c0001760:	83 ec 10             	sub    esp,0x10
c0001763:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001766:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c0001769:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c000176c:	8b 00                	mov    eax,DWORD PTR [eax]
c000176e:	85 c0                	test   eax,eax
c0001770:	74 0e                	je     c0001780 <tty_release_handle+0x23>
c0001772:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0001775:	8b 00                	mov    eax,DWORD PTR [eax]
c0001777:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c000177a:	8b 52 04             	mov    edx,DWORD PTR [edx+0x4]
c000177d:	89 50 04             	mov    DWORD PTR [eax+0x4],edx
c0001780:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0001783:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c0001786:	85 c0                	test   eax,eax
c0001788:	74 0d                	je     c0001797 <tty_release_handle+0x3a>
c000178a:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c000178d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c0001790:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0001793:	8b 12                	mov    edx,DWORD PTR [edx]
c0001795:	89 10                	mov    DWORD PTR [eax],edx
c0001797:	a1 94 4b 00 c0       	mov    eax,ds:0xc0004b94
c000179c:	39 45 f8             	cmp    DWORD PTR [ebp-0x8],eax
c000179f:	75 0b                	jne    c00017ac <tty_release_handle+0x4f>
c00017a1:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c00017a4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c00017a7:	a3 94 4b 00 c0       	mov    ds:0xc0004b94,eax
c00017ac:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c00017b3:	eb 14                	jmp    c00017c9 <tty_release_handle+0x6c>
c00017b5:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c00017b8:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
c00017bb:	83 c2 08             	add    edx,0x8
c00017be:	66 c7 44 50 08 00 00 	mov    WORD PTR [eax+edx*2+0x8],0x0
c00017c5:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c00017c9:	81 7d fc 9f 0f 00 00 	cmp    DWORD PTR [ebp-0x4],0xf9f
c00017d0:	7e e3                	jle    c00017b5 <tty_release_handle+0x58>
c00017d2:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c00017d5:	25 00 f0 ff ff       	and    eax,0xfffff000
c00017da:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c00017dd:	90                   	nop
c00017de:	c9                   	leave
c00017df:	c3                   	ret

c00017e0 <tty_print_char>:
c00017e0:	55                   	push   ebp
c00017e1:	89 e5                	mov    ebp,esp
c00017e3:	83 ec 14             	sub    esp,0x14
c00017e6:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00017e9:	88 45 ec             	mov    BYTE PTR [ebp-0x14],al
c00017ec:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00017ef:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c00017f2:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
c00017f5:	01 c2                	add    edx,eax
c00017f7:	89 d0                	mov    eax,edx
c00017f9:	c1 e0 02             	shl    eax,0x2
c00017fc:	01 d0                	add    eax,edx
c00017fe:	c1 e0 04             	shl    eax,0x4
c0001801:	89 c2                	mov    edx,eax
c0001803:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001806:	01 d0                	add    eax,edx
c0001808:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c000180b:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
c000180e:	83 e0 f0             	and    eax,0xfffffff0
c0001811:	89 c2                	mov    edx,eax
c0001813:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
c0001816:	09 d0                	or     eax,edx
c0001818:	88 45 fb             	mov    BYTE PTR [ebp-0x5],al
c000181b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000181e:	83 c0 18             	add    eax,0x18
c0001821:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0001824:	0f b6 45 fb          	movzx  eax,BYTE PTR [ebp-0x5]
c0001828:	c1 e0 08             	shl    eax,0x8
c000182b:	89 c2                	mov    edx,eax
c000182d:	66 0f be 45 ec       	movsx  ax,BYTE PTR [ebp-0x14]
c0001832:	09 d0                	or     eax,edx
c0001834:	66 89 45 f2          	mov    WORD PTR [ebp-0xe],ax
c0001838:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000183b:	8d 14 00             	lea    edx,[eax+eax*1]
c000183e:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0001841:	01 c2                	add    edx,eax
c0001843:	0f b7 45 f2          	movzx  eax,WORD PTR [ebp-0xe]
c0001847:	66 89 02             	mov    WORD PTR [edx],ax
c000184a:	90                   	nop
c000184b:	c9                   	leave
c000184c:	c3                   	ret

c000184d <tty_print_string>:
c000184d:	55                   	push   ebp
c000184e:	89 e5                	mov    ebp,esp
c0001850:	83 ec 20             	sub    esp,0x20
c0001853:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
c0001856:	89 d0                	mov    eax,edx
c0001858:	c1 e0 02             	shl    eax,0x2
c000185b:	01 d0                	add    eax,edx
c000185d:	c1 e0 04             	shl    eax,0x4
c0001860:	89 c2                	mov    edx,eax
c0001862:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001865:	01 d0                	add    eax,edx
c0001867:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c000186a:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
c000186d:	83 e0 f0             	and    eax,0xfffffff0
c0001870:	89 c2                	mov    edx,eax
c0001872:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
c0001875:	09 d0                	or     eax,edx
c0001877:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
c000187a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000187d:	83 c0 18             	add    eax,0x18
c0001880:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c0001883:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
c000188a:	eb 6a                	jmp    c00018f6 <tty_print_string+0xa9>
c000188c:	0f b6 45 f7          	movzx  eax,BYTE PTR [ebp-0x9]
c0001890:	c1 e0 08             	shl    eax,0x8
c0001893:	89 c1                	mov    ecx,eax
c0001895:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0001898:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c000189b:	01 d0                	add    eax,edx
c000189d:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c00018a0:	66 98                	cbw
c00018a2:	09 c8                	or     eax,ecx
c00018a4:	66 89 45 ee          	mov    WORD PTR [ebp-0x12],ax
c00018a8:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c00018ab:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00018ae:	01 d0                	add    eax,edx
c00018b0:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c00018b3:	3c 0a                	cmp    al,0xa
c00018b5:	74 1d                	je     c00018d4 <tty_print_string+0x87>
c00018b7:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c00018ba:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00018bd:	01 d0                	add    eax,edx
c00018bf:	8d 14 00             	lea    edx,[eax+eax*1]
c00018c2:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00018c5:	01 c2                	add    edx,eax
c00018c7:	0f b7 45 ee          	movzx  eax,WORD PTR [ebp-0x12]
c00018cb:	66 89 02             	mov    WORD PTR [edx],ax
c00018ce:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
c00018d2:	eb 22                	jmp    c00018f6 <tty_print_string+0xa9>
c00018d4:	83 45 14 01          	add    DWORD PTR [ebp+0x14],0x1
c00018d8:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
c00018db:	89 d0                	mov    eax,edx
c00018dd:	c1 e0 02             	shl    eax,0x2
c00018e0:	01 d0                	add    eax,edx
c00018e2:	c1 e0 04             	shl    eax,0x4
c00018e5:	89 c2                	mov    edx,eax
c00018e7:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c00018ea:	29 c2                	sub    edx,eax
c00018ec:	8d 42 ff             	lea    eax,[edx-0x1]
c00018ef:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c00018f2:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
c00018f6:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c00018f9:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00018fc:	01 d0                	add    eax,edx
c00018fe:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001901:	84 c0                	test   al,al
c0001903:	75 87                	jne    c000188c <tty_print_string+0x3f>
c0001905:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0001908:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000190b:	8d 0c 02             	lea    ecx,[edx+eax*1]
c000190e:	ba cd cc cc cc       	mov    edx,0xcccccccd
c0001913:	89 c8                	mov    eax,ecx
c0001915:	f7 e2                	mul    edx
c0001917:	c1 ea 06             	shr    edx,0x6
c000191a:	89 d0                	mov    eax,edx
c000191c:	c1 e0 02             	shl    eax,0x2
c000191f:	01 d0                	add    eax,edx
c0001921:	c1 e0 04             	shl    eax,0x4
c0001924:	29 c1                	sub    ecx,eax
c0001926:	89 ca                	mov    edx,ecx
c0001928:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000192b:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c000192e:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
c0001931:	ba 67 66 66 66       	mov    edx,0x66666667
c0001936:	89 c8                	mov    eax,ecx
c0001938:	f7 ea                	imul   edx
c000193a:	c1 fa 05             	sar    edx,0x5
c000193d:	89 c8                	mov    eax,ecx
c000193f:	c1 f8 1f             	sar    eax,0x1f
c0001942:	29 c2                	sub    edx,eax
c0001944:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
c0001947:	01 c2                	add    edx,eax
c0001949:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000194c:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c000194f:	eb 1f                	jmp    c0001970 <tty_print_string+0x123>
c0001951:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001954:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0001958:	8d 50 ff             	lea    edx,[eax-0x1]
c000195b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000195e:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c0001961:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001964:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c0001967:	8d 50 01             	lea    edx,[eax+0x1]
c000196a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000196d:	89 50 14             	mov    DWORD PTR [eax+0x14],edx
c0001970:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001973:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0001977:	3c 18                	cmp    al,0x18
c0001979:	77 d6                	ja     c0001951 <tty_print_string+0x104>
c000197b:	90                   	nop
c000197c:	90                   	nop
c000197d:	c9                   	leave
c000197e:	c3                   	ret

c000197f <tty_print_hex>:
c000197f:	55                   	push   ebp
c0001980:	89 e5                	mov    ebp,esp
c0001982:	83 ec 20             	sub    esp,0x20
c0001985:	a1 28 3f 00 c0       	mov    eax,ds:0xc0003f28
c000198a:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c000198d:	c1 ea 1c             	shr    edx,0x1c
c0001990:	01 d0                	add    eax,edx
c0001992:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c0001995:	a1 28 3f 00 c0       	mov    eax,ds:0xc0003f28
c000199a:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c000199d:	c1 ea 18             	shr    edx,0x18
c00019a0:	83 e2 0f             	and    edx,0xf
c00019a3:	01 d0                	add    eax,edx
c00019a5:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c00019a8:	a1 28 3f 00 c0       	mov    eax,ds:0xc0003f28
c00019ad:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c00019b0:	c1 ea 14             	shr    edx,0x14
c00019b3:	83 e2 0f             	and    edx,0xf
c00019b6:	01 d0                	add    eax,edx
c00019b8:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c00019bb:	a1 28 3f 00 c0       	mov    eax,ds:0xc0003f28
c00019c0:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c00019c3:	c1 ea 10             	shr    edx,0x10
c00019c6:	83 e2 0f             	and    edx,0xf
c00019c9:	01 d0                	add    eax,edx
c00019cb:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c00019ce:	a1 28 3f 00 c0       	mov    eax,ds:0xc0003f28
c00019d3:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c00019d6:	c1 ea 0c             	shr    edx,0xc
c00019d9:	83 e2 0f             	and    edx,0xf
c00019dc:	01 d0                	add    eax,edx
c00019de:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c00019e1:	a1 28 3f 00 c0       	mov    eax,ds:0xc0003f28
c00019e6:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c00019e9:	c1 ea 08             	shr    edx,0x8
c00019ec:	83 e2 0f             	and    edx,0xf
c00019ef:	01 d0                	add    eax,edx
c00019f1:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
c00019f4:	a1 28 3f 00 c0       	mov    eax,ds:0xc0003f28
c00019f9:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c00019fc:	c1 ea 04             	shr    edx,0x4
c00019ff:	83 e2 0f             	and    edx,0xf
c0001a02:	01 d0                	add    eax,edx
c0001a04:	89 45 e4             	mov    DWORD PTR [ebp-0x1c],eax
c0001a07:	a1 28 3f 00 c0       	mov    eax,ds:0xc0003f28
c0001a0c:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c0001a0f:	83 e2 0f             	and    edx,0xf
c0001a12:	01 d0                	add    eax,edx
c0001a14:	89 45 e0             	mov    DWORD PTR [ebp-0x20],eax
c0001a17:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001a1a:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001a1d:	0f be c0             	movsx  eax,al
c0001a20:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001a23:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001a26:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001a29:	ff 75 10             	push   DWORD PTR [ebp+0x10]
c0001a2c:	50                   	push   eax
c0001a2d:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001a30:	e8 ab fd ff ff       	call   c00017e0 <tty_print_char>
c0001a35:	83 c4 18             	add    esp,0x18
c0001a38:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001a3b:	8d 50 01             	lea    edx,[eax+0x1]
c0001a3e:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0001a41:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001a44:	0f be c0             	movsx  eax,al
c0001a47:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001a4a:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001a4d:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001a50:	52                   	push   edx
c0001a51:	50                   	push   eax
c0001a52:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001a55:	e8 86 fd ff ff       	call   c00017e0 <tty_print_char>
c0001a5a:	83 c4 18             	add    esp,0x18
c0001a5d:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001a60:	8d 50 02             	lea    edx,[eax+0x2]
c0001a63:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0001a66:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001a69:	0f be c0             	movsx  eax,al
c0001a6c:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001a6f:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001a72:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001a75:	52                   	push   edx
c0001a76:	50                   	push   eax
c0001a77:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001a7a:	e8 61 fd ff ff       	call   c00017e0 <tty_print_char>
c0001a7f:	83 c4 18             	add    esp,0x18
c0001a82:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001a85:	8d 50 03             	lea    edx,[eax+0x3]
c0001a88:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c0001a8b:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001a8e:	0f be c0             	movsx  eax,al
c0001a91:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001a94:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001a97:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001a9a:	52                   	push   edx
c0001a9b:	50                   	push   eax
c0001a9c:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001a9f:	e8 3c fd ff ff       	call   c00017e0 <tty_print_char>
c0001aa4:	83 c4 18             	add    esp,0x18
c0001aa7:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001aaa:	8d 50 04             	lea    edx,[eax+0x4]
c0001aad:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001ab0:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001ab3:	0f be c0             	movsx  eax,al
c0001ab6:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001ab9:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001abc:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001abf:	52                   	push   edx
c0001ac0:	50                   	push   eax
c0001ac1:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001ac4:	e8 17 fd ff ff       	call   c00017e0 <tty_print_char>
c0001ac9:	83 c4 18             	add    esp,0x18
c0001acc:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001acf:	8d 50 05             	lea    edx,[eax+0x5]
c0001ad2:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c0001ad5:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001ad8:	0f be c0             	movsx  eax,al
c0001adb:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001ade:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001ae1:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001ae4:	52                   	push   edx
c0001ae5:	50                   	push   eax
c0001ae6:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001ae9:	e8 f2 fc ff ff       	call   c00017e0 <tty_print_char>
c0001aee:	83 c4 18             	add    esp,0x18
c0001af1:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001af4:	8d 50 06             	lea    edx,[eax+0x6]
c0001af7:	8b 45 e4             	mov    eax,DWORD PTR [ebp-0x1c]
c0001afa:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001afd:	0f be c0             	movsx  eax,al
c0001b00:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001b03:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001b06:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001b09:	52                   	push   edx
c0001b0a:	50                   	push   eax
c0001b0b:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001b0e:	e8 cd fc ff ff       	call   c00017e0 <tty_print_char>
c0001b13:	83 c4 18             	add    esp,0x18
c0001b16:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001b19:	8d 50 07             	lea    edx,[eax+0x7]
c0001b1c:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
c0001b1f:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001b22:	0f be c0             	movsx  eax,al
c0001b25:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001b28:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001b2b:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001b2e:	52                   	push   edx
c0001b2f:	50                   	push   eax
c0001b30:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001b33:	e8 a8 fc ff ff       	call   c00017e0 <tty_print_char>
c0001b38:	83 c4 18             	add    esp,0x18
c0001b3b:	90                   	nop
c0001b3c:	c9                   	leave
c0001b3d:	c3                   	ret

c0001b3e <tty_print_bin>:
c0001b3e:	55                   	push   ebp
c0001b3f:	89 e5                	mov    ebp,esp
c0001b41:	83 ec 14             	sub    esp,0x14
c0001b44:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0001b47:	88 45 ec             	mov    BYTE PTR [ebp-0x14],al
c0001b4a:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0001b51:	eb 62                	jmp    c0001bb5 <tty_print_bin+0x77>
c0001b53:	c6 45 fb 00          	mov    BYTE PTR [ebp-0x5],0x0
c0001b57:	0f b6 55 ec          	movzx  edx,BYTE PTR [ebp-0x14]
c0001b5b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001b5e:	89 c1                	mov    ecx,eax
c0001b60:	d3 fa                	sar    edx,cl
c0001b62:	89 d0                	mov    eax,edx
c0001b64:	83 e0 01             	and    eax,0x1
c0001b67:	85 c0                	test   eax,eax
c0001b69:	74 24                	je     c0001b8f <tty_print_bin+0x51>
c0001b6b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001b6e:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
c0001b71:	29 c2                	sub    edx,eax
c0001b73:	8d 42 07             	lea    eax,[edx+0x7]
c0001b76:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001b79:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001b7c:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001b7f:	50                   	push   eax
c0001b80:	6a 31                	push   0x31
c0001b82:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001b85:	e8 56 fc ff ff       	call   c00017e0 <tty_print_char>
c0001b8a:	83 c4 18             	add    esp,0x18
c0001b8d:	eb 22                	jmp    c0001bb1 <tty_print_bin+0x73>
c0001b8f:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001b92:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
c0001b95:	29 c2                	sub    edx,eax
c0001b97:	8d 42 07             	lea    eax,[edx+0x7]
c0001b9a:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001b9d:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001ba0:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001ba3:	50                   	push   eax
c0001ba4:	6a 30                	push   0x30
c0001ba6:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001ba9:	e8 32 fc ff ff       	call   c00017e0 <tty_print_char>
c0001bae:	83 c4 18             	add    esp,0x18
c0001bb1:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0001bb5:	83 7d fc 07          	cmp    DWORD PTR [ebp-0x4],0x7
c0001bb9:	7e 98                	jle    c0001b53 <tty_print_bin+0x15>
c0001bbb:	90                   	nop
c0001bbc:	90                   	nop
c0001bbd:	c9                   	leave
c0001bbe:	c3                   	ret

c0001bbf <tty_print_int_bin>:
c0001bbf:	55                   	push   ebp
c0001bc0:	89 e5                	mov    ebp,esp
c0001bc2:	83 ec 10             	sub    esp,0x10
c0001bc5:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0001bcc:	eb 61                	jmp    c0001c2f <tty_print_int_bin+0x70>
c0001bce:	c6 45 fb 00          	mov    BYTE PTR [ebp-0x5],0x0
c0001bd2:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001bd5:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c0001bd8:	89 c1                	mov    ecx,eax
c0001bda:	d3 ea                	shr    edx,cl
c0001bdc:	89 d0                	mov    eax,edx
c0001bde:	83 e0 01             	and    eax,0x1
c0001be1:	85 c0                	test   eax,eax
c0001be3:	74 24                	je     c0001c09 <tty_print_int_bin+0x4a>
c0001be5:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001be8:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
c0001beb:	29 c2                	sub    edx,eax
c0001bed:	8d 42 1f             	lea    eax,[edx+0x1f]
c0001bf0:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001bf3:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001bf6:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001bf9:	50                   	push   eax
c0001bfa:	6a 31                	push   0x31
c0001bfc:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001bff:	e8 dc fb ff ff       	call   c00017e0 <tty_print_char>
c0001c04:	83 c4 18             	add    esp,0x18
c0001c07:	eb 22                	jmp    c0001c2b <tty_print_int_bin+0x6c>
c0001c09:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001c0c:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
c0001c0f:	29 c2                	sub    edx,eax
c0001c11:	8d 42 1f             	lea    eax,[edx+0x1f]
c0001c14:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001c17:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001c1a:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001c1d:	50                   	push   eax
c0001c1e:	6a 30                	push   0x30
c0001c20:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001c23:	e8 b8 fb ff ff       	call   c00017e0 <tty_print_char>
c0001c28:	83 c4 18             	add    esp,0x18
c0001c2b:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0001c2f:	83 7d fc 1f          	cmp    DWORD PTR [ebp-0x4],0x1f
c0001c33:	7e 99                	jle    c0001bce <tty_print_int_bin+0xf>
c0001c35:	90                   	nop
c0001c36:	90                   	nop
c0001c37:	c9                   	leave
c0001c38:	c3                   	ret

c0001c39 <tty_print_int>:
c0001c39:	55                   	push   ebp
c0001c3a:	89 e5                	mov    ebp,esp
c0001c3c:	83 ec 20             	sub    esp,0x20
c0001c3f:	c7 45 eb 00 00 00 00 	mov    DWORD PTR [ebp-0x15],0x0
c0001c46:	c7 45 ef 00 00 00 00 	mov    DWORD PTR [ebp-0x11],0x0
c0001c4d:	c7 45 f3 00 00 00 00 	mov    DWORD PTR [ebp-0xd],0x0
c0001c54:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0001c5b:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
c0001c5e:	ba cd cc cc cc       	mov    edx,0xcccccccd
c0001c63:	89 c8                	mov    eax,ecx
c0001c65:	f7 e2                	mul    edx
c0001c67:	c1 ea 03             	shr    edx,0x3
c0001c6a:	89 d0                	mov    eax,edx
c0001c6c:	c1 e0 02             	shl    eax,0x2
c0001c6f:	01 d0                	add    eax,edx
c0001c71:	01 c0                	add    eax,eax
c0001c73:	29 c1                	sub    ecx,eax
c0001c75:	89 ca                	mov    edx,ecx
c0001c77:	89 d0                	mov    eax,edx
c0001c79:	8d 48 30             	lea    ecx,[eax+0x30]
c0001c7c:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001c7f:	8d 50 01             	lea    edx,[eax+0x1]
c0001c82:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
c0001c85:	89 ca                	mov    edx,ecx
c0001c87:	88 54 05 eb          	mov    BYTE PTR [ebp+eax*1-0x15],dl
c0001c8b:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0001c8e:	ba cd cc cc cc       	mov    edx,0xcccccccd
c0001c93:	f7 e2                	mul    edx
c0001c95:	89 d0                	mov    eax,edx
c0001c97:	c1 e8 03             	shr    eax,0x3
c0001c9a:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
c0001c9d:	83 7d 0c 00          	cmp    DWORD PTR [ebp+0xc],0x0
c0001ca1:	75 b8                	jne    c0001c5b <tty_print_int+0x22>
c0001ca3:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
c0001caa:	eb 3b                	jmp    c0001ce7 <tty_print_int+0xae>
c0001cac:	8d 55 eb             	lea    edx,[ebp-0x15]
c0001caf:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0001cb2:	01 d0                	add    eax,edx
c0001cb4:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001cb7:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
c0001cba:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001cbd:	83 e8 01             	sub    eax,0x1
c0001cc0:	2b 45 f8             	sub    eax,DWORD PTR [ebp-0x8]
c0001cc3:	0f b6 44 05 eb       	movzx  eax,BYTE PTR [ebp+eax*1-0x15]
c0001cc8:	8d 4d eb             	lea    ecx,[ebp-0x15]
c0001ccb:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0001cce:	01 ca                	add    edx,ecx
c0001cd0:	88 02                	mov    BYTE PTR [edx],al
c0001cd2:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001cd5:	83 e8 01             	sub    eax,0x1
c0001cd8:	2b 45 f8             	sub    eax,DWORD PTR [ebp-0x8]
c0001cdb:	0f b6 55 f7          	movzx  edx,BYTE PTR [ebp-0x9]
c0001cdf:	88 54 05 eb          	mov    BYTE PTR [ebp+eax*1-0x15],dl
c0001ce3:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
c0001ce7:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001cea:	89 c2                	mov    edx,eax
c0001cec:	c1 ea 1f             	shr    edx,0x1f
c0001cef:	01 d0                	add    eax,edx
c0001cf1:	d1 f8                	sar    eax,1
c0001cf3:	39 45 f8             	cmp    DWORD PTR [ebp-0x8],eax
c0001cf6:	7c b4                	jl     c0001cac <tty_print_int+0x73>
c0001cf8:	ff 75 1c             	push   DWORD PTR [ebp+0x1c]
c0001cfb:	ff 75 18             	push   DWORD PTR [ebp+0x18]
c0001cfe:	ff 75 14             	push   DWORD PTR [ebp+0x14]
c0001d01:	ff 75 10             	push   DWORD PTR [ebp+0x10]
c0001d04:	8d 45 eb             	lea    eax,[ebp-0x15]
c0001d07:	50                   	push   eax
c0001d08:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0001d0b:	e8 3d fb ff ff       	call   c000184d <tty_print_string>
c0001d10:	83 c4 18             	add    esp,0x18
c0001d13:	90                   	nop
c0001d14:	c9                   	leave
c0001d15:	c3                   	ret

c0001d16 <tty_clear>:
c0001d16:	55                   	push   ebp
c0001d17:	89 e5                	mov    ebp,esp
c0001d19:	83 ec 10             	sub    esp,0x10
c0001d1c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001d1f:	83 c0 18             	add    eax,0x18
c0001d22:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c0001d25:	66 c7 45 f6 20 0f    	mov    WORD PTR [ebp-0xa],0xf20
c0001d2b:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0001d32:	eb 16                	jmp    c0001d4a <tty_clear+0x34>
c0001d34:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001d37:	8d 14 00             	lea    edx,[eax+eax*1]
c0001d3a:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0001d3d:	01 c2                	add    edx,eax
c0001d3f:	0f b7 45 f6          	movzx  eax,WORD PTR [ebp-0xa]
c0001d43:	66 89 02             	mov    WORD PTR [edx],ax
c0001d46:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0001d4a:	81 7d fc cf 07 00 00 	cmp    DWORD PTR [ebp-0x4],0x7cf
c0001d51:	7e e1                	jle    c0001d34 <tty_clear+0x1e>
c0001d53:	90                   	nop
c0001d54:	90                   	nop
c0001d55:	c9                   	leave
c0001d56:	c3                   	ret

c0001d57 <tty_clear_color>:
c0001d57:	55                   	push   ebp
c0001d58:	89 e5                	mov    ebp,esp
c0001d5a:	83 ec 18             	sub    esp,0x18
c0001d5d:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c0001d60:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0001d63:	88 55 ec             	mov    BYTE PTR [ebp-0x14],dl
c0001d66:	88 45 e8             	mov    BYTE PTR [ebp-0x18],al
c0001d69:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001d6c:	83 c0 18             	add    eax,0x18
c0001d6f:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c0001d72:	0f b6 45 ec          	movzx  eax,BYTE PTR [ebp-0x14]
c0001d76:	c1 e0 04             	shl    eax,0x4
c0001d79:	89 c2                	mov    edx,eax
c0001d7b:	0f b6 45 e8          	movzx  eax,BYTE PTR [ebp-0x18]
c0001d7f:	09 d0                	or     eax,edx
c0001d81:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
c0001d84:	0f b6 45 f7          	movzx  eax,BYTE PTR [ebp-0x9]
c0001d88:	c1 e0 08             	shl    eax,0x8
c0001d8b:	83 c8 20             	or     eax,0x20
c0001d8e:	66 89 45 f4          	mov    WORD PTR [ebp-0xc],ax
c0001d92:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0001d99:	eb 16                	jmp    c0001db1 <tty_clear_color+0x5a>
c0001d9b:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0001d9e:	8d 14 00             	lea    edx,[eax+eax*1]
c0001da1:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0001da4:	01 c2                	add    edx,eax
c0001da6:	0f b7 45 f4          	movzx  eax,WORD PTR [ebp-0xc]
c0001daa:	66 89 02             	mov    WORD PTR [edx],ax
c0001dad:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
c0001db1:	81 7d fc 0f 27 00 00 	cmp    DWORD PTR [ebp-0x4],0x270f
c0001db8:	7e e1                	jle    c0001d9b <tty_clear_color+0x44>
c0001dba:	90                   	nop
c0001dbb:	90                   	nop
c0001dbc:	c9                   	leave
c0001dbd:	c3                   	ret

c0001dbe <kprintf>:
c0001dbe:	55                   	push   ebp
c0001dbf:	89 e5                	mov    ebp,esp
c0001dc1:	57                   	push   edi
c0001dc2:	56                   	push   esi
c0001dc3:	53                   	push   ebx
c0001dc4:	83 ec 20             	sub    esp,0x20
c0001dc7:	e8 26 f8 ff ff       	call   c00015f2 <tty_get_current_handle>
c0001dcc:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c0001dcf:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001dd2:	0f b6 40 08          	movzx  eax,BYTE PTR [eax+0x8]
c0001dd6:	84 c0                	test   al,al
c0001dd8:	0f 85 2e 05 00 00    	jne    c000230c <kprintf+0x54e>
c0001dde:	8d 45 0c             	lea    eax,[ebp+0xc]
c0001de1:	89 45 e0             	mov    DWORD PTR [ebp-0x20],eax
c0001de4:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
c0001de8:	0f 84 21 05 00 00    	je     c000230f <kprintf+0x551>
c0001dee:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001df1:	c6 40 08 01          	mov    BYTE PTR [eax+0x8],0x1
c0001df5:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
c0001dfc:	e9 95 04 00 00       	jmp    c0002296 <kprintf+0x4d8>
c0001e01:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
c0001e08:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c0001e0b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001e0e:	01 d0                	add    eax,edx
c0001e10:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001e13:	3c 25                	cmp    al,0x25
c0001e15:	0f 84 8c 01 00 00    	je     c0001fa7 <kprintf+0x1e9>
c0001e1b:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c0001e1e:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001e21:	01 d0                	add    eax,edx
c0001e23:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001e26:	0f be c0             	movsx  eax,al
c0001e29:	83 f8 0a             	cmp    eax,0xa
c0001e2c:	74 18                	je     c0001e46 <kprintf+0x88>
c0001e2e:	83 f8 0a             	cmp    eax,0xa
c0001e31:	0f 8f f7 00 00 00    	jg     c0001f2e <kprintf+0x170>
c0001e37:	83 f8 08             	cmp    eax,0x8
c0001e3a:	74 26                	je     c0001e62 <kprintf+0xa4>
c0001e3c:	83 f8 09             	cmp    eax,0x9
c0001e3f:	74 6c                	je     c0001ead <kprintf+0xef>
c0001e41:	e9 e8 00 00 00       	jmp    c0001f2e <kprintf+0x170>
c0001e46:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001e49:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0001e4d:	8d 50 01             	lea    edx,[eax+0x1]
c0001e50:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001e53:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c0001e56:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001e59:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c0001e5d:	e9 30 04 00 00       	jmp    c0002292 <kprintf+0x4d4>
c0001e62:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001e65:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0001e69:	0f b6 c8             	movzx  ecx,al
c0001e6c:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001e6f:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c0001e72:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001e75:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0001e79:	0f b6 c0             	movzx  eax,al
c0001e7c:	01 c2                	add    edx,eax
c0001e7e:	89 d0                	mov    eax,edx
c0001e80:	c1 e0 02             	shl    eax,0x2
c0001e83:	01 d0                	add    eax,edx
c0001e85:	c1 e0 04             	shl    eax,0x4
c0001e88:	8d 14 01             	lea    edx,[ecx+eax*1]
c0001e8b:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001e8e:	83 c2 08             	add    edx,0x8
c0001e91:	66 c7 44 50 08 20 0f 	mov    WORD PTR [eax+edx*2+0x8],0xf20
c0001e98:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001e9b:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0001e9f:	8d 50 fe             	lea    edx,[eax-0x2]
c0001ea2:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001ea5:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c0001ea8:	e9 e5 03 00 00       	jmp    c0002292 <kprintf+0x4d4>
c0001ead:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001eb0:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0001eb4:	0f b6 c8             	movzx  ecx,al
c0001eb7:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001eba:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c0001ebd:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001ec0:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0001ec4:	0f b6 c0             	movzx  eax,al
c0001ec7:	01 c2                	add    edx,eax
c0001ec9:	89 d0                	mov    eax,edx
c0001ecb:	c1 e0 02             	shl    eax,0x2
c0001ece:	01 d0                	add    eax,edx
c0001ed0:	c1 e0 04             	shl    eax,0x4
c0001ed3:	8d 14 01             	lea    edx,[ecx+eax*1]
c0001ed6:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001ed9:	83 c2 08             	add    edx,0x8
c0001edc:	66 c7 44 50 08 20 0f 	mov    WORD PTR [eax+edx*2+0x8],0xf20
c0001ee3:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001ee6:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0001eea:	0f b6 c8             	movzx  ecx,al
c0001eed:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001ef0:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c0001ef3:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001ef6:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0001efa:	0f b6 c0             	movzx  eax,al
c0001efd:	01 c2                	add    edx,eax
c0001eff:	89 d0                	mov    eax,edx
c0001f01:	c1 e0 02             	shl    eax,0x2
c0001f04:	01 d0                	add    eax,edx
c0001f06:	c1 e0 04             	shl    eax,0x4
c0001f09:	8d 14 01             	lea    edx,[ecx+eax*1]
c0001f0c:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f0f:	83 c2 08             	add    edx,0x8
c0001f12:	66 c7 44 50 08 20 0f 	mov    WORD PTR [eax+edx*2+0x8],0xf20
c0001f19:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f1c:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0001f20:	8d 50 02             	lea    edx,[eax+0x2]
c0001f23:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f26:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c0001f29:	e9 64 03 00 00       	jmp    c0002292 <kprintf+0x4d4>
c0001f2e:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f31:	8b 70 0c             	mov    esi,DWORD PTR [eax+0xc]
c0001f34:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f37:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c0001f3a:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f3d:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0001f41:	0f b6 c8             	movzx  ecx,al
c0001f44:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f47:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0001f4b:	0f b6 d0             	movzx  edx,al
c0001f4e:	8b 7d f0             	mov    edi,DWORD PTR [ebp-0x10]
c0001f51:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001f54:	01 f8                	add    eax,edi
c0001f56:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001f59:	0f be c0             	movsx  eax,al
c0001f5c:	56                   	push   esi
c0001f5d:	53                   	push   ebx
c0001f5e:	51                   	push   ecx
c0001f5f:	52                   	push   edx
c0001f60:	50                   	push   eax
c0001f61:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c0001f64:	e8 77 f8 ff ff       	call   c00017e0 <tty_print_char>
c0001f69:	83 c4 18             	add    esp,0x18
c0001f6c:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f6f:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0001f73:	8d 50 01             	lea    edx,[eax+0x1]
c0001f76:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f79:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c0001f7c:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f7f:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0001f83:	3c 4f                	cmp    al,0x4f
c0001f85:	0f 86 fa 02 00 00    	jbe    c0002285 <kprintf+0x4c7>
c0001f8b:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f8e:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c0001f92:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f95:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0001f99:	8d 50 01             	lea    edx,[eax+0x1]
c0001f9c:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0001f9f:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c0001fa2:	e9 de 02 00 00       	jmp    c0002285 <kprintf+0x4c7>
c0001fa7:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
c0001fab:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c0001fae:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0001fb1:	01 d0                	add    eax,edx
c0001fb3:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0001fb6:	0f be c0             	movsx  eax,al
c0001fb9:	83 f8 78             	cmp    eax,0x78
c0001fbc:	0f 84 c5 01 00 00    	je     c0002187 <kprintf+0x3c9>
c0001fc2:	83 f8 78             	cmp    eax,0x78
c0001fc5:	0f 8f 7a 02 00 00    	jg     c0002245 <kprintf+0x487>
c0001fcb:	83 f8 75             	cmp    eax,0x75
c0001fce:	0f 84 3e 01 00 00    	je     c0002112 <kprintf+0x354>
c0001fd4:	83 f8 75             	cmp    eax,0x75
c0001fd7:	0f 8f 68 02 00 00    	jg     c0002245 <kprintf+0x487>
c0001fdd:	83 f8 73             	cmp    eax,0x73
c0001fe0:	0f 84 1d 02 00 00    	je     c0002203 <kprintf+0x445>
c0001fe6:	83 f8 73             	cmp    eax,0x73
c0001fe9:	0f 8f 56 02 00 00    	jg     c0002245 <kprintf+0x487>
c0001fef:	83 f8 69             	cmp    eax,0x69
c0001ff2:	0f 84 1a 01 00 00    	je     c0002112 <kprintf+0x354>
c0001ff8:	83 f8 69             	cmp    eax,0x69
c0001ffb:	0f 8f 44 02 00 00    	jg     c0002245 <kprintf+0x487>
c0002001:	83 f8 64             	cmp    eax,0x64
c0002004:	0f 84 08 01 00 00    	je     c0002112 <kprintf+0x354>
c000200a:	83 f8 64             	cmp    eax,0x64
c000200d:	0f 8f 32 02 00 00    	jg     c0002245 <kprintf+0x487>
c0002013:	83 f8 25             	cmp    eax,0x25
c0002016:	74 0a                	je     c0002022 <kprintf+0x264>
c0002018:	83 f8 63             	cmp    eax,0x63
c000201b:	74 71                	je     c000208e <kprintf+0x2d0>
c000201d:	e9 23 02 00 00       	jmp    c0002245 <kprintf+0x487>
c0002022:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002025:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c0002028:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000202b:	8b 48 0c             	mov    ecx,DWORD PTR [eax+0xc]
c000202e:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002031:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002035:	0f b6 d0             	movzx  edx,al
c0002038:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000203b:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000203f:	0f b6 c0             	movzx  eax,al
c0002042:	53                   	push   ebx
c0002043:	51                   	push   ecx
c0002044:	52                   	push   edx
c0002045:	50                   	push   eax
c0002046:	6a 25                	push   0x25
c0002048:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c000204b:	e8 90 f7 ff ff       	call   c00017e0 <tty_print_char>
c0002050:	83 c4 18             	add    esp,0x18
c0002053:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002056:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000205a:	8d 50 01             	lea    edx,[eax+0x1]
c000205d:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002060:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c0002063:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002066:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000206a:	3c 4f                	cmp    al,0x4f
c000206c:	0f 86 16 02 00 00    	jbe    c0002288 <kprintf+0x4ca>
c0002072:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002075:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c0002079:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000207c:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002080:	8d 50 01             	lea    edx,[eax+0x1]
c0002083:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002086:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c0002089:	e9 fa 01 00 00       	jmp    c0002288 <kprintf+0x4ca>
c000208e:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
c0002091:	8d 50 04             	lea    edx,[eax+0x4]
c0002094:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
c0002097:	8b 00                	mov    eax,DWORD PTR [eax]
c0002099:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
c000209c:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000209f:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
c00020a2:	c1 e8 08             	shr    eax,0x8
c00020a5:	89 c6                	mov    esi,eax
c00020a7:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00020aa:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c00020ad:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00020b0:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00020b4:	0f b6 c8             	movzx  ecx,al
c00020b7:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00020ba:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00020be:	0f b6 d0             	movzx  edx,al
c00020c1:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c00020c4:	0f be c0             	movsx  eax,al
c00020c7:	56                   	push   esi
c00020c8:	53                   	push   ebx
c00020c9:	51                   	push   ecx
c00020ca:	52                   	push   edx
c00020cb:	50                   	push   eax
c00020cc:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c00020cf:	e8 0c f7 ff ff       	call   c00017e0 <tty_print_char>
c00020d4:	83 c4 18             	add    esp,0x18
c00020d7:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00020da:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00020de:	8d 50 01             	lea    edx,[eax+0x1]
c00020e1:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00020e4:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c00020e7:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00020ea:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00020ee:	3c 4f                	cmp    al,0x4f
c00020f0:	0f 86 95 01 00 00    	jbe    c000228b <kprintf+0x4cd>
c00020f6:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00020f9:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c00020fd:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002100:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002104:	8d 50 01             	lea    edx,[eax+0x1]
c0002107:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000210a:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c000210d:	e9 79 01 00 00       	jmp    c000228b <kprintf+0x4cd>
c0002112:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
c0002115:	8d 50 04             	lea    edx,[eax+0x4]
c0002118:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
c000211b:	8b 00                	mov    eax,DWORD PTR [eax]
c000211d:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
c0002120:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002123:	8b 70 0c             	mov    esi,DWORD PTR [eax+0xc]
c0002126:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002129:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c000212c:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000212f:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002133:	0f b6 c8             	movzx  ecx,al
c0002136:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002139:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000213d:	0f b6 d0             	movzx  edx,al
c0002140:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c0002143:	56                   	push   esi
c0002144:	53                   	push   ebx
c0002145:	51                   	push   ecx
c0002146:	52                   	push   edx
c0002147:	50                   	push   eax
c0002148:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c000214b:	e8 e9 fa ff ff       	call   c0001c39 <tty_print_int>
c0002150:	83 c4 18             	add    esp,0x18
c0002153:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002156:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000215a:	3c 4f                	cmp    al,0x4f
c000215c:	0f 86 2c 01 00 00    	jbe    c000228e <kprintf+0x4d0>
c0002162:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002165:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002169:	8d 50 b0             	lea    edx,[eax-0x50]
c000216c:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000216f:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c0002172:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002175:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002179:	8d 50 01             	lea    edx,[eax+0x1]
c000217c:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000217f:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c0002182:	e9 07 01 00 00       	jmp    c000228e <kprintf+0x4d0>
c0002187:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
c000218a:	8d 50 04             	lea    edx,[eax+0x4]
c000218d:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
c0002190:	8b 00                	mov    eax,DWORD PTR [eax]
c0002192:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
c0002195:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002198:	8b 70 0c             	mov    esi,DWORD PTR [eax+0xc]
c000219b:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000219e:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c00021a1:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00021a4:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00021a8:	0f b6 c8             	movzx  ecx,al
c00021ab:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00021ae:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00021b2:	0f b6 d0             	movzx  edx,al
c00021b5:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c00021b8:	56                   	push   esi
c00021b9:	53                   	push   ebx
c00021ba:	51                   	push   ecx
c00021bb:	52                   	push   edx
c00021bc:	50                   	push   eax
c00021bd:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c00021c0:	e8 ba f7 ff ff       	call   c000197f <tty_print_hex>
c00021c5:	83 c4 18             	add    esp,0x18
c00021c8:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00021cb:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00021cf:	8d 50 08             	lea    edx,[eax+0x8]
c00021d2:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00021d5:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c00021d8:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00021db:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00021df:	3c 4f                	cmp    al,0x4f
c00021e1:	0f 86 aa 00 00 00    	jbe    c0002291 <kprintf+0x4d3>
c00021e7:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00021ea:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c00021ee:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00021f1:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00021f5:	8d 50 01             	lea    edx,[eax+0x1]
c00021f8:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00021fb:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c00021fe:	e9 8e 00 00 00       	jmp    c0002291 <kprintf+0x4d3>
c0002203:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
c0002206:	8d 50 04             	lea    edx,[eax+0x4]
c0002209:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
c000220c:	8b 00                	mov    eax,DWORD PTR [eax]
c000220e:	89 45 e4             	mov    DWORD PTR [ebp-0x1c],eax
c0002211:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002214:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c0002217:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000221a:	8b 48 0c             	mov    ecx,DWORD PTR [eax+0xc]
c000221d:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002220:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002224:	0f b6 d0             	movzx  edx,al
c0002227:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000222a:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000222e:	0f b6 c0             	movzx  eax,al
c0002231:	53                   	push   ebx
c0002232:	51                   	push   ecx
c0002233:	52                   	push   edx
c0002234:	50                   	push   eax
c0002235:	ff 75 e4             	push   DWORD PTR [ebp-0x1c]
c0002238:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c000223b:	e8 0d f6 ff ff       	call   c000184d <tty_print_string>
c0002240:	83 c4 18             	add    esp,0x18
c0002243:	eb 4d                	jmp    c0002292 <kprintf+0x4d4>
c0002245:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002248:	8b 70 0c             	mov    esi,DWORD PTR [eax+0xc]
c000224b:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000224e:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c0002251:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002254:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002258:	0f b6 c8             	movzx  ecx,al
c000225b:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000225e:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002262:	0f b6 d0             	movzx  edx,al
c0002265:	8b 7d f0             	mov    edi,DWORD PTR [ebp-0x10]
c0002268:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000226b:	01 f8                	add    eax,edi
c000226d:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0002270:	0f be c0             	movsx  eax,al
c0002273:	56                   	push   esi
c0002274:	53                   	push   ebx
c0002275:	51                   	push   ecx
c0002276:	52                   	push   edx
c0002277:	50                   	push   eax
c0002278:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c000227b:	e8 60 f5 ff ff       	call   c00017e0 <tty_print_char>
c0002280:	83 c4 18             	add    esp,0x18
c0002283:	eb 0d                	jmp    c0002292 <kprintf+0x4d4>
c0002285:	90                   	nop
c0002286:	eb 0a                	jmp    c0002292 <kprintf+0x4d4>
c0002288:	90                   	nop
c0002289:	eb 07                	jmp    c0002292 <kprintf+0x4d4>
c000228b:	90                   	nop
c000228c:	eb 04                	jmp    c0002292 <kprintf+0x4d4>
c000228e:	90                   	nop
c000228f:	eb 01                	jmp    c0002292 <kprintf+0x4d4>
c0002291:	90                   	nop
c0002292:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
c0002296:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c0002299:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000229c:	01 d0                	add    eax,edx
c000229e:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c00022a1:	84 c0                	test   al,al
c00022a3:	0f 85 58 fb ff ff    	jne    c0001e01 <kprintf+0x43>
c00022a9:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00022ac:	c6 40 08 00          	mov    BYTE PTR [eax+0x8],0x0
c00022b0:	eb 4d                	jmp    c00022ff <kprintf+0x541>
c00022b2:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00022b5:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c00022b8:	8d 50 01             	lea    edx,[eax+0x1]
c00022bb:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00022be:	89 50 14             	mov    DWORD PTR [eax+0x14],edx
c00022c1:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00022c4:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00022c8:	8d 50 ff             	lea    edx,[eax-0x1]
c00022cb:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00022ce:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c00022d1:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00022d4:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c00022d8:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00022db:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c00022de:	83 f8 18             	cmp    eax,0x18
c00022e1:	76 1c                	jbe    c00022ff <kprintf+0x541>
c00022e3:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00022e6:	c7 40 14 00 00 00 00 	mov    DWORD PTR [eax+0x14],0x0
c00022ed:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00022f0:	c6 40 11 00          	mov    BYTE PTR [eax+0x11],0x0
c00022f4:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c00022f7:	e8 1a fa ff ff       	call   c0001d16 <tty_clear>
c00022fc:	83 c4 04             	add    esp,0x4
c00022ff:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0002302:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002306:	3c 18                	cmp    al,0x18
c0002308:	77 a8                	ja     c00022b2 <kprintf+0x4f4>
c000230a:	eb 04                	jmp    c0002310 <kprintf+0x552>
c000230c:	90                   	nop
c000230d:	eb 01                	jmp    c0002310 <kprintf+0x552>
c000230f:	90                   	nop
c0002310:	8d 65 f4             	lea    esp,[ebp-0xc]
c0002313:	5b                   	pop    ebx
c0002314:	5e                   	pop    esi
c0002315:	5f                   	pop    edi
c0002316:	5d                   	pop    ebp
c0002317:	c3                   	ret

c0002318 <tty_kprintf>:
c0002318:	55                   	push   ebp
c0002319:	89 e5                	mov    ebp,esp
c000231b:	57                   	push   edi
c000231c:	56                   	push   esi
c000231d:	53                   	push   ebx
c000231e:	83 ec 20             	sub    esp,0x20
c0002321:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002324:	0f b6 40 08          	movzx  eax,BYTE PTR [eax+0x8]
c0002328:	84 c0                	test   al,al
c000232a:	0f 85 4c 05 00 00    	jne    c000287c <tty_kprintf+0x564>
c0002330:	8d 45 10             	lea    eax,[ebp+0x10]
c0002333:	89 45 e0             	mov    DWORD PTR [ebp-0x20],eax
c0002336:	83 7d 0c 00          	cmp    DWORD PTR [ebp+0xc],0x0
c000233a:	0f 84 3f 05 00 00    	je     c000287f <tty_kprintf+0x567>
c0002340:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002343:	c6 40 08 01          	mov    BYTE PTR [eax+0x8],0x1
c0002347:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
c000234e:	e9 9c 04 00 00       	jmp    c00027ef <tty_kprintf+0x4d7>
c0002353:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
c000235a:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c000235d:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002360:	01 d0                	add    eax,edx
c0002362:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0002365:	3c 25                	cmp    al,0x25
c0002367:	0f 84 8c 01 00 00    	je     c00024f9 <tty_kprintf+0x1e1>
c000236d:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c0002370:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002373:	01 d0                	add    eax,edx
c0002375:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0002378:	0f be c0             	movsx  eax,al
c000237b:	83 f8 0a             	cmp    eax,0xa
c000237e:	74 18                	je     c0002398 <tty_kprintf+0x80>
c0002380:	83 f8 0a             	cmp    eax,0xa
c0002383:	0f 8f f7 00 00 00    	jg     c0002480 <tty_kprintf+0x168>
c0002389:	83 f8 08             	cmp    eax,0x8
c000238c:	74 26                	je     c00023b4 <tty_kprintf+0x9c>
c000238e:	83 f8 09             	cmp    eax,0x9
c0002391:	74 6c                	je     c00023ff <tty_kprintf+0xe7>
c0002393:	e9 e8 00 00 00       	jmp    c0002480 <tty_kprintf+0x168>
c0002398:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000239b:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c000239f:	8d 50 01             	lea    edx,[eax+0x1]
c00023a2:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00023a5:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c00023a8:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00023ab:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c00023af:	e9 37 04 00 00       	jmp    c00027eb <tty_kprintf+0x4d3>
c00023b4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00023b7:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00023bb:	0f b6 c8             	movzx  ecx,al
c00023be:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00023c1:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c00023c4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00023c7:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00023cb:	0f b6 c0             	movzx  eax,al
c00023ce:	01 c2                	add    edx,eax
c00023d0:	89 d0                	mov    eax,edx
c00023d2:	c1 e0 02             	shl    eax,0x2
c00023d5:	01 d0                	add    eax,edx
c00023d7:	c1 e0 04             	shl    eax,0x4
c00023da:	8d 14 01             	lea    edx,[ecx+eax*1]
c00023dd:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00023e0:	83 c2 08             	add    edx,0x8
c00023e3:	66 c7 44 50 08 20 0f 	mov    WORD PTR [eax+edx*2+0x8],0xf20
c00023ea:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00023ed:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00023f1:	8d 50 fe             	lea    edx,[eax-0x2]
c00023f4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00023f7:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c00023fa:	e9 ec 03 00 00       	jmp    c00027eb <tty_kprintf+0x4d3>
c00023ff:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002402:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002406:	0f b6 c8             	movzx  ecx,al
c0002409:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000240c:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c000240f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002412:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002416:	0f b6 c0             	movzx  eax,al
c0002419:	01 c2                	add    edx,eax
c000241b:	89 d0                	mov    eax,edx
c000241d:	c1 e0 02             	shl    eax,0x2
c0002420:	01 d0                	add    eax,edx
c0002422:	c1 e0 04             	shl    eax,0x4
c0002425:	8d 14 01             	lea    edx,[ecx+eax*1]
c0002428:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000242b:	83 c2 08             	add    edx,0x8
c000242e:	66 c7 44 50 08 20 0f 	mov    WORD PTR [eax+edx*2+0x8],0xf20
c0002435:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002438:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000243c:	0f b6 c8             	movzx  ecx,al
c000243f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002442:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c0002445:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002448:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c000244c:	0f b6 c0             	movzx  eax,al
c000244f:	01 c2                	add    edx,eax
c0002451:	89 d0                	mov    eax,edx
c0002453:	c1 e0 02             	shl    eax,0x2
c0002456:	01 d0                	add    eax,edx
c0002458:	c1 e0 04             	shl    eax,0x4
c000245b:	8d 14 01             	lea    edx,[ecx+eax*1]
c000245e:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002461:	83 c2 08             	add    edx,0x8
c0002464:	66 c7 44 50 08 20 0f 	mov    WORD PTR [eax+edx*2+0x8],0xf20
c000246b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000246e:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002472:	8d 50 02             	lea    edx,[eax+0x2]
c0002475:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002478:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c000247b:	e9 6b 03 00 00       	jmp    c00027eb <tty_kprintf+0x4d3>
c0002480:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002483:	8b 70 0c             	mov    esi,DWORD PTR [eax+0xc]
c0002486:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002489:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c000248c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000248f:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002493:	0f b6 c8             	movzx  ecx,al
c0002496:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002499:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000249d:	0f b6 d0             	movzx  edx,al
c00024a0:	8b 7d f0             	mov    edi,DWORD PTR [ebp-0x10]
c00024a3:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00024a6:	01 f8                	add    eax,edi
c00024a8:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c00024ab:	0f be c0             	movsx  eax,al
c00024ae:	56                   	push   esi
c00024af:	53                   	push   ebx
c00024b0:	51                   	push   ecx
c00024b1:	52                   	push   edx
c00024b2:	50                   	push   eax
c00024b3:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c00024b6:	e8 25 f3 ff ff       	call   c00017e0 <tty_print_char>
c00024bb:	83 c4 18             	add    esp,0x18
c00024be:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00024c1:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00024c5:	8d 50 01             	lea    edx,[eax+0x1]
c00024c8:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00024cb:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c00024ce:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00024d1:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00024d5:	3c 4f                	cmp    al,0x4f
c00024d7:	0f 86 01 03 00 00    	jbe    c00027de <tty_kprintf+0x4c6>
c00024dd:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00024e0:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c00024e4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00024e7:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00024eb:	8d 50 01             	lea    edx,[eax+0x1]
c00024ee:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00024f1:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c00024f4:	e9 e5 02 00 00       	jmp    c00027de <tty_kprintf+0x4c6>
c00024f9:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
c00024fd:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c0002500:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002503:	01 d0                	add    eax,edx
c0002505:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0002508:	0f be c0             	movsx  eax,al
c000250b:	83 f8 78             	cmp    eax,0x78
c000250e:	0f 84 cc 01 00 00    	je     c00026e0 <tty_kprintf+0x3c8>
c0002514:	83 f8 78             	cmp    eax,0x78
c0002517:	0f 8f 81 02 00 00    	jg     c000279e <tty_kprintf+0x486>
c000251d:	83 f8 75             	cmp    eax,0x75
c0002520:	0f 84 3e 01 00 00    	je     c0002664 <tty_kprintf+0x34c>
c0002526:	83 f8 75             	cmp    eax,0x75
c0002529:	0f 8f 6f 02 00 00    	jg     c000279e <tty_kprintf+0x486>
c000252f:	83 f8 73             	cmp    eax,0x73
c0002532:	0f 84 24 02 00 00    	je     c000275c <tty_kprintf+0x444>
c0002538:	83 f8 73             	cmp    eax,0x73
c000253b:	0f 8f 5d 02 00 00    	jg     c000279e <tty_kprintf+0x486>
c0002541:	83 f8 69             	cmp    eax,0x69
c0002544:	0f 84 1a 01 00 00    	je     c0002664 <tty_kprintf+0x34c>
c000254a:	83 f8 69             	cmp    eax,0x69
c000254d:	0f 8f 4b 02 00 00    	jg     c000279e <tty_kprintf+0x486>
c0002553:	83 f8 64             	cmp    eax,0x64
c0002556:	0f 84 08 01 00 00    	je     c0002664 <tty_kprintf+0x34c>
c000255c:	83 f8 64             	cmp    eax,0x64
c000255f:	0f 8f 39 02 00 00    	jg     c000279e <tty_kprintf+0x486>
c0002565:	83 f8 25             	cmp    eax,0x25
c0002568:	74 0a                	je     c0002574 <tty_kprintf+0x25c>
c000256a:	83 f8 63             	cmp    eax,0x63
c000256d:	74 71                	je     c00025e0 <tty_kprintf+0x2c8>
c000256f:	e9 2a 02 00 00       	jmp    c000279e <tty_kprintf+0x486>
c0002574:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002577:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c000257a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000257d:	8b 48 0c             	mov    ecx,DWORD PTR [eax+0xc]
c0002580:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002583:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002587:	0f b6 d0             	movzx  edx,al
c000258a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000258d:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002591:	0f b6 c0             	movzx  eax,al
c0002594:	53                   	push   ebx
c0002595:	51                   	push   ecx
c0002596:	52                   	push   edx
c0002597:	50                   	push   eax
c0002598:	6a 25                	push   0x25
c000259a:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c000259d:	e8 3e f2 ff ff       	call   c00017e0 <tty_print_char>
c00025a2:	83 c4 18             	add    esp,0x18
c00025a5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00025a8:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00025ac:	8d 50 01             	lea    edx,[eax+0x1]
c00025af:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00025b2:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c00025b5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00025b8:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00025bc:	3c 4f                	cmp    al,0x4f
c00025be:	0f 86 1d 02 00 00    	jbe    c00027e1 <tty_kprintf+0x4c9>
c00025c4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00025c7:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c00025cb:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00025ce:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00025d2:	8d 50 01             	lea    edx,[eax+0x1]
c00025d5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00025d8:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c00025db:	e9 01 02 00 00       	jmp    c00027e1 <tty_kprintf+0x4c9>
c00025e0:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
c00025e3:	8d 50 04             	lea    edx,[eax+0x4]
c00025e6:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
c00025e9:	8b 00                	mov    eax,DWORD PTR [eax]
c00025eb:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
c00025ee:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00025f1:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
c00025f4:	c1 e8 08             	shr    eax,0x8
c00025f7:	89 c6                	mov    esi,eax
c00025f9:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00025fc:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c00025ff:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002602:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002606:	0f b6 c8             	movzx  ecx,al
c0002609:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000260c:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002610:	0f b6 d0             	movzx  edx,al
c0002613:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c0002616:	0f be c0             	movsx  eax,al
c0002619:	56                   	push   esi
c000261a:	53                   	push   ebx
c000261b:	51                   	push   ecx
c000261c:	52                   	push   edx
c000261d:	50                   	push   eax
c000261e:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0002621:	e8 ba f1 ff ff       	call   c00017e0 <tty_print_char>
c0002626:	83 c4 18             	add    esp,0x18
c0002629:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000262c:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002630:	8d 50 01             	lea    edx,[eax+0x1]
c0002633:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002636:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c0002639:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000263c:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002640:	3c 4f                	cmp    al,0x4f
c0002642:	0f 86 9c 01 00 00    	jbe    c00027e4 <tty_kprintf+0x4cc>
c0002648:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000264b:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c000264f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002652:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002656:	8d 50 01             	lea    edx,[eax+0x1]
c0002659:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000265c:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c000265f:	e9 80 01 00 00       	jmp    c00027e4 <tty_kprintf+0x4cc>
c0002664:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
c0002667:	8d 50 04             	lea    edx,[eax+0x4]
c000266a:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
c000266d:	8b 00                	mov    eax,DWORD PTR [eax]
c000266f:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
c0002672:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002675:	8b 70 0c             	mov    esi,DWORD PTR [eax+0xc]
c0002678:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000267b:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c000267e:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002681:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002685:	0f b6 c8             	movzx  ecx,al
c0002688:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000268b:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000268f:	0f b6 d0             	movzx  edx,al
c0002692:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c0002695:	56                   	push   esi
c0002696:	53                   	push   ebx
c0002697:	51                   	push   ecx
c0002698:	52                   	push   edx
c0002699:	50                   	push   eax
c000269a:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c000269d:	e8 97 f5 ff ff       	call   c0001c39 <tty_print_int>
c00026a2:	83 c4 18             	add    esp,0x18
c00026a5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00026a8:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00026ac:	8d 50 0c             	lea    edx,[eax+0xc]
c00026af:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00026b2:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c00026b5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00026b8:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00026bc:	3c 4f                	cmp    al,0x4f
c00026be:	0f 86 23 01 00 00    	jbe    c00027e7 <tty_kprintf+0x4cf>
c00026c4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00026c7:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c00026cb:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00026ce:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00026d2:	8d 50 01             	lea    edx,[eax+0x1]
c00026d5:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00026d8:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c00026db:	e9 07 01 00 00       	jmp    c00027e7 <tty_kprintf+0x4cf>
c00026e0:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
c00026e3:	8d 50 04             	lea    edx,[eax+0x4]
c00026e6:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
c00026e9:	8b 00                	mov    eax,DWORD PTR [eax]
c00026eb:	89 45 e8             	mov    DWORD PTR [ebp-0x18],eax
c00026ee:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00026f1:	8b 70 0c             	mov    esi,DWORD PTR [eax+0xc]
c00026f4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00026f7:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c00026fa:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00026fd:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002701:	0f b6 c8             	movzx  ecx,al
c0002704:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002707:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000270b:	0f b6 d0             	movzx  edx,al
c000270e:	8b 45 e8             	mov    eax,DWORD PTR [ebp-0x18]
c0002711:	56                   	push   esi
c0002712:	53                   	push   ebx
c0002713:	51                   	push   ecx
c0002714:	52                   	push   edx
c0002715:	50                   	push   eax
c0002716:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0002719:	e8 61 f2 ff ff       	call   c000197f <tty_print_hex>
c000271e:	83 c4 18             	add    esp,0x18
c0002721:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002724:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002728:	8d 50 08             	lea    edx,[eax+0x8]
c000272b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000272e:	88 50 10             	mov    BYTE PTR [eax+0x10],dl
c0002731:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002734:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002738:	3c 4f                	cmp    al,0x4f
c000273a:	0f 86 aa 00 00 00    	jbe    c00027ea <tty_kprintf+0x4d2>
c0002740:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002743:	c6 40 10 00          	mov    BYTE PTR [eax+0x10],0x0
c0002747:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000274a:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c000274e:	8d 50 01             	lea    edx,[eax+0x1]
c0002751:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002754:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c0002757:	e9 8e 00 00 00       	jmp    c00027ea <tty_kprintf+0x4d2>
c000275c:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
c000275f:	8d 50 04             	lea    edx,[eax+0x4]
c0002762:	89 55 e0             	mov    DWORD PTR [ebp-0x20],edx
c0002765:	8b 00                	mov    eax,DWORD PTR [eax]
c0002767:	89 45 e4             	mov    DWORD PTR [ebp-0x1c],eax
c000276a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000276d:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c0002770:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002773:	8b 48 0c             	mov    ecx,DWORD PTR [eax+0xc]
c0002776:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002779:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c000277d:	0f b6 d0             	movzx  edx,al
c0002780:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002783:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0002787:	0f b6 c0             	movzx  eax,al
c000278a:	53                   	push   ebx
c000278b:	51                   	push   ecx
c000278c:	52                   	push   edx
c000278d:	50                   	push   eax
c000278e:	ff 75 e4             	push   DWORD PTR [ebp-0x1c]
c0002791:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0002794:	e8 b4 f0 ff ff       	call   c000184d <tty_print_string>
c0002799:	83 c4 18             	add    esp,0x18
c000279c:	eb 4d                	jmp    c00027eb <tty_kprintf+0x4d3>
c000279e:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00027a1:	8b 70 0c             	mov    esi,DWORD PTR [eax+0xc]
c00027a4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00027a7:	8b 58 0c             	mov    ebx,DWORD PTR [eax+0xc]
c00027aa:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00027ad:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00027b1:	0f b6 c8             	movzx  ecx,al
c00027b4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00027b7:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00027bb:	0f b6 d0             	movzx  edx,al
c00027be:	8b 7d f0             	mov    edi,DWORD PTR [ebp-0x10]
c00027c1:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00027c4:	01 f8                	add    eax,edi
c00027c6:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c00027c9:	0f be c0             	movsx  eax,al
c00027cc:	56                   	push   esi
c00027cd:	53                   	push   ebx
c00027ce:	51                   	push   ecx
c00027cf:	52                   	push   edx
c00027d0:	50                   	push   eax
c00027d1:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c00027d4:	e8 07 f0 ff ff       	call   c00017e0 <tty_print_char>
c00027d9:	83 c4 18             	add    esp,0x18
c00027dc:	eb 0d                	jmp    c00027eb <tty_kprintf+0x4d3>
c00027de:	90                   	nop
c00027df:	eb 0a                	jmp    c00027eb <tty_kprintf+0x4d3>
c00027e1:	90                   	nop
c00027e2:	eb 07                	jmp    c00027eb <tty_kprintf+0x4d3>
c00027e4:	90                   	nop
c00027e5:	eb 04                	jmp    c00027eb <tty_kprintf+0x4d3>
c00027e7:	90                   	nop
c00027e8:	eb 01                	jmp    c00027eb <tty_kprintf+0x4d3>
c00027ea:	90                   	nop
c00027eb:	83 45 f0 01          	add    DWORD PTR [ebp-0x10],0x1
c00027ef:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c00027f2:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00027f5:	01 d0                	add    eax,edx
c00027f7:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c00027fa:	84 c0                	test   al,al
c00027fc:	0f 85 51 fb ff ff    	jne    c0002353 <tty_kprintf+0x3b>
c0002802:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002805:	c6 40 08 01          	mov    BYTE PTR [eax+0x8],0x1
c0002809:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000280c:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002810:	0f b6 d0             	movzx  edx,al
c0002813:	89 d0                	mov    eax,edx
c0002815:	c1 e0 02             	shl    eax,0x2
c0002818:	01 d0                	add    eax,edx
c000281a:	8d 14 85 00 00 00 00 	lea    edx,[eax*4+0x0]
c0002821:	01 c2                	add    edx,eax
c0002823:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002826:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c000282a:	0f b6 c0             	movzx  eax,al
c000282d:	01 d0                	add    eax,edx
c000282f:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c0002832:	81 7d ec e7 03 00 00 	cmp    DWORD PTR [ebp-0x14],0x3e7
c0002839:	76 45                	jbe    c0002880 <tty_kprintf+0x568>
c000283b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000283e:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c0002841:	8d 50 01             	lea    edx,[eax+0x1]
c0002844:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002847:	89 50 14             	mov    DWORD PTR [eax+0x14],edx
c000284a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000284d:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
c0002850:	83 f8 17             	cmp    eax,0x17
c0002853:	76 15                	jbe    c000286a <tty_kprintf+0x552>
c0002855:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002858:	c7 40 14 00 00 00 00 	mov    DWORD PTR [eax+0x14],0x0
c000285f:	ff 75 08             	push   DWORD PTR [ebp+0x8]
c0002862:	e8 af f4 ff ff       	call   c0001d16 <tty_clear>
c0002867:	83 c4 04             	add    esp,0x4
c000286a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000286d:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0002871:	8d 50 ff             	lea    edx,[eax-0x1]
c0002874:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002877:	88 50 11             	mov    BYTE PTR [eax+0x11],dl
c000287a:	eb 04                	jmp    c0002880 <tty_kprintf+0x568>
c000287c:	90                   	nop
c000287d:	eb 01                	jmp    c0002880 <tty_kprintf+0x568>
c000287f:	90                   	nop
c0002880:	8d 65 f4             	lea    esp,[ebp-0xc]
c0002883:	5b                   	pop    ebx
c0002884:	5e                   	pop    esi
c0002885:	5f                   	pop    edi
c0002886:	5d                   	pop    ebp
c0002887:	c3                   	ret

c0002888 <pit_init>:
c0002888:	55                   	push   ebp
c0002889:	89 e5                	mov    ebp,esp
c000288b:	83 ec 08             	sub    esp,0x8
c000288e:	83 ec 08             	sub    esp,0x8
c0002891:	6a 36                	push   0x36
c0002893:	6a 43                	push   0x43
c0002895:	e8 e4 ec ff ff       	call   c000157e <outb>
c000289a:	83 c4 10             	add    esp,0x10
c000289d:	83 ec 08             	sub    esp,0x8
c00028a0:	6a 00                	push   0x0
c00028a2:	6a 40                	push   0x40
c00028a4:	e8 d5 ec ff ff       	call   c000157e <outb>
c00028a9:	83 c4 10             	add    esp,0x10
c00028ac:	83 ec 08             	sub    esp,0x8
c00028af:	6a 14                	push   0x14
c00028b1:	6a 40                	push   0x40
c00028b3:	e8 c6 ec ff ff       	call   c000157e <outb>
c00028b8:	83 c4 10             	add    esp,0x10
c00028bb:	90                   	nop
c00028bc:	c9                   	leave
c00028bd:	c3                   	ret

c00028be <sysclock_init>:
c00028be:	55                   	push   ebp
c00028bf:	89 e5                	mov    ebp,esp
c00028c1:	83 ec 18             	sub    esp,0x18
c00028c4:	83 ec 0c             	sub    esp,0xc
c00028c7:	6a 2a                	push   0x2a
c00028c9:	e8 01 e5 ff ff       	call   c0000dcf <kmalloc>
c00028ce:	83 c4 10             	add    esp,0x10
c00028d1:	a3 9c 4b 00 c0       	mov    ds:0xc0004b9c,eax
c00028d6:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c00028db:	83 c0 09             	add    eax,0x9
c00028de:	a3 a0 4b 00 c0       	mov    ds:0xc0004ba0,eax
c00028e3:	c7 05 a0 4b 00 c0 d8 	mov    DWORD PTR ds:0xc0004ba0,0xc0003ad8
c00028ea:	3a 00 c0 
c00028ed:	83 ec 08             	sub    esp,0x8
c00028f0:	68 8b 00 00 00       	push   0x8b
c00028f5:	6a 70                	push   0x70
c00028f7:	e8 82 ec ff ff       	call   c000157e <outb>
c00028fc:	83 c4 10             	add    esp,0x10
c00028ff:	e8 3e 05 00 00       	call   c0002e42 <CMOS_read>
c0002904:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
c0002907:	83 ec 08             	sub    esp,0x8
c000290a:	68 8b 00 00 00       	push   0x8b
c000290f:	6a 70                	push   0x70
c0002911:	e8 68 ec ff ff       	call   c000157e <outb>
c0002916:	83 c4 10             	add    esp,0x10
c0002919:	0f b6 45 f7          	movzx  eax,BYTE PTR [ebp-0x9]
c000291d:	83 c8 40             	or     eax,0x40
c0002920:	0f b6 c0             	movzx  eax,al
c0002923:	83 ec 08             	sub    esp,0x8
c0002926:	50                   	push   eax
c0002927:	6a 71                	push   0x71
c0002929:	e8 50 ec ff ff       	call   c000157e <outb>
c000292e:	83 c4 10             	add    esp,0x10
c0002931:	83 ec 08             	sub    esp,0x8
c0002934:	6a 0c                	push   0xc
c0002936:	6a 70                	push   0x70
c0002938:	e8 41 ec ff ff       	call   c000157e <outb>
c000293d:	83 c4 10             	add    esp,0x10
c0002940:	83 ec 0c             	sub    esp,0xc
c0002943:	6a 71                	push   0x71
c0002945:	e8 17 ec ff ff       	call   c0001561 <inb>
c000294a:	83 c4 10             	add    esp,0x10
c000294d:	83 ec 08             	sub    esp,0x8
c0002950:	68 8a 00 00 00       	push   0x8a
c0002955:	6a 70                	push   0x70
c0002957:	e8 22 ec ff ff       	call   c000157e <outb>
c000295c:	83 c4 10             	add    esp,0x10
c000295f:	83 ec 0c             	sub    esp,0xc
c0002962:	6a 71                	push   0x71
c0002964:	e8 f8 eb ff ff       	call   c0001561 <inb>
c0002969:	83 c4 10             	add    esp,0x10
c000296c:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
c000296f:	83 ec 08             	sub    esp,0x8
c0002972:	68 8a 00 00 00       	push   0x8a
c0002977:	6a 70                	push   0x70
c0002979:	e8 00 ec ff ff       	call   c000157e <outb>
c000297e:	83 c4 10             	add    esp,0x10
c0002981:	0f b6 45 f7          	movzx  eax,BYTE PTR [ebp-0x9]
c0002985:	83 c8 0f             	or     eax,0xf
c0002988:	0f b6 c0             	movzx  eax,al
c000298b:	83 ec 08             	sub    esp,0x8
c000298e:	50                   	push   eax
c000298f:	6a 71                	push   0x71
c0002991:	e8 e8 eb ff ff       	call   c000157e <outb>
c0002996:	83 c4 10             	add    esp,0x10
c0002999:	83 ec 08             	sub    esp,0x8
c000299c:	68 ae 29 00 c0       	push   0xc00029ae
c00029a1:	6a 28                	push   0x28
c00029a3:	e8 d2 e1 ff ff       	call   c0000b7a <int_hook_call>
c00029a8:	83 c4 10             	add    esp,0x10
c00029ab:	90                   	nop
c00029ac:	c9                   	leave
c00029ad:	c3                   	ret

c00029ae <read_CMOS_time>:
c00029ae:	55                   	push   ebp
c00029af:	89 e5                	mov    ebp,esp
c00029b1:	53                   	push   ebx
c00029b2:	83 ec 14             	sub    esp,0x14
c00029b5:	c6 45 f7 00          	mov    BYTE PTR [ebp-0x9],0x0
c00029b9:	83 ec 0c             	sub    esp,0xc
c00029bc:	6a 0a                	push   0xa
c00029be:	e8 2d 04 00 00       	call   c0002df0 <CMOS_select>
c00029c3:	83 c4 10             	add    esp,0x10
c00029c6:	e8 77 04 00 00       	call   c0002e42 <CMOS_read>
c00029cb:	84 c0                	test   al,al
c00029cd:	79 29                	jns    c00029f8 <read_CMOS_time+0x4a>
c00029cf:	c6 45 f7 01          	mov    BYTE PTR [ebp-0x9],0x1
c00029d3:	eb 23                	jmp    c00029f8 <read_CMOS_time+0x4a>
c00029d5:	83 ec 0c             	sub    esp,0xc
c00029d8:	6a 0a                	push   0xa
c00029da:	e8 11 04 00 00       	call   c0002df0 <CMOS_select>
c00029df:	83 c4 10             	add    esp,0x10
c00029e2:	e8 5b 04 00 00       	call   c0002e42 <CMOS_read>
c00029e7:	0f b6 c0             	movzx  eax,al
c00029ea:	25 80 00 00 00       	and    eax,0x80
c00029ef:	c1 e8 07             	shr    eax,0x7
c00029f2:	83 e0 01             	and    eax,0x1
c00029f5:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
c00029f8:	80 7d f7 00          	cmp    BYTE PTR [ebp-0x9],0x0
c00029fc:	75 d7                	jne    c00029d5 <read_CMOS_time+0x27>
c00029fe:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002a03:	c6 40 08 00          	mov    BYTE PTR [eax+0x8],0x0
c0002a07:	83 ec 0c             	sub    esp,0xc
c0002a0a:	6a 0b                	push   0xb
c0002a0c:	e8 df 03 00 00       	call   c0002df0 <CMOS_select>
c0002a11:	83 c4 10             	add    esp,0x10
c0002a14:	8b 1d 9c 4b 00 c0    	mov    ebx,DWORD PTR ds:0xc0004b9c
c0002a1a:	e8 23 04 00 00       	call   c0002e42 <CMOS_read>
c0002a1f:	88 43 08             	mov    BYTE PTR [ebx+0x8],al
c0002a22:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002a27:	0f b6 40 08          	movzx  eax,BYTE PTR [eax+0x8]
c0002a2b:	0f b6 c0             	movzx  eax,al
c0002a2e:	83 e0 04             	and    eax,0x4
c0002a31:	85 c0                	test   eax,eax
c0002a33:	0f 84 22 01 00 00    	je     c0002b5b <read_CMOS_time+0x1ad>
c0002a39:	83 ec 0c             	sub    esp,0xc
c0002a3c:	6a 00                	push   0x0
c0002a3e:	e8 ad 03 00 00       	call   c0002df0 <CMOS_select>
c0002a43:	83 c4 10             	add    esp,0x10
c0002a46:	8b 1d 9c 4b 00 c0    	mov    ebx,DWORD PTR ds:0xc0004b9c
c0002a4c:	e8 f1 03 00 00       	call   c0002e42 <CMOS_read>
c0002a51:	88 03                	mov    BYTE PTR [ebx],al
c0002a53:	83 ec 0c             	sub    esp,0xc
c0002a56:	6a 02                	push   0x2
c0002a58:	e8 93 03 00 00       	call   c0002df0 <CMOS_select>
c0002a5d:	83 c4 10             	add    esp,0x10
c0002a60:	8b 1d 9c 4b 00 c0    	mov    ebx,DWORD PTR ds:0xc0004b9c
c0002a66:	e8 d7 03 00 00       	call   c0002e42 <CMOS_read>
c0002a6b:	88 43 01             	mov    BYTE PTR [ebx+0x1],al
c0002a6e:	83 ec 0c             	sub    esp,0xc
c0002a71:	6a 04                	push   0x4
c0002a73:	e8 78 03 00 00       	call   c0002df0 <CMOS_select>
c0002a78:	83 c4 10             	add    esp,0x10
c0002a7b:	8b 1d 9c 4b 00 c0    	mov    ebx,DWORD PTR ds:0xc0004b9c
c0002a81:	e8 bc 03 00 00       	call   c0002e42 <CMOS_read>
c0002a86:	88 43 02             	mov    BYTE PTR [ebx+0x2],al
c0002a89:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002a8e:	0f b6 40 08          	movzx  eax,BYTE PTR [eax+0x8]
c0002a92:	0f b6 c0             	movzx  eax,al
c0002a95:	83 e0 02             	and    eax,0x2
c0002a98:	85 c0                	test   eax,eax
c0002a9a:	75 4e                	jne    c0002aea <read_CMOS_time+0x13c>
c0002a9c:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002aa1:	0f b6 40 02          	movzx  eax,BYTE PTR [eax+0x2]
c0002aa5:	0f b6 c0             	movzx  eax,al
c0002aa8:	25 80 00 00 00       	and    eax,0x80
c0002aad:	c1 e8 07             	shr    eax,0x7
c0002ab0:	83 e0 01             	and    eax,0x1
c0002ab3:	88 45 f5             	mov    BYTE PTR [ebp-0xb],al
c0002ab6:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002abb:	0f b6 40 02          	movzx  eax,BYTE PTR [eax+0x2]
c0002abf:	3c 0c                	cmp    al,0xc
c0002ac1:	75 09                	jne    c0002acc <read_CMOS_time+0x11e>
c0002ac3:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002ac8:	c6 40 02 00          	mov    BYTE PTR [eax+0x2],0x0
c0002acc:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002ad1:	0f b6 50 02          	movzx  edx,BYTE PTR [eax+0x2]
c0002ad5:	0f b6 45 f5          	movzx  eax,BYTE PTR [ebp-0xb]
c0002ad9:	f7 d8                	neg    eax
c0002adb:	83 e0 0c             	and    eax,0xc
c0002ade:	89 c1                	mov    ecx,eax
c0002ae0:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002ae5:	01 ca                	add    edx,ecx
c0002ae7:	88 50 02             	mov    BYTE PTR [eax+0x2],dl
c0002aea:	83 ec 0c             	sub    esp,0xc
c0002aed:	6a 07                	push   0x7
c0002aef:	e8 fc 02 00 00       	call   c0002df0 <CMOS_select>
c0002af4:	83 c4 10             	add    esp,0x10
c0002af7:	8b 1d 9c 4b 00 c0    	mov    ebx,DWORD PTR ds:0xc0004b9c
c0002afd:	e8 40 03 00 00       	call   c0002e42 <CMOS_read>
c0002b02:	88 43 03             	mov    BYTE PTR [ebx+0x3],al
c0002b05:	83 ec 0c             	sub    esp,0xc
c0002b08:	6a 08                	push   0x8
c0002b0a:	e8 e1 02 00 00       	call   c0002df0 <CMOS_select>
c0002b0f:	83 c4 10             	add    esp,0x10
c0002b12:	8b 1d 9c 4b 00 c0    	mov    ebx,DWORD PTR ds:0xc0004b9c
c0002b18:	e8 25 03 00 00       	call   c0002e42 <CMOS_read>
c0002b1d:	88 43 05             	mov    BYTE PTR [ebx+0x5],al
c0002b20:	83 ec 0c             	sub    esp,0xc
c0002b23:	6a 09                	push   0x9
c0002b25:	e8 c6 02 00 00       	call   c0002df0 <CMOS_select>
c0002b2a:	83 c4 10             	add    esp,0x10
c0002b2d:	8b 1d 9c 4b 00 c0    	mov    ebx,DWORD PTR ds:0xc0004b9c
c0002b33:	e8 0a 03 00 00       	call   c0002e42 <CMOS_read>
c0002b38:	88 43 06             	mov    BYTE PTR [ebx+0x6],al
c0002b3b:	83 ec 0c             	sub    esp,0xc
c0002b3e:	6a 32                	push   0x32
c0002b40:	e8 ab 02 00 00       	call   c0002df0 <CMOS_select>
c0002b45:	83 c4 10             	add    esp,0x10
c0002b48:	8b 1d 9c 4b 00 c0    	mov    ebx,DWORD PTR ds:0xc0004b9c
c0002b4e:	e8 ef 02 00 00       	call   c0002e42 <CMOS_read>
c0002b53:	88 43 07             	mov    BYTE PTR [ebx+0x7],al
c0002b56:	e9 c3 01 00 00       	jmp    c0002d1e <read_CMOS_time+0x370>
c0002b5b:	83 ec 0c             	sub    esp,0xc
c0002b5e:	6a 00                	push   0x0
c0002b60:	e8 8b 02 00 00       	call   c0002df0 <CMOS_select>
c0002b65:	83 c4 10             	add    esp,0x10
c0002b68:	e8 d5 02 00 00       	call   c0002e42 <CMOS_read>
c0002b6d:	0f b6 c0             	movzx  eax,al
c0002b70:	83 ec 0c             	sub    esp,0xc
c0002b73:	50                   	push   eax
c0002b74:	e8 ec 02 00 00       	call   c0002e65 <BCD_to_bin>
c0002b79:	83 c4 10             	add    esp,0x10
c0002b7c:	89 c2                	mov    edx,eax
c0002b7e:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002b83:	88 10                	mov    BYTE PTR [eax],dl
c0002b85:	83 ec 0c             	sub    esp,0xc
c0002b88:	6a 02                	push   0x2
c0002b8a:	e8 61 02 00 00       	call   c0002df0 <CMOS_select>
c0002b8f:	83 c4 10             	add    esp,0x10
c0002b92:	e8 ab 02 00 00       	call   c0002e42 <CMOS_read>
c0002b97:	0f b6 c0             	movzx  eax,al
c0002b9a:	83 ec 0c             	sub    esp,0xc
c0002b9d:	50                   	push   eax
c0002b9e:	e8 c2 02 00 00       	call   c0002e65 <BCD_to_bin>
c0002ba3:	83 c4 10             	add    esp,0x10
c0002ba6:	89 c2                	mov    edx,eax
c0002ba8:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002bad:	88 50 01             	mov    BYTE PTR [eax+0x1],dl
c0002bb0:	83 ec 0c             	sub    esp,0xc
c0002bb3:	6a 04                	push   0x4
c0002bb5:	e8 36 02 00 00       	call   c0002df0 <CMOS_select>
c0002bba:	83 c4 10             	add    esp,0x10
c0002bbd:	8b 1d 9c 4b 00 c0    	mov    ebx,DWORD PTR ds:0xc0004b9c
c0002bc3:	e8 7a 02 00 00       	call   c0002e42 <CMOS_read>
c0002bc8:	88 43 02             	mov    BYTE PTR [ebx+0x2],al
c0002bcb:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002bd0:	0f b6 40 08          	movzx  eax,BYTE PTR [eax+0x8]
c0002bd4:	0f b6 c0             	movzx  eax,al
c0002bd7:	83 e0 02             	and    eax,0x2
c0002bda:	85 c0                	test   eax,eax
c0002bdc:	75 72                	jne    c0002c50 <read_CMOS_time+0x2a2>
c0002bde:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002be3:	0f b6 40 02          	movzx  eax,BYTE PTR [eax+0x2]
c0002be7:	0f b6 c0             	movzx  eax,al
c0002bea:	25 80 00 00 00       	and    eax,0x80
c0002bef:	c1 e8 07             	shr    eax,0x7
c0002bf2:	83 e0 01             	and    eax,0x1
c0002bf5:	88 45 f6             	mov    BYTE PTR [ebp-0xa],al
c0002bf8:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002bfd:	0f b6 40 02          	movzx  eax,BYTE PTR [eax+0x2]
c0002c01:	0f b6 c0             	movzx  eax,al
c0002c04:	83 ec 0c             	sub    esp,0xc
c0002c07:	50                   	push   eax
c0002c08:	e8 58 02 00 00       	call   c0002e65 <BCD_to_bin>
c0002c0d:	83 c4 10             	add    esp,0x10
c0002c10:	89 c2                	mov    edx,eax
c0002c12:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002c17:	88 50 02             	mov    BYTE PTR [eax+0x2],dl
c0002c1a:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002c1f:	0f b6 40 02          	movzx  eax,BYTE PTR [eax+0x2]
c0002c23:	3c 0c                	cmp    al,0xc
c0002c25:	75 09                	jne    c0002c30 <read_CMOS_time+0x282>
c0002c27:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002c2c:	c6 40 02 00          	mov    BYTE PTR [eax+0x2],0x0
c0002c30:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002c35:	0f b6 50 02          	movzx  edx,BYTE PTR [eax+0x2]
c0002c39:	0f b6 45 f6          	movzx  eax,BYTE PTR [ebp-0xa]
c0002c3d:	f7 d8                	neg    eax
c0002c3f:	83 e0 0c             	and    eax,0xc
c0002c42:	89 c1                	mov    ecx,eax
c0002c44:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002c49:	01 ca                	add    edx,ecx
c0002c4b:	88 50 02             	mov    BYTE PTR [eax+0x2],dl
c0002c4e:	eb 22                	jmp    c0002c72 <read_CMOS_time+0x2c4>
c0002c50:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002c55:	0f b6 40 02          	movzx  eax,BYTE PTR [eax+0x2]
c0002c59:	0f b6 c0             	movzx  eax,al
c0002c5c:	83 ec 0c             	sub    esp,0xc
c0002c5f:	50                   	push   eax
c0002c60:	e8 00 02 00 00       	call   c0002e65 <BCD_to_bin>
c0002c65:	83 c4 10             	add    esp,0x10
c0002c68:	89 c2                	mov    edx,eax
c0002c6a:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002c6f:	88 50 02             	mov    BYTE PTR [eax+0x2],dl
c0002c72:	83 ec 0c             	sub    esp,0xc
c0002c75:	6a 07                	push   0x7
c0002c77:	e8 74 01 00 00       	call   c0002df0 <CMOS_select>
c0002c7c:	83 c4 10             	add    esp,0x10
c0002c7f:	e8 be 01 00 00       	call   c0002e42 <CMOS_read>
c0002c84:	0f b6 c0             	movzx  eax,al
c0002c87:	83 ec 0c             	sub    esp,0xc
c0002c8a:	50                   	push   eax
c0002c8b:	e8 d5 01 00 00       	call   c0002e65 <BCD_to_bin>
c0002c90:	83 c4 10             	add    esp,0x10
c0002c93:	89 c2                	mov    edx,eax
c0002c95:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002c9a:	88 50 03             	mov    BYTE PTR [eax+0x3],dl
c0002c9d:	83 ec 0c             	sub    esp,0xc
c0002ca0:	6a 08                	push   0x8
c0002ca2:	e8 49 01 00 00       	call   c0002df0 <CMOS_select>
c0002ca7:	83 c4 10             	add    esp,0x10
c0002caa:	e8 93 01 00 00       	call   c0002e42 <CMOS_read>
c0002caf:	0f b6 c0             	movzx  eax,al
c0002cb2:	83 ec 0c             	sub    esp,0xc
c0002cb5:	50                   	push   eax
c0002cb6:	e8 aa 01 00 00       	call   c0002e65 <BCD_to_bin>
c0002cbb:	83 c4 10             	add    esp,0x10
c0002cbe:	89 c2                	mov    edx,eax
c0002cc0:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002cc5:	88 50 05             	mov    BYTE PTR [eax+0x5],dl
c0002cc8:	83 ec 0c             	sub    esp,0xc
c0002ccb:	6a 09                	push   0x9
c0002ccd:	e8 1e 01 00 00       	call   c0002df0 <CMOS_select>
c0002cd2:	83 c4 10             	add    esp,0x10
c0002cd5:	e8 68 01 00 00       	call   c0002e42 <CMOS_read>
c0002cda:	0f b6 c0             	movzx  eax,al
c0002cdd:	83 ec 0c             	sub    esp,0xc
c0002ce0:	50                   	push   eax
c0002ce1:	e8 7f 01 00 00       	call   c0002e65 <BCD_to_bin>
c0002ce6:	83 c4 10             	add    esp,0x10
c0002ce9:	89 c2                	mov    edx,eax
c0002ceb:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002cf0:	88 50 06             	mov    BYTE PTR [eax+0x6],dl
c0002cf3:	83 ec 0c             	sub    esp,0xc
c0002cf6:	6a 32                	push   0x32
c0002cf8:	e8 f3 00 00 00       	call   c0002df0 <CMOS_select>
c0002cfd:	83 c4 10             	add    esp,0x10
c0002d00:	e8 3d 01 00 00       	call   c0002e42 <CMOS_read>
c0002d05:	0f b6 c0             	movzx  eax,al
c0002d08:	83 ec 0c             	sub    esp,0xc
c0002d0b:	50                   	push   eax
c0002d0c:	e8 54 01 00 00       	call   c0002e65 <BCD_to_bin>
c0002d11:	83 c4 10             	add    esp,0x10
c0002d14:	89 c2                	mov    edx,eax
c0002d16:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002d1b:	88 50 07             	mov    BYTE PTR [eax+0x7],dl
c0002d1e:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002d23:	0f b6 40 03          	movzx  eax,BYTE PTR [eax+0x3]
c0002d27:	0f b6 d8             	movzx  ebx,al
c0002d2a:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002d2f:	0f b6 40 05          	movzx  eax,BYTE PTR [eax+0x5]
c0002d33:	0f b6 c0             	movzx  eax,al
c0002d36:	8d 50 01             	lea    edx,[eax+0x1]
c0002d39:	89 d0                	mov    eax,edx
c0002d3b:	01 c0                	add    eax,eax
c0002d3d:	01 d0                	add    eax,edx
c0002d3f:	c1 e0 02             	shl    eax,0x2
c0002d42:	8d 0c 10             	lea    ecx,[eax+edx*1]
c0002d45:	ba 67 66 66 66       	mov    edx,0x66666667
c0002d4a:	89 c8                	mov    eax,ecx
c0002d4c:	f7 ea                	imul   edx
c0002d4e:	d1 fa                	sar    edx,1
c0002d50:	89 c8                	mov    eax,ecx
c0002d52:	c1 f8 1f             	sar    eax,0x1f
c0002d55:	29 c2                	sub    edx,eax
c0002d57:	01 da                	add    edx,ebx
c0002d59:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002d5e:	0f b6 40 06          	movzx  eax,BYTE PTR [eax+0x6]
c0002d62:	0f b6 c0             	movzx  eax,al
c0002d65:	01 c2                	add    edx,eax
c0002d67:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002d6c:	0f b6 40 06          	movzx  eax,BYTE PTR [eax+0x6]
c0002d70:	c0 e8 02             	shr    al,0x2
c0002d73:	0f b6 c0             	movzx  eax,al
c0002d76:	01 c2                	add    edx,eax
c0002d78:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002d7d:	0f b6 40 07          	movzx  eax,BYTE PTR [eax+0x7]
c0002d81:	c0 e8 02             	shr    al,0x2
c0002d84:	0f b6 c0             	movzx  eax,al
c0002d87:	8d 0c 02             	lea    ecx,[edx+eax*1]
c0002d8a:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002d8f:	0f b6 40 07          	movzx  eax,BYTE PTR [eax+0x7]
c0002d93:	0f b6 d0             	movzx  edx,al
c0002d96:	89 d0                	mov    eax,edx
c0002d98:	c1 e0 02             	shl    eax,0x2
c0002d9b:	01 d0                	add    eax,edx
c0002d9d:	01 c1                	add    ecx,eax
c0002d9f:	ba 93 24 49 92       	mov    edx,0x92492493
c0002da4:	89 c8                	mov    eax,ecx
c0002da6:	f7 ea                	imul   edx
c0002da8:	8d 04 0a             	lea    eax,[edx+ecx*1]
c0002dab:	c1 f8 02             	sar    eax,0x2
c0002dae:	89 c2                	mov    edx,eax
c0002db0:	89 c8                	mov    eax,ecx
c0002db2:	c1 f8 1f             	sar    eax,0x1f
c0002db5:	29 c2                	sub    edx,eax
c0002db7:	89 d0                	mov    eax,edx
c0002db9:	c1 e0 03             	shl    eax,0x3
c0002dbc:	29 d0                	sub    eax,edx
c0002dbe:	29 c1                	sub    ecx,eax
c0002dc0:	89 ca                	mov    edx,ecx
c0002dc2:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002dc7:	88 50 04             	mov    BYTE PTR [eax+0x4],dl
c0002dca:	83 ec 08             	sub    esp,0x8
c0002dcd:	6a 0c                	push   0xc
c0002dcf:	6a 70                	push   0x70
c0002dd1:	e8 a8 e7 ff ff       	call   c000157e <outb>
c0002dd6:	83 c4 10             	add    esp,0x10
c0002dd9:	83 ec 0c             	sub    esp,0xc
c0002ddc:	6a 71                	push   0x71
c0002dde:	e8 7e e7 ff ff       	call   c0001561 <inb>
c0002de3:	83 c4 10             	add    esp,0x10
c0002de6:	b8 00 00 00 00       	mov    eax,0x0
c0002deb:	8b 5d fc             	mov    ebx,DWORD PTR [ebp-0x4]
c0002dee:	c9                   	leave
c0002def:	c3                   	ret

c0002df0 <CMOS_select>:
c0002df0:	55                   	push   ebp
c0002df1:	89 e5                	mov    ebp,esp
c0002df3:	83 ec 18             	sub    esp,0x18
c0002df6:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002df9:	88 45 f4             	mov    BYTE PTR [ebp-0xc],al
c0002dfc:	0f b6 45 f4          	movzx  eax,BYTE PTR [ebp-0xc]
c0002e00:	83 c8 80             	or     eax,0xffffff80
c0002e03:	0f b6 c0             	movzx  eax,al
c0002e06:	83 ec 08             	sub    esp,0x8
c0002e09:	50                   	push   eax
c0002e0a:	6a 70                	push   0x70
c0002e0c:	e8 6d e7 ff ff       	call   c000157e <outb>
c0002e11:	83 c4 10             	add    esp,0x10
c0002e14:	e8 c4 e7 ff ff       	call   c00015dd <io_wait>
c0002e19:	90                   	nop
c0002e1a:	c9                   	leave
c0002e1b:	c3                   	ret

c0002e1c <CMOS_write>:
c0002e1c:	55                   	push   ebp
c0002e1d:	89 e5                	mov    ebp,esp
c0002e1f:	83 ec 18             	sub    esp,0x18
c0002e22:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002e25:	88 45 f4             	mov    BYTE PTR [ebp-0xc],al
c0002e28:	0f b6 45 f4          	movzx  eax,BYTE PTR [ebp-0xc]
c0002e2c:	83 ec 08             	sub    esp,0x8
c0002e2f:	50                   	push   eax
c0002e30:	6a 71                	push   0x71
c0002e32:	e8 47 e7 ff ff       	call   c000157e <outb>
c0002e37:	83 c4 10             	add    esp,0x10
c0002e3a:	e8 9e e7 ff ff       	call   c00015dd <io_wait>
c0002e3f:	90                   	nop
c0002e40:	c9                   	leave
c0002e41:	c3                   	ret

c0002e42 <CMOS_read>:
c0002e42:	55                   	push   ebp
c0002e43:	89 e5                	mov    ebp,esp
c0002e45:	83 ec 18             	sub    esp,0x18
c0002e48:	83 ec 0c             	sub    esp,0xc
c0002e4b:	6a 71                	push   0x71
c0002e4d:	e8 0f e7 ff ff       	call   c0001561 <inb>
c0002e52:	83 c4 10             	add    esp,0x10
c0002e55:	0f b6 c0             	movzx  eax,al
c0002e58:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0002e5b:	e8 7d e7 ff ff       	call   c00015dd <io_wait>
c0002e60:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0002e63:	c9                   	leave
c0002e64:	c3                   	ret

c0002e65 <BCD_to_bin>:
c0002e65:	55                   	push   ebp
c0002e66:	89 e5                	mov    ebp,esp
c0002e68:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002e6b:	c1 e8 04             	shr    eax,0x4
c0002e6e:	89 c2                	mov    edx,eax
c0002e70:	89 d0                	mov    eax,edx
c0002e72:	c1 e0 02             	shl    eax,0x2
c0002e75:	01 d0                	add    eax,edx
c0002e77:	01 c0                	add    eax,eax
c0002e79:	89 c2                	mov    edx,eax
c0002e7b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002e7e:	83 e0 0f             	and    eax,0xf
c0002e81:	01 d0                	add    eax,edx
c0002e83:	5d                   	pop    ebp
c0002e84:	c3                   	ret

c0002e85 <int_as_str>:
c0002e85:	55                   	push   ebp
c0002e86:	89 e5                	mov    ebp,esp
c0002e88:	83 ec 14             	sub    esp,0x14
c0002e8b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0002e8e:	88 45 ec             	mov    BYTE PTR [ebp-0x14],al
c0002e91:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002e94:	c6 00 00             	mov    BYTE PTR [eax],0x0
c0002e97:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002e9a:	83 c0 01             	add    eax,0x1
c0002e9d:	c6 00 00             	mov    BYTE PTR [eax],0x0
c0002ea0:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
c0002ea7:	0f b6 4d ec          	movzx  ecx,BYTE PTR [ebp-0x14]
c0002eab:	ba cd ff ff ff       	mov    edx,0xffffffcd
c0002eb0:	89 d0                	mov    eax,edx
c0002eb2:	f6 e1                	mul    cl
c0002eb4:	66 c1 e8 08          	shr    ax,0x8
c0002eb8:	89 c2                	mov    edx,eax
c0002eba:	c0 ea 03             	shr    dl,0x3
c0002ebd:	89 d0                	mov    eax,edx
c0002ebf:	c1 e0 02             	shl    eax,0x2
c0002ec2:	01 d0                	add    eax,edx
c0002ec4:	01 c0                	add    eax,eax
c0002ec6:	29 c1                	sub    ecx,eax
c0002ec8:	89 ca                	mov    edx,ecx
c0002eca:	8d 4a 30             	lea    ecx,[edx+0x30]
c0002ecd:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0002ed0:	8d 50 01             	lea    edx,[eax+0x1]
c0002ed3:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
c0002ed6:	89 c2                	mov    edx,eax
c0002ed8:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002edb:	01 d0                	add    eax,edx
c0002edd:	89 ca                	mov    edx,ecx
c0002edf:	88 10                	mov    BYTE PTR [eax],dl
c0002ee1:	0f b6 45 ec          	movzx  eax,BYTE PTR [ebp-0x14]
c0002ee5:	ba cd ff ff ff       	mov    edx,0xffffffcd
c0002eea:	f6 e2                	mul    dl
c0002eec:	66 c1 e8 08          	shr    ax,0x8
c0002ef0:	c0 e8 03             	shr    al,0x3
c0002ef3:	88 45 ec             	mov    BYTE PTR [ebp-0x14],al
c0002ef6:	80 7d ec 00          	cmp    BYTE PTR [ebp-0x14],0x0
c0002efa:	75 ab                	jne    c0002ea7 <int_as_str+0x22>
c0002efc:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
c0002f03:	eb 45                	jmp    c0002f4a <int_as_str+0xc5>
c0002f05:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0002f08:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002f0b:	01 d0                	add    eax,edx
c0002f0d:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0002f10:	88 45 f7             	mov    BYTE PTR [ebp-0x9],al
c0002f13:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0002f16:	83 e8 01             	sub    eax,0x1
c0002f19:	2b 45 f8             	sub    eax,DWORD PTR [ebp-0x8]
c0002f1c:	89 c2                	mov    edx,eax
c0002f1e:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002f21:	01 d0                	add    eax,edx
c0002f23:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
c0002f26:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
c0002f29:	01 ca                	add    edx,ecx
c0002f2b:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0002f2e:	88 02                	mov    BYTE PTR [edx],al
c0002f30:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0002f33:	83 e8 01             	sub    eax,0x1
c0002f36:	2b 45 f8             	sub    eax,DWORD PTR [ebp-0x8]
c0002f39:	89 c2                	mov    edx,eax
c0002f3b:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002f3e:	01 c2                	add    edx,eax
c0002f40:	0f b6 45 f7          	movzx  eax,BYTE PTR [ebp-0x9]
c0002f44:	88 02                	mov    BYTE PTR [edx],al
c0002f46:	83 45 f8 01          	add    DWORD PTR [ebp-0x8],0x1
c0002f4a:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0002f4d:	89 c2                	mov    edx,eax
c0002f4f:	c1 ea 1f             	shr    edx,0x1f
c0002f52:	01 d0                	add    eax,edx
c0002f54:	d1 f8                	sar    eax,1
c0002f56:	39 45 f8             	cmp    DWORD PTR [ebp-0x8],eax
c0002f59:	7c aa                	jl     c0002f05 <int_as_str+0x80>
c0002f5b:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002f5e:	83 c0 01             	add    eax,0x1
c0002f61:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0002f64:	84 c0                	test   al,al
c0002f66:	75 14                	jne    c0002f7c <int_as_str+0xf7>
c0002f68:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002f6b:	8d 50 01             	lea    edx,[eax+0x1]
c0002f6e:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002f71:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0002f74:	88 02                	mov    BYTE PTR [edx],al
c0002f76:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0002f79:	c6 00 30             	mov    BYTE PTR [eax],0x30
c0002f7c:	90                   	nop
c0002f7d:	c9                   	leave
c0002f7e:	c3                   	ret

c0002f7f <sysclock_get_string>:
c0002f7f:	55                   	push   ebp
c0002f80:	89 e5                	mov    ebp,esp
c0002f82:	83 ec 10             	sub    esp,0x10
c0002f85:	c7 45 fc ec 3a 00 c0 	mov    DWORD PTR [ebp-0x4],0xc0003aec
c0002f8c:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002f91:	0f b6 40 03          	movzx  eax,BYTE PTR [eax+0x3]
c0002f95:	0f b6 c0             	movzx  eax,al
c0002f98:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
c0002f9b:	50                   	push   eax
c0002f9c:	e8 e4 fe ff ff       	call   c0002e85 <int_as_str>
c0002fa1:	83 c4 08             	add    esp,0x8
c0002fa4:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0002fa9:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
c0002fac:	0f b6 12             	movzx  edx,BYTE PTR [edx]
c0002faf:	88 10                	mov    BYTE PTR [eax],dl
c0002fb1:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0002fb6:	8d 50 01             	lea    edx,[eax+0x1]
c0002fb9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0002fbc:	0f b6 40 01          	movzx  eax,BYTE PTR [eax+0x1]
c0002fc0:	88 02                	mov    BYTE PTR [edx],al
c0002fc2:	c7 45 fc ec 3a 00 c0 	mov    DWORD PTR [ebp-0x4],0xc0003aec
c0002fc9:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c0002fce:	0f b6 40 05          	movzx  eax,BYTE PTR [eax+0x5]
c0002fd2:	0f b6 c0             	movzx  eax,al
c0002fd5:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
c0002fd8:	50                   	push   eax
c0002fd9:	e8 a7 fe ff ff       	call   c0002e85 <int_as_str>
c0002fde:	83 c4 08             	add    esp,0x8
c0002fe1:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0002fe6:	8d 50 03             	lea    edx,[eax+0x3]
c0002fe9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0002fec:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0002fef:	88 02                	mov    BYTE PTR [edx],al
c0002ff1:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0002ff6:	8d 50 04             	lea    edx,[eax+0x4]
c0002ff9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0002ffc:	0f b6 40 01          	movzx  eax,BYTE PTR [eax+0x1]
c0003000:	88 02                	mov    BYTE PTR [edx],al
c0003002:	c7 45 fc ec 3a 00 c0 	mov    DWORD PTR [ebp-0x4],0xc0003aec
c0003009:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c000300e:	0f b6 40 07          	movzx  eax,BYTE PTR [eax+0x7]
c0003012:	0f b6 c0             	movzx  eax,al
c0003015:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
c0003018:	50                   	push   eax
c0003019:	e8 67 fe ff ff       	call   c0002e85 <int_as_str>
c000301e:	83 c4 08             	add    esp,0x8
c0003021:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0003026:	8d 50 06             	lea    edx,[eax+0x6]
c0003029:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000302c:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c000302f:	88 02                	mov    BYTE PTR [edx],al
c0003031:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0003036:	8d 50 07             	lea    edx,[eax+0x7]
c0003039:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000303c:	0f b6 40 01          	movzx  eax,BYTE PTR [eax+0x1]
c0003040:	88 02                	mov    BYTE PTR [edx],al
c0003042:	c7 45 fc ec 3a 00 c0 	mov    DWORD PTR [ebp-0x4],0xc0003aec
c0003049:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c000304e:	0f b6 40 06          	movzx  eax,BYTE PTR [eax+0x6]
c0003052:	0f b6 c0             	movzx  eax,al
c0003055:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
c0003058:	50                   	push   eax
c0003059:	e8 27 fe ff ff       	call   c0002e85 <int_as_str>
c000305e:	83 c4 08             	add    esp,0x8
c0003061:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0003066:	8d 50 08             	lea    edx,[eax+0x8]
c0003069:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000306c:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c000306f:	88 02                	mov    BYTE PTR [edx],al
c0003071:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0003076:	8d 50 09             	lea    edx,[eax+0x9]
c0003079:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000307c:	0f b6 40 01          	movzx  eax,BYTE PTR [eax+0x1]
c0003080:	88 02                	mov    BYTE PTR [edx],al
c0003082:	c7 45 fc ec 3a 00 c0 	mov    DWORD PTR [ebp-0x4],0xc0003aec
c0003089:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c000308e:	0f b6 40 02          	movzx  eax,BYTE PTR [eax+0x2]
c0003092:	0f b6 c0             	movzx  eax,al
c0003095:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
c0003098:	50                   	push   eax
c0003099:	e8 e7 fd ff ff       	call   c0002e85 <int_as_str>
c000309e:	83 c4 08             	add    esp,0x8
c00030a1:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c00030a6:	8d 50 0b             	lea    edx,[eax+0xb]
c00030a9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00030ac:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c00030af:	88 02                	mov    BYTE PTR [edx],al
c00030b1:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c00030b6:	8d 50 0c             	lea    edx,[eax+0xc]
c00030b9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00030bc:	0f b6 40 01          	movzx  eax,BYTE PTR [eax+0x1]
c00030c0:	88 02                	mov    BYTE PTR [edx],al
c00030c2:	c7 45 fc ec 3a 00 c0 	mov    DWORD PTR [ebp-0x4],0xc0003aec
c00030c9:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c00030ce:	0f b6 40 01          	movzx  eax,BYTE PTR [eax+0x1]
c00030d2:	0f b6 c0             	movzx  eax,al
c00030d5:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
c00030d8:	50                   	push   eax
c00030d9:	e8 a7 fd ff ff       	call   c0002e85 <int_as_str>
c00030de:	83 c4 08             	add    esp,0x8
c00030e1:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c00030e6:	8d 50 0e             	lea    edx,[eax+0xe]
c00030e9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00030ec:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c00030ef:	88 02                	mov    BYTE PTR [edx],al
c00030f1:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c00030f6:	8d 50 0f             	lea    edx,[eax+0xf]
c00030f9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00030fc:	0f b6 40 01          	movzx  eax,BYTE PTR [eax+0x1]
c0003100:	88 02                	mov    BYTE PTR [edx],al
c0003102:	c7 45 fc ec 3a 00 c0 	mov    DWORD PTR [ebp-0x4],0xc0003aec
c0003109:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c000310e:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c0003111:	0f b6 c0             	movzx  eax,al
c0003114:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
c0003117:	50                   	push   eax
c0003118:	e8 68 fd ff ff       	call   c0002e85 <int_as_str>
c000311d:	83 c4 08             	add    esp,0x8
c0003120:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0003125:	8d 50 11             	lea    edx,[eax+0x11]
c0003128:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000312b:	0f b6 00             	movzx  eax,BYTE PTR [eax]
c000312e:	88 02                	mov    BYTE PTR [edx],al
c0003130:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0003135:	8d 50 12             	lea    edx,[eax+0x12]
c0003138:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000313b:	0f b6 40 01          	movzx  eax,BYTE PTR [eax+0x1]
c000313f:	88 02                	mov    BYTE PTR [edx],al
c0003141:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0003146:	83 c0 13             	add    eax,0x13
c0003149:	c6 00 00             	mov    BYTE PTR [eax],0x0
c000314c:	a1 a0 4b 00 c0       	mov    eax,ds:0xc0004ba0
c0003151:	c9                   	leave
c0003152:	c3                   	ret

c0003153 <get_sysclock>:
c0003153:	55                   	push   ebp
c0003154:	89 e5                	mov    ebp,esp
c0003156:	a1 9c 4b 00 c0       	mov    eax,ds:0xc0004b9c
c000315b:	5d                   	pop    ebp
c000315c:	c3                   	ret

c000315d <sc_request_show_tty>:
c000315d:	55                   	push   ebp
c000315e:	89 e5                	mov    ebp,esp
c0003160:	83 ec 18             	sub    esp,0x18
c0003163:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0003166:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c0003169:	83 7d f0 00          	cmp    DWORD PTR [ebp-0x10],0x0
c000316d:	74 15                	je     c0003184 <sc_request_show_tty+0x27>
c000316f:	e8 7e e4 ff ff       	call   c00015f2 <tty_get_current_handle>
c0003174:	39 45 f0             	cmp    DWORD PTR [ebp-0x10],eax
c0003177:	74 0b                	je     c0003184 <sc_request_show_tty+0x27>
c0003179:	0f b6 05 a4 4b 00 c0 	movzx  eax,BYTE PTR ds:0xc0004ba4
c0003180:	84 c0                	test   al,al
c0003182:	74 0a                	je     c000318e <sc_request_show_tty+0x31>
c0003184:	b8 00 00 00 00       	mov    eax,0x0
c0003189:	e9 cc 00 00 00       	jmp    c000325a <sc_request_show_tty+0xfd>
c000318e:	c6 05 a4 4b 00 c0 01 	mov    BYTE PTR ds:0xc0004ba4,0x1
c0003195:	c7 45 ec 00 80 0b 00 	mov    DWORD PTR [ebp-0x14],0xb8000
c000319c:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
c00031a3:	eb 71                	jmp    c0003216 <sc_request_show_tty+0xb9>
c00031a5:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00031a8:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c00031ab:	89 d0                	mov    eax,edx
c00031ad:	c1 e0 02             	shl    eax,0x2
c00031b0:	01 d0                	add    eax,edx
c00031b2:	8d 14 85 00 00 00 00 	lea    edx,[eax*4+0x0]
c00031b9:	01 c2                	add    edx,eax
c00031bb:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00031be:	01 c2                	add    edx,eax
c00031c0:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00031c3:	83 c2 08             	add    edx,0x8
c00031c6:	0f b7 4c 50 08       	movzx  ecx,WORD PTR [eax+edx*2+0x8]
c00031cb:	8b 55 ec             	mov    edx,DWORD PTR [ebp-0x14]
c00031ce:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00031d1:	01 d0                	add    eax,edx
c00031d3:	89 ca                	mov    edx,ecx
c00031d5:	88 10                	mov    BYTE PTR [eax],dl
c00031d7:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00031da:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c00031dd:	89 d0                	mov    eax,edx
c00031df:	c1 e0 02             	shl    eax,0x2
c00031e2:	01 d0                	add    eax,edx
c00031e4:	8d 14 85 00 00 00 00 	lea    edx,[eax*4+0x0]
c00031eb:	01 c2                	add    edx,eax
c00031ed:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00031f0:	01 c2                	add    edx,eax
c00031f2:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00031f5:	83 c2 08             	add    edx,0x8
c00031f8:	0f b7 44 50 08       	movzx  eax,WORD PTR [eax+edx*2+0x8]
c00031fd:	66 c1 e8 08          	shr    ax,0x8
c0003201:	89 c1                	mov    ecx,eax
c0003203:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0003206:	8d 50 01             	lea    edx,[eax+0x1]
c0003209:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c000320c:	01 d0                	add    eax,edx
c000320e:	89 ca                	mov    edx,ecx
c0003210:	88 10                	mov    BYTE PTR [eax],dl
c0003212:	83 45 f4 02          	add    DWORD PTR [ebp-0xc],0x2
c0003216:	81 7d f4 cf 07 00 00 	cmp    DWORD PTR [ebp-0xc],0x7cf
c000321d:	76 86                	jbe    c00031a5 <sc_request_show_tty+0x48>
c000321f:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c0003222:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c0003226:	0f b6 d0             	movzx  edx,al
c0003229:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c000322c:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c0003230:	0f b6 c0             	movzx  eax,al
c0003233:	83 ec 08             	sub    esp,0x8
c0003236:	52                   	push   edx
c0003237:	50                   	push   eax
c0003238:	e8 a7 00 00 00       	call   c00032e4 <sc_set_cursor_pos>
c000323d:	83 c4 10             	add    esp,0x10
c0003240:	83 ec 0c             	sub    esp,0xc
c0003243:	ff 75 f0             	push   DWORD PTR [ebp-0x10]
c0003246:	e8 b1 e3 ff ff       	call   c00015fc <tty_set_current_handle>
c000324b:	83 c4 10             	add    esp,0x10
c000324e:	c6 05 a4 4b 00 c0 00 	mov    BYTE PTR ds:0xc0004ba4,0x0
c0003255:	b8 01 00 00 00       	mov    eax,0x1
c000325a:	c9                   	leave
c000325b:	c3                   	ret

c000325c <sc_poll_tty_buf>:
c000325c:	55                   	push   ebp
c000325d:	89 e5                	mov    ebp,esp
c000325f:	83 ec 18             	sub    esp,0x18
c0003262:	e8 8b e3 ff ff       	call   c00015f2 <tty_get_current_handle>
c0003267:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c000326a:	83 7d f0 00          	cmp    DWORD PTR [ebp-0x10],0x0
c000326e:	74 71                	je     c00032e1 <sc_poll_tty_buf+0x85>
c0003270:	c7 45 ec 00 80 0b 00 	mov    DWORD PTR [ebp-0x14],0xb8000
c0003277:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
c000327e:	eb 35                	jmp    c00032b5 <sc_poll_tty_buf+0x59>
c0003280:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c0003283:	8b 50 14             	mov    edx,DWORD PTR [eax+0x14]
c0003286:	89 d0                	mov    eax,edx
c0003288:	c1 e0 02             	shl    eax,0x2
c000328b:	01 d0                	add    eax,edx
c000328d:	c1 e0 04             	shl    eax,0x4
c0003290:	89 c2                	mov    edx,eax
c0003292:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0003295:	8d 0c 02             	lea    ecx,[edx+eax*1]
c0003298:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000329b:	8d 14 00             	lea    edx,[eax+eax*1]
c000329e:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00032a1:	01 c2                	add    edx,eax
c00032a3:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00032a6:	83 c1 08             	add    ecx,0x8
c00032a9:	0f b7 44 48 08       	movzx  eax,WORD PTR [eax+ecx*2+0x8]
c00032ae:	66 89 02             	mov    WORD PTR [edx],ax
c00032b1:	83 45 f4 01          	add    DWORD PTR [ebp-0xc],0x1
c00032b5:	81 7d f4 cf 07 00 00 	cmp    DWORD PTR [ebp-0xc],0x7cf
c00032bc:	7e c2                	jle    c0003280 <sc_poll_tty_buf+0x24>
c00032be:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00032c1:	0f b6 40 11          	movzx  eax,BYTE PTR [eax+0x11]
c00032c5:	0f b6 d0             	movzx  edx,al
c00032c8:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c00032cb:	0f b6 40 10          	movzx  eax,BYTE PTR [eax+0x10]
c00032cf:	0f b6 c0             	movzx  eax,al
c00032d2:	83 ec 08             	sub    esp,0x8
c00032d5:	52                   	push   edx
c00032d6:	50                   	push   eax
c00032d7:	e8 08 00 00 00       	call   c00032e4 <sc_set_cursor_pos>
c00032dc:	83 c4 10             	add    esp,0x10
c00032df:	eb 01                	jmp    c00032e2 <sc_poll_tty_buf+0x86>
c00032e1:	90                   	nop
c00032e2:	c9                   	leave
c00032e3:	c3                   	ret

c00032e4 <sc_set_cursor_pos>:
c00032e4:	55                   	push   ebp
c00032e5:	89 e5                	mov    ebp,esp
c00032e7:	83 ec 18             	sub    esp,0x18
c00032ea:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00032ed:	89 c2                	mov    edx,eax
c00032ef:	89 d0                	mov    eax,edx
c00032f1:	c1 e0 02             	shl    eax,0x2
c00032f4:	01 d0                	add    eax,edx
c00032f6:	c1 e0 04             	shl    eax,0x4
c00032f9:	89 c2                	mov    edx,eax
c00032fb:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00032fe:	01 d0                	add    eax,edx
c0003300:	66 89 45 f6          	mov    WORD PTR [ebp-0xa],ax
c0003304:	0f b7 05 2c 3f 00 c0 	movzx  eax,WORD PTR ds:0xc0003f2c
c000330b:	66 39 45 f6          	cmp    WORD PTR [ebp-0xa],ax
c000330f:	74 62                	je     c0003373 <sc_set_cursor_pos+0x8f>
c0003311:	0f b7 45 f6          	movzx  eax,WORD PTR [ebp-0xa]
c0003315:	66 a3 2c 3f 00 c0    	mov    ds:0xc0003f2c,ax
c000331b:	83 ec 08             	sub    esp,0x8
c000331e:	6a 0e                	push   0xe
c0003320:	68 d4 03 00 00       	push   0x3d4
c0003325:	e8 54 e2 ff ff       	call   c000157e <outb>
c000332a:	83 c4 10             	add    esp,0x10
c000332d:	0f b7 45 f6          	movzx  eax,WORD PTR [ebp-0xa]
c0003331:	66 c1 f8 08          	sar    ax,0x8
c0003335:	0f b6 c0             	movzx  eax,al
c0003338:	83 ec 08             	sub    esp,0x8
c000333b:	50                   	push   eax
c000333c:	68 d5 03 00 00       	push   0x3d5
c0003341:	e8 38 e2 ff ff       	call   c000157e <outb>
c0003346:	83 c4 10             	add    esp,0x10
c0003349:	83 ec 08             	sub    esp,0x8
c000334c:	6a 0f                	push   0xf
c000334e:	68 d4 03 00 00       	push   0x3d4
c0003353:	e8 26 e2 ff ff       	call   c000157e <outb>
c0003358:	83 c4 10             	add    esp,0x10
c000335b:	0f b7 45 f6          	movzx  eax,WORD PTR [ebp-0xa]
c000335f:	0f b6 c0             	movzx  eax,al
c0003362:	83 ec 08             	sub    esp,0x8
c0003365:	50                   	push   eax
c0003366:	68 d5 03 00 00       	push   0x3d5
c000336b:	e8 0e e2 ff ff       	call   c000157e <outb>
c0003370:	83 c4 10             	add    esp,0x10
c0003373:	90                   	nop
c0003374:	c9                   	leave
c0003375:	c3                   	ret

c0003376 <kMain>:
c0003376:	55                   	push   ebp
c0003377:	89 e5                	mov    ebp,esp
c0003379:	83 ec 08             	sub    esp,0x8
c000337c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000337f:	a3 a8 4b 00 c0       	mov    ds:0xc0004ba8,eax
c0003384:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0003387:	a3 ac 4b 00 c0       	mov    ds:0xc0004bac,eax
c000338c:	fa                   	cli
c000338d:	a1 ac 4b 00 c0       	mov    eax,ds:0xc0004bac
c0003392:	83 ec 0c             	sub    esp,0xc
c0003395:	50                   	push   eax
c0003396:	e8 46 02 00 00       	call   c00035e1 <mem_migrate>
c000339b:	83 c4 10             	add    esp,0x10
c000339e:	e8 8a cc ff ff       	call   c000002d <GDT_Initialize>
c00033a3:	e8 01 ce ff ff       	call   c00001a9 <IDT_Initialize>
c00033a8:	e8 5d e2 ff ff       	call   c000160a <tty_get_new_handle>
c00033ad:	a3 b0 4b 00 c0       	mov    ds:0xc0004bb0,eax
c00033b2:	e8 07 f5 ff ff       	call   c00028be <sysclock_init>
c00033b7:	e8 b5 dc ff ff       	call   c0001071 <sched_Initialize>
c00033bc:	83 ec 08             	sub    esp,0x8
c00033bf:	68 ef 3a 00 c0       	push   0xc0003aef
c00033c4:	68 fa 13 00 c0       	push   0xc00013fa
c00033c9:	e8 c3 dc ff ff       	call   c0001091 <sched_AddProc>
c00033ce:	83 c4 10             	add    esp,0x10
c00033d1:	83 ec 08             	sub    esp,0x8
c00033d4:	68 fd 3a 00 c0       	push   0xc0003afd
c00033d9:	68 ea 33 00 c0       	push   0xc00033ea
c00033de:	e8 ae dc ff ff       	call   c0001091 <sched_AddProc>
c00033e3:	83 c4 10             	add    esp,0x10
c00033e6:	fb                   	sti
c00033e7:	f4                   	hlt
c00033e8:	eb fd                	jmp    c00033e7 <kMain+0x71>

c00033ea <kWorker_init>:
c00033ea:	55                   	push   ebp
c00033eb:	89 e5                	mov    ebp,esp
c00033ed:	83 ec 08             	sub    esp,0x8
c00033f0:	fa                   	cli
c00033f1:	e8 1a d9 ff ff       	call   c0000d10 <freeIDPages>
c00033f6:	eb fe                	jmp    c00033f6 <kWorker_init+0xc>

c00033f8 <get_unallocated_virtual_address_high>:
c00033f8:	55                   	push   ebp
c00033f9:	89 e5                	mov    ebp,esp
c00033fb:	83 ec 20             	sub    esp,0x20
c00033fe:	c7 45 fc 00 00 00 c0 	mov    DWORD PTR [ebp-0x4],0xc0000000
c0003405:	81 45 fc 00 10 00 00 	add    DWORD PTR [ebp-0x4],0x1000
c000340c:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000340f:	c1 e8 16             	shr    eax,0x16
c0003412:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c0003415:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0003418:	c1 e8 0c             	shr    eax,0xc
c000341b:	25 ff 03 00 00       	and    eax,0x3ff
c0003420:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0003423:	c7 45 f0 00 f0 ff ff 	mov    DWORD PTR [ebp-0x10],0xfffff000
c000342a:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c000342d:	c1 e0 0c             	shl    eax,0xc
c0003430:	2d 00 00 40 00       	sub    eax,0x400000
c0003435:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c0003438:	eb 33                	jmp    c000346d <get_unallocated_virtual_address_high+0x75>
c000343a:	81 45 fc 00 10 00 00 	add    DWORD PTR [ebp-0x4],0x1000
c0003441:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0003444:	c1 e8 16             	shr    eax,0x16
c0003447:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c000344a:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000344d:	c1 e8 0c             	shr    eax,0xc
c0003450:	25 ff 03 00 00       	and    eax,0x3ff
c0003455:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0003458:	c7 45 f0 00 f0 ff ff 	mov    DWORD PTR [ebp-0x10],0xfffff000
c000345f:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0003462:	c1 e0 0c             	shl    eax,0xc
c0003465:	2d 00 00 40 00       	sub    eax,0x400000
c000346a:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c000346d:	83 7d fc ff          	cmp    DWORD PTR [ebp-0x4],0xffffffff
c0003471:	74 30                	je     c00034a3 <get_unallocated_virtual_address_high+0xab>
c0003473:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0003476:	8d 14 85 00 00 00 00 	lea    edx,[eax*4+0x0]
c000347d:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c0003480:	01 d0                	add    eax,edx
c0003482:	8b 00                	mov    eax,DWORD PTR [eax]
c0003484:	83 e0 01             	and    eax,0x1
c0003487:	85 c0                	test   eax,eax
c0003489:	74 18                	je     c00034a3 <get_unallocated_virtual_address_high+0xab>
c000348b:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000348e:	8d 14 85 00 00 00 00 	lea    edx,[eax*4+0x0]
c0003495:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c0003498:	01 d0                	add    eax,edx
c000349a:	8b 00                	mov    eax,DWORD PTR [eax]
c000349c:	83 e0 01             	and    eax,0x1
c000349f:	85 c0                	test   eax,eax
c00034a1:	75 97                	jne    c000343a <get_unallocated_virtual_address_high+0x42>
c00034a3:	83 7d fc ff          	cmp    DWORD PTR [ebp-0x4],0xffffffff
c00034a7:	74 09                	je     c00034b2 <get_unallocated_virtual_address_high+0xba>
c00034a9:	81 7d fc ff ff ff bf 	cmp    DWORD PTR [ebp-0x4],0xbfffffff
c00034b0:	77 07                	ja     c00034b9 <get_unallocated_virtual_address_high+0xc1>
c00034b2:	b8 00 00 00 00       	mov    eax,0x0
c00034b7:	eb 03                	jmp    c00034bc <get_unallocated_virtual_address_high+0xc4>
c00034b9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00034bc:	c9                   	leave
c00034bd:	c3                   	ret

c00034be <mem_check_allocated>:
c00034be:	55                   	push   ebp
c00034bf:	89 e5                	mov    ebp,esp
c00034c1:	83 ec 10             	sub    esp,0x10
c00034c4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00034c7:	c1 e8 16             	shr    eax,0x16
c00034ca:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c00034cd:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00034d0:	c1 e8 0c             	shr    eax,0xc
c00034d3:	25 ff 03 00 00       	and    eax,0x3ff
c00034d8:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c00034db:	c7 45 f4 00 f0 ff ff 	mov    DWORD PTR [ebp-0xc],0xfffff000
c00034e2:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00034e5:	c1 e0 0c             	shl    eax,0xc
c00034e8:	2d 00 00 40 00       	sub    eax,0x400000
c00034ed:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c00034f0:	83 7d 08 ff          	cmp    DWORD PTR [ebp+0x8],0xffffffff
c00034f4:	74 37                	je     c000352d <mem_check_allocated+0x6f>
c00034f6:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00034f9:	8d 14 85 00 00 00 00 	lea    edx,[eax*4+0x0]
c0003500:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0003503:	01 d0                	add    eax,edx
c0003505:	8b 00                	mov    eax,DWORD PTR [eax]
c0003507:	83 e0 01             	and    eax,0x1
c000350a:	85 c0                	test   eax,eax
c000350c:	74 1f                	je     c000352d <mem_check_allocated+0x6f>
c000350e:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
c0003511:	8d 14 85 00 00 00 00 	lea    edx,[eax*4+0x0]
c0003518:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
c000351b:	01 d0                	add    eax,edx
c000351d:	8b 00                	mov    eax,DWORD PTR [eax]
c000351f:	83 e0 01             	and    eax,0x1
c0003522:	85 c0                	test   eax,eax
c0003524:	74 07                	je     c000352d <mem_check_allocated+0x6f>
c0003526:	b8 01 00 00 00       	mov    eax,0x1
c000352b:	eb 05                	jmp    c0003532 <mem_check_allocated+0x74>
c000352d:	b8 00 00 00 00       	mov    eax,0x0
c0003532:	c9                   	leave
c0003533:	c3                   	ret

c0003534 <get_next_free_page>:
c0003534:	55                   	push   ebp
c0003535:	89 e5                	mov    ebp,esp
c0003537:	83 ec 18             	sub    esp,0x18
c000353a:	c7 45 f4 00 50 00 c0 	mov    DWORD PTR [ebp-0xc],0xc0005000
c0003541:	eb 09                	jmp    c000354c <get_next_free_page+0x18>
c0003543:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0003546:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
c0003549:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c000354c:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000354f:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
c0003552:	85 c0                	test   eax,eax
c0003554:	75 ed                	jne    c0003543 <get_next_free_page+0xf>
c0003556:	eb 30                	jmp    c0003588 <get_next_free_page+0x54>
c0003558:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000355b:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
c000355e:	85 c0                	test   eax,eax
c0003560:	74 15                	je     c0003577 <get_next_free_page+0x43>
c0003562:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0003565:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
c0003568:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c000356b:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000356e:	c7 40 0c 00 00 00 00 	mov    DWORD PTR [eax+0xc],0x0
c0003575:	eb 11                	jmp    c0003588 <get_next_free_page+0x54>
c0003577:	c7 05 c4 4b 00 c0 00 	mov    DWORD PTR ds:0xc0004bc4,0x0
c000357e:	00 00 00 
c0003581:	b8 00 00 00 00       	mov    eax,0x0
c0003586:	eb 57                	jmp    c00035df <get_next_free_page+0xab>
c0003588:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000358b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c000358e:	3d 00 10 00 00       	cmp    eax,0x1000
c0003593:	76 c3                	jbe    c0003558 <get_next_free_page+0x24>
c0003595:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0003598:	8b 10                	mov    edx,DWORD PTR [eax]
c000359a:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000359d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c00035a0:	01 d0                	add    eax,edx
c00035a2:	2d 00 10 00 00       	sub    eax,0x1000
c00035a7:	25 00 f0 ff ff       	and    eax,0xfffff000
c00035ac:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c00035af:	e8 44 fe ff ff       	call   c00033f8 <get_unallocated_virtual_address_high>
c00035b4:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c00035b7:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00035ba:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c00035bd:	8d 90 00 f0 ff ff    	lea    edx,[eax-0x1000]
c00035c3:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00035c6:	89 50 04             	mov    DWORD PTR [eax+0x4],edx
c00035c9:	83 ec 04             	sub    esp,0x4
c00035cc:	6a 03                	push   0x3
c00035ce:	ff 75 ec             	push   DWORD PTR [ebp-0x14]
c00035d1:	ff 75 f0             	push   DWORD PTR [ebp-0x10]
c00035d4:	e8 2e 00 00 00       	call   c0003607 <map_page>
c00035d9:	83 c4 10             	add    esp,0x10
c00035dc:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00035df:	c9                   	leave
c00035e0:	c3                   	ret

c00035e1 <mem_migrate>:
c00035e1:	55                   	push   ebp
c00035e2:	89 e5                	mov    ebp,esp
c00035e4:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00035e7:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
c00035ea:	a3 c4 4b 00 c0       	mov    ds:0xc0004bc4,eax
c00035ef:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00035f2:	8b 00                	mov    eax,DWORD PTR [eax]
c00035f4:	a3 b8 4b 00 c0       	mov    ds:0xc0004bb8,eax
c00035f9:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c00035fc:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c00035ff:	a3 bc 4b 00 c0       	mov    ds:0xc0004bbc,eax
c0003604:	90                   	nop
c0003605:	5d                   	pop    ebp
c0003606:	c3                   	ret

c0003607 <map_page>:
c0003607:	55                   	push   ebp
c0003608:	89 e5                	mov    ebp,esp
c000360a:	83 ec 18             	sub    esp,0x18
c000360d:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0003610:	c1 e8 16             	shr    eax,0x16
c0003613:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c0003616:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c0003619:	c1 e8 0c             	shr    eax,0xc
c000361c:	25 ff 03 00 00       	and    eax,0x3ff
c0003621:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c0003624:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c0003629:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c000362c:	c1 e2 02             	shl    edx,0x2
c000362f:	01 d0                	add    eax,edx
c0003631:	8b 00                	mov    eax,DWORD PTR [eax]
c0003633:	83 e0 01             	and    eax,0x1
c0003636:	85 c0                	test   eax,eax
c0003638:	74 19                	je     c0003653 <map_page+0x4c>
c000363a:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c000363f:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c0003642:	c1 e2 02             	shl    edx,0x2
c0003645:	01 d0                	add    eax,edx
c0003647:	8b 00                	mov    eax,DWORD PTR [eax]
c0003649:	25 00 f0 ff ff       	and    eax,0xfffff000
c000364e:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0003651:	eb 41                	jmp    c0003694 <map_page+0x8d>
c0003653:	a1 bc 4b 00 c0       	mov    eax,ds:0xc0004bbc
c0003658:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c000365b:	c1 e2 02             	shl    edx,0x2
c000365e:	01 d0                	add    eax,edx
c0003660:	8b 00                	mov    eax,DWORD PTR [eax]
c0003662:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c0003665:	83 ec 04             	sub    esp,0x4
c0003668:	68 00 10 00 00       	push   0x1000
c000366d:	6a 00                	push   0x0
c000366f:	ff 75 f4             	push   DWORD PTR [ebp-0xc]
c0003672:	e8 1f d7 ff ff       	call   c0000d96 <kmemset>
c0003677:	83 c4 10             	add    esp,0x10
c000367a:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000367d:	0b 45 10             	or     eax,DWORD PTR [ebp+0x10]
c0003680:	89 c2                	mov    edx,eax
c0003682:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c0003687:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
c000368a:	c1 e1 02             	shl    ecx,0x2
c000368d:	01 c8                	add    eax,ecx
c000368f:	83 ca 01             	or     edx,0x1
c0003692:	89 10                	mov    DWORD PTR [eax],edx
c0003694:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0003697:	25 00 f0 ff ff       	and    eax,0xfffff000
c000369c:	89 c2                	mov    edx,eax
c000369e:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c00036a1:	25 ff 0f 00 00       	and    eax,0xfff
c00036a6:	09 c2                	or     edx,eax
c00036a8:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00036ab:	8d 0c 85 00 00 00 00 	lea    ecx,[eax*4+0x0]
c00036b2:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00036b5:	01 c8                	add    eax,ecx
c00036b7:	83 ca 01             	or     edx,0x1
c00036ba:	89 10                	mov    DWORD PTR [eax],edx
c00036bc:	90                   	nop
c00036bd:	c9                   	leave
c00036be:	c3                   	ret

c00036bf <map_page_noset>:
c00036bf:	55                   	push   ebp
c00036c0:	89 e5                	mov    ebp,esp
c00036c2:	83 ec 10             	sub    esp,0x10
c00036c5:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00036c8:	c1 e8 16             	shr    eax,0x16
c00036cb:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c00036ce:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
c00036d1:	c1 e8 0c             	shr    eax,0xc
c00036d4:	25 ff 03 00 00       	and    eax,0x3ff
c00036d9:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c00036dc:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c00036e1:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c00036e4:	c1 e2 02             	shl    edx,0x2
c00036e7:	01 d0                	add    eax,edx
c00036e9:	8b 00                	mov    eax,DWORD PTR [eax]
c00036eb:	83 e0 01             	and    eax,0x1
c00036ee:	85 c0                	test   eax,eax
c00036f0:	74 19                	je     c000370b <map_page_noset+0x4c>
c00036f2:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c00036f7:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c00036fa:	c1 e2 02             	shl    edx,0x2
c00036fd:	01 d0                	add    eax,edx
c00036ff:	8b 00                	mov    eax,DWORD PTR [eax]
c0003701:	25 00 f0 ff ff       	and    eax,0xfffff000
c0003706:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c0003709:	eb 2c                	jmp    c0003737 <map_page_noset+0x78>
c000370b:	a1 bc 4b 00 c0       	mov    eax,ds:0xc0004bbc
c0003710:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0003713:	c1 e2 02             	shl    edx,0x2
c0003716:	01 d0                	add    eax,edx
c0003718:	8b 00                	mov    eax,DWORD PTR [eax]
c000371a:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c000371d:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0003720:	0b 45 10             	or     eax,DWORD PTR [ebp+0x10]
c0003723:	89 c2                	mov    edx,eax
c0003725:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c000372a:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
c000372d:	c1 e1 02             	shl    ecx,0x2
c0003730:	01 c8                	add    eax,ecx
c0003732:	83 ca 01             	or     edx,0x1
c0003735:	89 10                	mov    DWORD PTR [eax],edx
c0003737:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000373a:	25 00 f0 ff ff       	and    eax,0xfffff000
c000373f:	89 c2                	mov    edx,eax
c0003741:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
c0003744:	25 ff 0f 00 00       	and    eax,0xfff
c0003749:	09 c2                	or     edx,eax
c000374b:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c000374e:	8d 0c 85 00 00 00 00 	lea    ecx,[eax*4+0x0]
c0003755:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0003758:	01 c8                	add    eax,ecx
c000375a:	83 ca 01             	or     edx,0x1
c000375d:	89 10                	mov    DWORD PTR [eax],edx
c000375f:	90                   	nop
c0003760:	c9                   	leave
c0003761:	c3                   	ret

c0003762 <free_page>:
c0003762:	55                   	push   ebp
c0003763:	89 e5                	mov    ebp,esp
c0003765:	83 ec 18             	sub    esp,0x18
c0003768:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c000376b:	c1 e8 16             	shr    eax,0x16
c000376e:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
c0003771:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0003774:	c1 e8 0c             	shr    eax,0xc
c0003777:	25 ff 03 00 00       	and    eax,0x3ff
c000377c:	89 45 ec             	mov    DWORD PTR [ebp-0x14],eax
c000377f:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c0003784:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c0003787:	c1 e2 02             	shl    edx,0x2
c000378a:	01 d0                	add    eax,edx
c000378c:	8b 00                	mov    eax,DWORD PTR [eax]
c000378e:	83 e0 01             	and    eax,0x1
c0003791:	85 c0                	test   eax,eax
c0003793:	74 19                	je     c00037ae <free_page+0x4c>
c0003795:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c000379a:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c000379d:	c1 e2 02             	shl    edx,0x2
c00037a0:	01 d0                	add    eax,edx
c00037a2:	8b 00                	mov    eax,DWORD PTR [eax]
c00037a4:	25 00 f0 ff ff       	and    eax,0xfffff000
c00037a9:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c00037ac:	eb 39                	jmp    c00037e7 <free_page+0x85>
c00037ae:	a1 bc 4b 00 c0       	mov    eax,ds:0xc0004bbc
c00037b3:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c00037b6:	c1 e2 02             	shl    edx,0x2
c00037b9:	01 d0                	add    eax,edx
c00037bb:	8b 00                	mov    eax,DWORD PTR [eax]
c00037bd:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c00037c0:	83 ec 04             	sub    esp,0x4
c00037c3:	68 00 10 00 00       	push   0x1000
c00037c8:	6a 00                	push   0x0
c00037ca:	ff 75 f4             	push   DWORD PTR [ebp-0xc]
c00037cd:	e8 c4 d5 ff ff       	call   c0000d96 <kmemset>
c00037d2:	83 c4 10             	add    esp,0x10
c00037d5:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c00037da:	8b 55 f0             	mov    edx,DWORD PTR [ebp-0x10]
c00037dd:	c1 e2 02             	shl    edx,0x2
c00037e0:	01 c2                	add    edx,eax
c00037e2:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00037e5:	89 02                	mov    DWORD PTR [edx],eax
c00037e7:	8b 45 ec             	mov    eax,DWORD PTR [ebp-0x14]
c00037ea:	8d 14 85 00 00 00 00 	lea    edx,[eax*4+0x0]
c00037f1:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c00037f4:	01 d0                	add    eax,edx
c00037f6:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
c00037fc:	90                   	nop
c00037fd:	c9                   	leave
c00037fe:	c3                   	ret

c00037ff <free_page_noset>:
c00037ff:	55                   	push   ebp
c0003800:	89 e5                	mov    ebp,esp
c0003802:	83 ec 10             	sub    esp,0x10
c0003805:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0003808:	c1 e8 16             	shr    eax,0x16
c000380b:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
c000380e:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
c0003811:	c1 e8 0c             	shr    eax,0xc
c0003814:	25 ff 03 00 00       	and    eax,0x3ff
c0003819:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
c000381c:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c0003821:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0003824:	c1 e2 02             	shl    edx,0x2
c0003827:	01 d0                	add    eax,edx
c0003829:	8b 00                	mov    eax,DWORD PTR [eax]
c000382b:	83 e0 01             	and    eax,0x1
c000382e:	85 c0                	test   eax,eax
c0003830:	74 19                	je     c000384b <free_page_noset+0x4c>
c0003832:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c0003837:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c000383a:	c1 e2 02             	shl    edx,0x2
c000383d:	01 d0                	add    eax,edx
c000383f:	8b 00                	mov    eax,DWORD PTR [eax]
c0003841:	25 00 f0 ff ff       	and    eax,0xfffff000
c0003846:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c0003849:	eb 24                	jmp    c000386f <free_page_noset+0x70>
c000384b:	a1 bc 4b 00 c0       	mov    eax,ds:0xc0004bbc
c0003850:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0003853:	c1 e2 02             	shl    edx,0x2
c0003856:	01 d0                	add    eax,edx
c0003858:	8b 00                	mov    eax,DWORD PTR [eax]
c000385a:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c000385d:	a1 b8 4b 00 c0       	mov    eax,ds:0xc0004bb8
c0003862:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
c0003865:	c1 e2 02             	shl    edx,0x2
c0003868:	01 c2                	add    edx,eax
c000386a:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000386d:	89 02                	mov    DWORD PTR [edx],eax
c000386f:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
c0003872:	8d 14 85 00 00 00 00 	lea    edx,[eax*4+0x0]
c0003879:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000387c:	01 d0                	add    eax,edx
c000387e:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
c0003884:	90                   	nop
c0003885:	c9                   	leave
c0003886:	c3                   	ret

c0003887 <allocate_page>:
c0003887:	55                   	push   ebp
c0003888:	89 e5                	mov    ebp,esp
c000388a:	83 ec 10             	sub    esp,0x10
c000388d:	a1 c4 4b 00 c0       	mov    eax,ds:0xc0004bc4
c0003892:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c0003895:	eb 09                	jmp    c00038a0 <allocate_page+0x19>
c0003897:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c000389a:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
c000389d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
c00038a0:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00038a3:	8b 40 0c             	mov    eax,DWORD PTR [eax+0xc]
c00038a6:	85 c0                	test   eax,eax
c00038a8:	75 ed                	jne    c0003897 <allocate_page+0x10>
c00038aa:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00038ad:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
c00038b0:	85 c0                	test   eax,eax
c00038b2:	74 0d                	je     c00038c1 <allocate_page+0x3a>
c00038b4:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00038b7:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
c00038ba:	c7 40 0c 00 00 00 00 	mov    DWORD PTR [eax+0xc],0x0
c00038c1:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00038c4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c00038c7:	3d ff 0f 00 00       	cmp    eax,0xfff
c00038cc:	76 12                	jbe    c00038e0 <allocate_page+0x59>
c00038ce:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00038d1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c00038d4:	8d 90 00 f0 ff ff    	lea    edx,[eax-0x1000]
c00038da:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00038dd:	89 50 04             	mov    DWORD PTR [eax+0x4],edx
c00038e0:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00038e3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
c00038e6:	3d ff 0f 00 00       	cmp    eax,0xfff
c00038eb:	77 23                	ja     c0003910 <allocate_page+0x89>
c00038ed:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00038f0:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
c00038f3:	85 c0                	test   eax,eax
c00038f5:	74 0f                	je     c0003906 <allocate_page+0x7f>
c00038f7:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c00038fa:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
c00038fd:	c7 40 0c 00 00 00 00 	mov    DWORD PTR [eax+0xc],0x0
c0003904:	eb 0a                	jmp    c0003910 <allocate_page+0x89>
c0003906:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
c0003909:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
c0003910:	90                   	nop
c0003911:	c9                   	leave
c0003912:	c3                   	ret

c0003913 <testTask_1>:
c0003913:	55                   	push   ebp
c0003914:	89 e5                	mov    ebp,esp
c0003916:	83 ec 18             	sub    esp,0x18
c0003919:	c7 45 f4 14 00 00 00 	mov    DWORD PTR [ebp-0xc],0x14
c0003920:	eb 19                	jmp    c000393b <testTask_1+0x28>
c0003922:	83 ec 0c             	sub    esp,0xc
c0003925:	68 05 3b 00 c0       	push   0xc0003b05
c000392a:	e8 8f e4 ff ff       	call   c0001dbe <kprintf>
c000392f:	83 c4 10             	add    esp,0x10
c0003932:	e8 25 f9 ff ff       	call   c000325c <sc_poll_tty_buf>
c0003937:	83 6d f4 01          	sub    DWORD PTR [ebp-0xc],0x1
c000393b:	83 7d f4 00          	cmp    DWORD PTR [ebp-0xc],0x0
c000393f:	7f e1                	jg     c0003922 <testTask_1+0xf>
c0003941:	90                   	nop
c0003942:	90                   	nop
c0003943:	c9                   	leave
c0003944:	c3                   	ret

c0003945 <testTask_2>:
c0003945:	55                   	push   ebp
c0003946:	89 e5                	mov    ebp,esp
c0003948:	83 ec 18             	sub    esp,0x18
c000394b:	c7 45 f4 0a 00 00 00 	mov    DWORD PTR [ebp-0xc],0xa
c0003952:	eb 19                	jmp    c000396d <testTask_2+0x28>
c0003954:	83 ec 0c             	sub    esp,0xc
c0003957:	68 07 3b 00 c0       	push   0xc0003b07
c000395c:	e8 5d e4 ff ff       	call   c0001dbe <kprintf>
c0003961:	83 c4 10             	add    esp,0x10
c0003964:	e8 f3 f8 ff ff       	call   c000325c <sc_poll_tty_buf>
c0003969:	83 6d f4 01          	sub    DWORD PTR [ebp-0xc],0x1
c000396d:	83 7d f4 00          	cmp    DWORD PTR [ebp-0xc],0x0
c0003971:	7f e1                	jg     c0003954 <testTask_2+0xf>
c0003973:	90                   	nop
c0003974:	90                   	nop
c0003975:	c9                   	leave
c0003976:	c3                   	ret

c0003977 <testTask_3>:
c0003977:	55                   	push   ebp
c0003978:	89 e5                	mov    ebp,esp
c000397a:	83 ec 18             	sub    esp,0x18
c000397d:	c7 45 f4 32 00 00 00 	mov    DWORD PTR [ebp-0xc],0x32
c0003984:	eb 19                	jmp    c000399f <testTask_3+0x28>
c0003986:	83 ec 0c             	sub    esp,0xc
c0003989:	68 09 3b 00 c0       	push   0xc0003b09
c000398e:	e8 2b e4 ff ff       	call   c0001dbe <kprintf>
c0003993:	83 c4 10             	add    esp,0x10
c0003996:	e8 c1 f8 ff ff       	call   c000325c <sc_poll_tty_buf>
c000399b:	83 6d f4 01          	sub    DWORD PTR [ebp-0xc],0x1
c000399f:	83 7d f4 00          	cmp    DWORD PTR [ebp-0xc],0x0
c00039a3:	7f e1                	jg     c0003986 <testTask_3+0xf>
c00039a5:	90                   	nop
c00039a6:	90                   	nop
c00039a7:	c9                   	leave
c00039a8:	c3                   	ret

c00039a9 <testTask_4>:
c00039a9:	55                   	push   ebp
c00039aa:	89 e5                	mov    ebp,esp
c00039ac:	83 ec 18             	sub    esp,0x18
c00039af:	c7 45 f4 1e 00 00 00 	mov    DWORD PTR [ebp-0xc],0x1e
c00039b6:	eb 19                	jmp    c00039d1 <testTask_4+0x28>
c00039b8:	83 ec 0c             	sub    esp,0xc
c00039bb:	68 0b 3b 00 c0       	push   0xc0003b0b
c00039c0:	e8 f9 e3 ff ff       	call   c0001dbe <kprintf>
c00039c5:	83 c4 10             	add    esp,0x10
c00039c8:	e8 8f f8 ff ff       	call   c000325c <sc_poll_tty_buf>
c00039cd:	83 6d f4 01          	sub    DWORD PTR [ebp-0xc],0x1
c00039d1:	83 7d f4 00          	cmp    DWORD PTR [ebp-0xc],0x0
c00039d5:	7f e1                	jg     c00039b8 <testTask_4+0xf>
c00039d7:	90                   	nop
c00039d8:	90                   	nop
c00039d9:	c9                   	leave
c00039da:	c3                   	ret

Disassembly of section .rodata:

c00039dc <txt-0x90>:
c00039dc:	4b                   	dec    ebx
c00039dd:	45                   	inc    ebp
c00039de:	52                   	push   edx
c00039df:	4e                   	dec    esi
c00039e0:	45                   	inc    ebp
c00039e1:	4c                   	dec    esp
c00039e2:	20 45 58             	and    BYTE PTR [ebp+0x58],al
c00039e5:	43                   	inc    ebx
c00039e6:	45                   	inc    ebp
c00039e7:	50                   	push   eax
c00039e8:	54                   	push   esp
c00039e9:	49                   	dec    ecx
c00039ea:	4f                   	dec    edi
c00039eb:	4e                   	dec    esi
c00039ec:	20 4f 43             	and    BYTE PTR [edi+0x43],cl
c00039ef:	43                   	inc    ebx
c00039f0:	55                   	push   ebp
c00039f1:	52                   	push   edx
c00039f2:	45                   	inc    ebp
c00039f3:	44                   	inc    esp
c00039f4:	3a 20                	cmp    ah,BYTE PTR [eax]
c00039f6:	43                   	inc    ebx
c00039f7:	4f                   	dec    edi
c00039f8:	44                   	inc    esp
c00039f9:	45                   	inc    ebp
c00039fa:	20 25 78 0a 49 4e    	and    BYTE PTR ds:0x4e490a78,ah
c0003a00:	54                   	push   esp
c0003a01:	20 25 78 0a 00 00    	and    BYTE PTR ds:0xa78,ah
c0003a07:	00 52 45             	add    BYTE PTR [edx+0x45],dl
c0003a0a:	47                   	inc    edi
c0003a0b:	49                   	dec    ecx
c0003a0c:	53                   	push   ebx
c0003a0d:	54                   	push   esp
c0003a0e:	45                   	inc    ebp
c0003a0f:	52                   	push   edx
c0003a10:	53                   	push   ebx
c0003a11:	3a 0a                	cmp    cl,BYTE PTR [edx]
c0003a13:	45                   	inc    ebp
c0003a14:	41                   	inc    ecx
c0003a15:	58                   	pop    eax
c0003a16:	3a 25 78 2c 20 45    	cmp    ah,BYTE PTR ds:0x45202c78
c0003a1c:	42                   	inc    edx
c0003a1d:	58                   	pop    eax
c0003a1e:	3a 25 78 2c 20 45    	cmp    ah,BYTE PTR ds:0x45202c78
c0003a24:	43                   	inc    ebx
c0003a25:	58                   	pop    eax
c0003a26:	3a 25 78 2c 20 45    	cmp    ah,BYTE PTR ds:0x45202c78
c0003a2c:	44                   	inc    esp
c0003a2d:	58                   	pop    eax
c0003a2e:	3a 25 78 0a 45 53    	cmp    ah,BYTE PTR ds:0x53450a78
c0003a34:	49                   	dec    ecx
c0003a35:	3a 25 78 2c 20 45    	cmp    ah,BYTE PTR ds:0x45202c78
c0003a3b:	44                   	inc    esp
c0003a3c:	49                   	dec    ecx
c0003a3d:	3a 25 78 2c 20 45    	cmp    ah,BYTE PTR ds:0x45202c78
c0003a43:	42                   	inc    edx
c0003a44:	50                   	push   eax
c0003a45:	3a 25 78 0a 45 53    	cmp    ah,BYTE PTR ds:0x53450a78
c0003a4b:	50                   	push   eax
c0003a4c:	3a 25 78 2c 20 45    	cmp    ah,BYTE PTR ds:0x45202c78
c0003a52:	49                   	dec    ecx
c0003a53:	50                   	push   eax
c0003a54:	3a 25 78 0a 00 43    	cmp    ah,BYTE PTR ds:0x43000a78
c0003a5a:	52                   	push   edx
c0003a5b:	30 3a                	xor    BYTE PTR [edx],bh
c0003a5d:	20 25 78 2c 20 00    	and    BYTE PTR ds:0x202c78,ah
c0003a63:	43                   	inc    ebx
c0003a64:	52                   	push   edx
c0003a65:	32 3a                	xor    bh,BYTE PTR [edx]
c0003a67:	20 25 78 00 00     	and    BYTE PTR ds:0x46000078,ah

c0003a6c <txt>:
c0003a6c:	46                   	inc    esi
c0003a6d:	72 65                	jb     c0003ad4 <txt+0x68>
c0003a6f:	65 69 6e 67 20 61 64 	imul   ebp,DWORD PTR gs:[esi+0x67],0x64646120
c0003a76:	64 
c0003a77:	72 65                	jb     c0003ade <txt+0x72>
c0003a79:	73 73                	jae    c0003aee <txt+0x82>
c0003a7b:	3a 20                	cmp    ah,BYTE PTR [eax]
c0003a7d:	30 78 25             	xor    BYTE PTR [eax+0x25],bh
c0003a80:	78 2c                	js     c0003aae <txt+0x42>
c0003a82:	20 74 61 72          	and    BYTE PTR [ecx+eiz*2+0x72],dh
c0003a86:	67 65 74 3a          	addr16 gs je c0003ac4 <txt+0x58>
c0003a8a:	20 30                	and    BYTE PTR [eax],dh
c0003a8c:	78 25                	js     c0003ab3 <txt+0x47>
c0003a8e:	78 0a                	js     c0003a9a <txt+0x2e>
c0003a90:	00 00                	add    BYTE PTR [eax],al
c0003a92:	00 00                	add    BYTE PTR [eax],al
c0003a94:	4e                   	dec    esi
c0003a95:	6f                   	outs   dx,DWORD PTR ds:[esi]
c0003a96:	20 74 61 73          	and    BYTE PTR [ecx+eiz*2+0x73],dh
c0003a9a:	6b 73 20 6f          	imul   esi,DWORD PTR [ebx+0x20],0x6f
c0003a9e:	72 20                	jb     c0003ac0 <txt+0x54>
c0003aa0:	61                   	popa
c0003aa1:	6c                   	ins    BYTE PTR es:[edi],dx
c0003aa2:	6c                   	ins    BYTE PTR es:[edi],dx
c0003aa3:	20 69 64             	and    BYTE PTR [ecx+0x64],ch
c0003aa6:	6c                   	ins    BYTE PTR es:[edi],dx
c0003aa7:	65 2c 20             	gs sub al,0x20
c0003aaa:	68 61 6c 74 69       	push   0x69746c61
c0003aaf:	6e                   	outs   dx,BYTE PTR ds:[esi]
c0003ab0:	67 20 73 79          	and    BYTE PTR [bp+di+0x79],dh
c0003ab4:	73 74                	jae    c0003b2a <interrupt_handlers+0xa>
c0003ab6:	65 6d                	gs ins DWORD PTR es:[edi],dx
c0003ab8:	00 7a 6f             	add    BYTE PTR [edx+0x6f],bh
c0003abb:	6d                   	ins    DWORD PTR es:[edi],dx
c0003abc:	62 69 65             	bound  ebp,QWORD PTR [ecx+0x65]
c0003abf:	43                   	inc    ebx
c0003ac0:	61                   	popa
c0003ac1:	74 63                	je     c0003b26 <interrupt_handlers+0x6>
c0003ac3:	68 65 72 00 30       	push   0x30007265
c0003ac8:	31 32                	xor    DWORD PTR [edx],esi
c0003aca:	33 34 35 36 37 38 39 	xor    esi,DWORD PTR [esi*1+0x39383736]
c0003ad1:	41                   	inc    ecx
c0003ad2:	42                   	inc    edx
c0003ad3:	43                   	inc    ebx
c0003ad4:	44                   	inc    esp
c0003ad5:	45                   	inc    ebp
c0003ad6:	46                   	inc    esi
c0003ad7:	00 64 64 2f          	add    BYTE PTR [esp+eiz*2+0x2f],ah
c0003adb:	4d                   	dec    ebp
c0003adc:	4d                   	dec    ebp
c0003add:	2f                   	das
c0003ade:	79 79                	jns    c0003b59 <interrupt_handlers+0x39>
c0003ae0:	79 79                	jns    c0003b5b <interrupt_handlers+0x3b>
c0003ae2:	20 68 68             	and    BYTE PTR [eax+0x68],ch
c0003ae5:	3a 6d 6d             	cmp    ch,BYTE PTR [ebp+0x6d]
c0003ae8:	3a 73 73             	cmp    dh,BYTE PTR [ebx+0x73]
c0003aeb:	00 30                	add    BYTE PTR [eax],dh
c0003aed:	30 00                	xor    BYTE PTR [eax],al
c0003aef:	7a 6f                	jp     c0003b60 <interrupt_handlers+0x40>
c0003af1:	6d                   	ins    DWORD PTR es:[edi],dx
c0003af2:	62 69 65             	bound  ebp,QWORD PTR [ecx+0x65]
c0003af5:	43                   	inc    ebx
c0003af6:	61                   	popa
c0003af7:	74 63                	je     c0003b5c <interrupt_handlers+0x3c>
c0003af9:	68 65 72 00 6b       	push   0x6b007265
c0003afe:	57                   	push   edi
c0003aff:	6f                   	outs   dx,DWORD PTR ds:[esi]
c0003b00:	72 6b                	jb     c0003b6d <interrupt_handlers+0x4d>
c0003b02:	65 72 00             	gs jb  c0003b05 <txt+0x99>
c0003b05:	41                   	inc    ecx
c0003b06:	00 42 00             	add    BYTE PTR [edx+0x0],al
c0003b09:	43                   	inc    ebx
c0003b0a:	00                   	.byte 0
c0003b0b:	44                   	inc    esp
	...

Disassembly of section .data:

c0003b20 <interrupt_handlers>:
c0003b20:	db 02                	fild   DWORD PTR [edx]
c0003b22:	00 c0                	add    al,al
c0003b24:	df 02                	fild   WORD PTR [edx]
c0003b26:	00 c0                	add    al,al
c0003b28:	e3 02                	jecxz  c0003b2c <interrupt_handlers+0xc>
c0003b2a:	00 c0                	add    al,al
c0003b2c:	e7 02                	out    0x2,eax
c0003b2e:	00 c0                	add    al,al
c0003b30:	eb 02                	jmp    c0003b34 <interrupt_handlers+0x14>
c0003b32:	00 c0                	add    al,al
c0003b34:	ef                   	out    dx,eax
c0003b35:	02 00                	add    al,BYTE PTR [eax]
c0003b37:	c0 f3 02             	shl    bl,0x2
c0003b3a:	00 c0                	add    al,al
c0003b3c:	f7 02 00 c0 fb 02    	test   DWORD PTR [edx],0x2fbc000
c0003b42:	00 c0                	add    al,al
c0003b44:	ff 02                	inc    DWORD PTR [edx]
c0003b46:	00 c0                	add    al,al
c0003b48:	03 03                	add    eax,DWORD PTR [ebx]
c0003b4a:	00 c0                	add    al,al
c0003b4c:	07                   	pop    es
c0003b4d:	03 00                	add    eax,DWORD PTR [eax]
c0003b4f:	c0 0b 03             	ror    BYTE PTR [ebx],0x3
c0003b52:	00 c0                	add    al,al
c0003b54:	0f 03 00             	lsl    eax,WORD PTR [eax]
c0003b57:	c0 13 03             	rcl    BYTE PTR [ebx],0x3
c0003b5a:	00 c0                	add    al,al
c0003b5c:	17                   	pop    ss
c0003b5d:	03 00                	add    eax,DWORD PTR [eax]
c0003b5f:	c0 1b 03             	rcr    BYTE PTR [ebx],0x3
c0003b62:	00 c0                	add    al,al
c0003b64:	1f                   	pop    ds
c0003b65:	03 00                	add    eax,DWORD PTR [eax]
c0003b67:	c0 23 03             	shl    BYTE PTR [ebx],0x3
c0003b6a:	00 c0                	add    al,al
c0003b6c:	27                   	daa
c0003b6d:	03 00                	add    eax,DWORD PTR [eax]
c0003b6f:	c0 2b 03             	shr    BYTE PTR [ebx],0x3
c0003b72:	00 c0                	add    al,al
c0003b74:	2f                   	das
c0003b75:	03 00                	add    eax,DWORD PTR [eax]
c0003b77:	c0 36 03             	shl    BYTE PTR [esi],0x3
c0003b7a:	00 c0                	add    al,al
c0003b7c:	3d 03 00 c0 44       	cmp    eax,0x44c00003
c0003b81:	03 00                	add    eax,DWORD PTR [eax]
c0003b83:	c0 4b 03 00          	ror    BYTE PTR [ebx+0x3],0x0
c0003b87:	c0 52 03 00          	rcl    BYTE PTR [edx+0x3],0x0
c0003b8b:	c0 59 03 00          	rcr    BYTE PTR [ecx+0x3],0x0
c0003b8f:	c0 60 03 00          	shl    BYTE PTR [eax+0x3],0x0
c0003b93:	c0 67 03 00          	shl    BYTE PTR [edi+0x3],0x0
c0003b97:	c0 6e 03 00          	shr    BYTE PTR [esi+0x3],0x0
c0003b9b:	c0 75 03 00          	shl    BYTE PTR [ebp+0x3],0x0
c0003b9f:	c0 7c 03 00 c0       	sar    BYTE PTR [ebx+eax*1+0x0],0xc0
c0003ba4:	85 03                	test   DWORD PTR [ebx],eax
c0003ba6:	00 c0                	add    al,al
c0003ba8:	8e 03                	mov    es,WORD PTR [ebx]
c0003baa:	00 c0                	add    al,al
c0003bac:	97                   	xchg   edi,eax
c0003bad:	03 00                	add    eax,DWORD PTR [eax]
c0003baf:	c0 a0 03 00 c0 a9 03 	shl    BYTE PTR [eax-0x563ffffd],0x3
c0003bb6:	00 c0                	add    al,al
c0003bb8:	b2 03                	mov    dl,0x3
c0003bba:	00 c0                	add    al,al
c0003bbc:	bb 03 00 c0 c4       	mov    ebx,0xc4c00003
c0003bc1:	03 00                	add    eax,DWORD PTR [eax]
c0003bc3:	c0 cd 03             	ror    ch,0x3
c0003bc6:	00 c0                	add    al,al
c0003bc8:	d6                   	(bad)
c0003bc9:	03 00                	add    eax,DWORD PTR [eax]
c0003bcb:	c0 df 03             	rcr    bh,0x3
c0003bce:	00 c0                	add    al,al
c0003bd0:	e8 03 00 c0 f1       	call   b1c03bd8 <MAGIC_NUMBER+0x96128bd6>
c0003bd5:	03 00                	add    eax,DWORD PTR [eax]
c0003bd7:	c0 fa 03             	sar    dl,0x3
c0003bda:	00 c0                	add    al,al
c0003bdc:	03 04 00             	add    eax,DWORD PTR [eax+eax*1]
c0003bdf:	c0 0c 04 00          	ror    BYTE PTR [esp+eax*1],0x0
c0003be3:	c0 15 04 00 c0 1e 04 	rcl    BYTE PTR ds:0x1ec00004,0x4
c0003bea:	00 c0                	add    al,al
c0003bec:	27                   	daa
c0003bed:	04 00                	add    al,0x0
c0003bef:	c0 30 04             	shl    BYTE PTR [eax],0x4
c0003bf2:	00 c0                	add    al,al
c0003bf4:	39 04 00             	cmp    DWORD PTR [eax+eax*1],eax
c0003bf7:	c0 42 04 00          	rol    BYTE PTR [edx+0x4],0x0
c0003bfb:	c0 49 04 00          	ror    BYTE PTR [ecx+0x4],0x0
c0003bff:	c0 50 04 00          	rcl    BYTE PTR [eax+0x4],0x0
c0003c03:	c0 57 04 00          	rcl    BYTE PTR [edi+0x4],0x0
c0003c07:	c0 5e 04 00          	rcr    BYTE PTR [esi+0x4],0x0
c0003c0b:	c0 65 04 00          	shl    BYTE PTR [ebp+0x4],0x0
c0003c0f:	c0 6c 04 00 c0       	shr    BYTE PTR [esp+eax*1+0x0],0xc0
c0003c14:	73 04                	jae    c0003c1a <interrupt_handlers+0xfa>
c0003c16:	00 c0                	add    al,al
c0003c18:	7a 04                	jp     c0003c1e <interrupt_handlers+0xfe>
c0003c1a:	00 c0                	add    al,al
c0003c1c:	81 04 00 c0 88 04 00 	add    DWORD PTR [eax+eax*1],0x488c0
c0003c23:	c0 91 04 00 c0 98 04 	rcl    BYTE PTR [ecx-0x673ffffc],0x4
c0003c2a:	00 c0                	add    al,al
c0003c2c:	9f                   	lahf
c0003c2d:	04 00                	add    al,0x0
c0003c2f:	c0 a6 04 00 c0 a6 04 	shl    BYTE PTR [esi-0x593ffffc],0x4
c0003c36:	00 c0                	add    al,al
c0003c38:	b4 04                	mov    ah,0x4
c0003c3a:	00 c0                	add    al,al
c0003c3c:	bb 04 00 c0 c2       	mov    ebx,0xc2c00004
c0003c41:	04 00                	add    al,0x0
c0003c43:	c0 c9 04             	ror    cl,0x4
c0003c46:	00 c0                	add    al,al
c0003c48:	d0 04 00             	rol    BYTE PTR [eax+eax*1],1
c0003c4b:	c0 d7 04             	rcl    bh,0x4
c0003c4e:	00 c0                	add    al,al
c0003c50:	de 04 00             	fiadd  WORD PTR [eax+eax*1]
c0003c53:	c0 e5 04             	shl    ch,0x4
c0003c56:	00 c0                	add    al,al
c0003c58:	ec                   	in     al,dx
c0003c59:	04 00                	add    al,0x0
c0003c5b:	c0 f3 04             	shl    bl,0x4
c0003c5e:	00 c0                	add    al,al
c0003c60:	fa                   	cli
c0003c61:	04 00                	add    al,0x0
c0003c63:	c0 01 05             	rol    BYTE PTR [ecx],0x5
c0003c66:	00 c0                	add    al,al
c0003c68:	08 05 00 c0 0f 05    	or     BYTE PTR ds:0x50fc000,al
c0003c6e:	00 c0                	add    al,al
c0003c70:	16                   	push   ss
c0003c71:	05 00 c0 1d 05       	add    eax,0x51dc000
c0003c76:	00 c0                	add    al,al
c0003c78:	24 05                	and    al,0x5
c0003c7a:	00 c0                	add    al,al
c0003c7c:	2b 05 00 c0 32 05    	sub    eax,DWORD PTR ds:0x532c000
c0003c82:	00 c0                	add    al,al
c0003c84:	39 05 00 c0 40 05    	cmp    DWORD PTR ds:0x540c000,eax
c0003c8a:	00 c0                	add    al,al
c0003c8c:	47                   	inc    edi
c0003c8d:	05 00 c0 4e 05       	add    eax,0x54ec000
c0003c92:	00 c0                	add    al,al
c0003c94:	55                   	push   ebp
c0003c95:	05 00 c0 5c 05       	add    eax,0x55cc000
c0003c9a:	00 c0                	add    al,al
c0003c9c:	63 05 00 c0 6a 05    	arpl   WORD PTR ds:0x56ac000,eax
c0003ca2:	00 c0                	add    al,al
c0003ca4:	71 05                	jno    c0003cab <interrupt_handlers+0x18b>
c0003ca6:	00 c0                	add    al,al
c0003ca8:	78 05                	js     c0003caf <interrupt_handlers+0x18f>
c0003caa:	00 c0                	add    al,al
c0003cac:	7f 05                	jg     c0003cb3 <interrupt_handlers+0x193>
c0003cae:	00 c0                	add    al,al
c0003cb0:	86 05 00 c0 8d 05    	xchg   BYTE PTR ds:0x58dc000,al
c0003cb6:	00 c0                	add    al,al
c0003cb8:	94                   	xchg   esp,eax
c0003cb9:	05 00 c0 9b 05       	add    eax,0x59bc000
c0003cbe:	00 c0                	add    al,al
c0003cc0:	a2 05 00 c0 a9       	mov    ds:0xa9c00005,al
c0003cc5:	05 00 c0 b0 05       	add    eax,0x5b0c000
c0003cca:	00 c0                	add    al,al
c0003ccc:	b7 05                	mov    bh,0x5
c0003cce:	00 c0                	add    al,al
c0003cd0:	be 05 00 c0 c5       	mov    esi,0xc5c00005
c0003cd5:	05 00 c0 cc 05       	add    eax,0x5ccc000
c0003cda:	00 c0                	add    al,al
c0003cdc:	d3 05 00 c0 da 05    	rol    DWORD PTR ds:0x5dac000,cl
c0003ce2:	00 c0                	add    al,al
c0003ce4:	e1 05                	loope  c0003ceb <interrupt_handlers+0x1cb>
c0003ce6:	00 c0                	add    al,al
c0003ce8:	e8 05 00 c0 ef       	call   afc03cf2 <MAGIC_NUMBER+0x94128cf0>
c0003ced:	05 00 c0 f6 05       	add    eax,0x5f6c000
c0003cf2:	00 c0                	add    al,al
c0003cf4:	fd                   	std
c0003cf5:	05 00 c0 04 06       	add    eax,0x604c000
c0003cfa:	00 c0                	add    al,al
c0003cfc:	0b 06                	or     eax,DWORD PTR [esi]
c0003cfe:	00 c0                	add    al,al
c0003d00:	12 06                	adc    al,BYTE PTR [esi]
c0003d02:	00 c0                	add    al,al
c0003d04:	19 06                	sbb    DWORD PTR [esi],eax
c0003d06:	00 c0                	add    al,al
c0003d08:	20 06                	and    BYTE PTR [esi],al
c0003d0a:	00 c0                	add    al,al
c0003d0c:	27                   	daa
c0003d0d:	06                   	push   es
c0003d0e:	00 c0                	add    al,al
c0003d10:	2e 06                	cs push es
c0003d12:	00 c0                	add    al,al
c0003d14:	35 06 00 c0 3c       	xor    eax,0x3cc00006
c0003d19:	06                   	push   es
c0003d1a:	00 c0                	add    al,al
c0003d1c:	43                   	inc    ebx
c0003d1d:	06                   	push   es
c0003d1e:	00 c0                	add    al,al
c0003d20:	4a                   	dec    edx
c0003d21:	06                   	push   es
c0003d22:	00 c0                	add    al,al
c0003d24:	54                   	push   esp
c0003d25:	06                   	push   es
c0003d26:	00 c0                	add    al,al
c0003d28:	5e                   	pop    esi
c0003d29:	06                   	push   es
c0003d2a:	00 c0                	add    al,al
c0003d2c:	68 06 00 c0 72       	push   0x72c00006
c0003d31:	06                   	push   es
c0003d32:	00 c0                	add    al,al
c0003d34:	7c 06                	jl     c0003d3c <interrupt_handlers+0x21c>
c0003d36:	00 c0                	add    al,al
c0003d38:	86 06                	xchg   BYTE PTR [esi],al
c0003d3a:	00 c0                	add    al,al
c0003d3c:	90                   	nop
c0003d3d:	06                   	push   es
c0003d3e:	00 c0                	add    al,al
c0003d40:	9a 06 00 c0 a4 06 00 	call   0x6:0xa4c00006
c0003d47:	c0 ae 06 00 c0 b8 06 	shr    BYTE PTR [esi-0x473ffffa],0x6
c0003d4e:	00 c0                	add    al,al
c0003d50:	c2 06 00             	ret    0x6
c0003d53:	c0 cc 06             	ror    ah,0x6
c0003d56:	00 c0                	add    al,al
c0003d58:	d6                   	(bad)
c0003d59:	06                   	push   es
c0003d5a:	00 c0                	add    al,al
c0003d5c:	e0 06                	loopne c0003d64 <interrupt_handlers+0x244>
c0003d5e:	00 c0                	add    al,al
c0003d60:	ea 06 00 c0 f4 06 00 	jmp    0x6:0xf4c00006
c0003d67:	c0 fe 06             	sar    dh,0x6
c0003d6a:	00 c0                	add    al,al
c0003d6c:	08 07                	or     BYTE PTR [edi],al
c0003d6e:	00 c0                	add    al,al
c0003d70:	12 07                	adc    al,BYTE PTR [edi]
c0003d72:	00 c0                	add    al,al
c0003d74:	1c 07                	sbb    al,0x7
c0003d76:	00 c0                	add    al,al
c0003d78:	26 07                	es pop es
c0003d7a:	00 c0                	add    al,al
c0003d7c:	30 07                	xor    BYTE PTR [edi],al
c0003d7e:	00 c0                	add    al,al
c0003d80:	3a 07                	cmp    al,BYTE PTR [edi]
c0003d82:	00 c0                	add    al,al
c0003d84:	44                   	inc    esp
c0003d85:	07                   	pop    es
c0003d86:	00 c0                	add    al,al
c0003d88:	4e                   	dec    esi
c0003d89:	07                   	pop    es
c0003d8a:	00 c0                	add    al,al
c0003d8c:	58                   	pop    eax
c0003d8d:	07                   	pop    es
c0003d8e:	00 c0                	add    al,al
c0003d90:	62 07                	bound  eax,QWORD PTR [edi]
c0003d92:	00 c0                	add    al,al
c0003d94:	6c                   	ins    BYTE PTR es:[edi],dx
c0003d95:	07                   	pop    es
c0003d96:	00 c0                	add    al,al
c0003d98:	76 07                	jbe    c0003da1 <interrupt_handlers+0x281>
c0003d9a:	00 c0                	add    al,al
c0003d9c:	80 07 00             	add    BYTE PTR [edi],0x0
c0003d9f:	c0 8a 07 00 c0 94 07 	ror    BYTE PTR [edx-0x6b3ffff9],0x7
c0003da6:	00 c0                	add    al,al
c0003da8:	9e                   	sahf
c0003da9:	07                   	pop    es
c0003daa:	00 c0                	add    al,al
c0003dac:	a8 07                	test   al,0x7
c0003dae:	00 c0                	add    al,al
c0003db0:	b2 07                	mov    dl,0x7
c0003db2:	00 c0                	add    al,al
c0003db4:	bc 07 00 c0 c6       	mov    esp,0xc6c00007
c0003db9:	07                   	pop    es
c0003dba:	00 c0                	add    al,al
c0003dbc:	d0 07                	rol    BYTE PTR [edi],1
c0003dbe:	00 c0                	add    al,al
c0003dc0:	da 07                	fiadd  DWORD PTR [edi]
c0003dc2:	00 c0                	add    al,al
c0003dc4:	e4 07                	in     al,0x7
c0003dc6:	00 c0                	add    al,al
c0003dc8:	ee                   	out    dx,al
c0003dc9:	07                   	pop    es
c0003dca:	00 c0                	add    al,al
c0003dcc:	f8                   	clc
c0003dcd:	07                   	pop    es
c0003dce:	00 c0                	add    al,al
c0003dd0:	02 08                	add    cl,BYTE PTR [eax]
c0003dd2:	00 c0                	add    al,al
c0003dd4:	0c 08                	or     al,0x8
c0003dd6:	00 c0                	add    al,al
c0003dd8:	16                   	push   ss
c0003dd9:	08 00                	or     BYTE PTR [eax],al
c0003ddb:	c0 20 08             	shl    BYTE PTR [eax],0x8
c0003dde:	00 c0                	add    al,al
c0003de0:	2a 08                	sub    cl,BYTE PTR [eax]
c0003de2:	00 c0                	add    al,al
c0003de4:	34 08                	xor    al,0x8
c0003de6:	00 c0                	add    al,al
c0003de8:	3e 08 00             	or     BYTE PTR ds:[eax],al
c0003deb:	c0 48 08 00          	ror    BYTE PTR [eax+0x8],0x0
c0003def:	c0 52 08 00          	rcl    BYTE PTR [edx+0x8],0x0
c0003df3:	c0 5c 08 00 c0       	rcr    BYTE PTR [eax+ecx*1+0x0],0xc0
c0003df8:	66 08 00             	data16 or BYTE PTR [eax],al
c0003dfb:	c0 70 08 00          	shl    BYTE PTR [eax+0x8],0x0
c0003dff:	c0 7a 08 00          	sar    BYTE PTR [edx+0x8],0x0
c0003e03:	c0 84 08 00 c0 8e 08 	rol    BYTE PTR [eax+ecx*1+0x88ec000],0x0
c0003e0a:	00 
c0003e0b:	c0 98 08 00 c0 a2 08 	rcr    BYTE PTR [eax-0x5d3ffff8],0x8
c0003e12:	00 c0                	add    al,al
c0003e14:	ac                   	lods   al,BYTE PTR ds:[esi]
c0003e15:	08 00                	or     BYTE PTR [eax],al
c0003e17:	c0 b6 08 00 c0 c0 08 	shl    BYTE PTR [esi-0x3f3ffff8],0x8
c0003e1e:	00 c0                	add    al,al
c0003e20:	ca 08 00             	retf   0x8
c0003e23:	c0 d4 08             	rcl    ah,0x8
c0003e26:	00 c0                	add    al,al
c0003e28:	de 08                	fimul  WORD PTR [eax]
c0003e2a:	00 c0                	add    al,al
c0003e2c:	e8 08 00 c0 f2       	call   b2c03e39 <MAGIC_NUMBER+0x97128e37>
c0003e31:	08 00                	or     BYTE PTR [eax],al
c0003e33:	c0 fc 08             	sar    ah,0x8
c0003e36:	00 c0                	add    al,al
c0003e38:	06                   	push   es
c0003e39:	09 00                	or     DWORD PTR [eax],eax
c0003e3b:	c0 10 09             	rcl    BYTE PTR [eax],0x9
c0003e3e:	00 c0                	add    al,al
c0003e40:	1a 09                	sbb    cl,BYTE PTR [ecx]
c0003e42:	00 c0                	add    al,al
c0003e44:	24 09                	and    al,0x9
c0003e46:	00 c0                	add    al,al
c0003e48:	2e 09 00             	or     DWORD PTR cs:[eax],eax
c0003e4b:	c0 38 09             	sar    BYTE PTR [eax],0x9
c0003e4e:	00 c0                	add    al,al
c0003e50:	42                   	inc    edx
c0003e51:	09 00                	or     DWORD PTR [eax],eax
c0003e53:	c0 4c 09 00 c0       	ror    BYTE PTR [ecx+ecx*1+0x0],0xc0
c0003e58:	58                   	pop    eax
c0003e59:	09 00                	or     DWORD PTR [eax],eax
c0003e5b:	c0 62 09 00          	shl    BYTE PTR [edx+0x9],0x0
c0003e5f:	c0 6c 09 00 c0       	shr    BYTE PTR [ecx+ecx*1+0x0],0xc0
c0003e64:	76 09                	jbe    c0003e6f <interrupt_handlers+0x34f>
c0003e66:	00 c0                	add    al,al
c0003e68:	80 09 00             	or     BYTE PTR [ecx],0x0
c0003e6b:	c0 8a 09 00 c0 94 09 	ror    BYTE PTR [edx-0x6b3ffff7],0x9
c0003e72:	00 c0                	add    al,al
c0003e74:	9e                   	sahf
c0003e75:	09 00                	or     DWORD PTR [eax],eax
c0003e77:	c0 a8 09 00 c0 b2 09 	shr    BYTE PTR [eax-0x4d3ffff7],0x9
c0003e7e:	00 c0                	add    al,al
c0003e80:	bc 09 00 c0 c6       	mov    esp,0xc6c00009
c0003e85:	09 00                	or     DWORD PTR [eax],eax
c0003e87:	c0 d0 09             	rcl    al,0x9
c0003e8a:	00 c0                	add    al,al
c0003e8c:	da 09                	fimul  DWORD PTR [ecx]
c0003e8e:	00 c0                	add    al,al
c0003e90:	e4 09                	in     al,0x9
c0003e92:	00 c0                	add    al,al
c0003e94:	ee                   	out    dx,al
c0003e95:	09 00                	or     DWORD PTR [eax],eax
c0003e97:	c0 f8 09             	sar    al,0x9
c0003e9a:	00 c0                	add    al,al
c0003e9c:	02 0a                	add    cl,BYTE PTR [edx]
c0003e9e:	00 c0                	add    al,al
c0003ea0:	0c 0a                	or     al,0xa
c0003ea2:	00 c0                	add    al,al
c0003ea4:	16                   	push   ss
c0003ea5:	0a 00                	or     al,BYTE PTR [eax]
c0003ea7:	c0 20 0a             	shl    BYTE PTR [eax],0xa
c0003eaa:	00 c0                	add    al,al
c0003eac:	2a 0a                	sub    cl,BYTE PTR [edx]
c0003eae:	00 c0                	add    al,al
c0003eb0:	34 0a                	xor    al,0xa
c0003eb2:	00 c0                	add    al,al
c0003eb4:	3e 0a 00             	or     al,BYTE PTR ds:[eax]
c0003eb7:	c0 48 0a 00          	ror    BYTE PTR [eax+0xa],0x0
c0003ebb:	c0 52 0a 00          	rcl    BYTE PTR [edx+0xa],0x0
c0003ebf:	c0 5c 0a 00 c0       	rcr    BYTE PTR [edx+ecx*1+0x0],0xc0
c0003ec4:	66 0a 00             	data16 or al,BYTE PTR [eax]
c0003ec7:	c0 70 0a 00          	shl    BYTE PTR [eax+0xa],0x0
c0003ecb:	c0 7a 0a 00          	sar    BYTE PTR [edx+0xa],0x0
c0003ecf:	c0 84 0a 00 c0 8e 0a 	rol    BYTE PTR [edx+ecx*1+0xa8ec000],0x0
c0003ed6:	00 
c0003ed7:	c0 98 0a 00 c0 a2 0a 	rcr    BYTE PTR [eax-0x5d3ffff6],0xa
c0003ede:	00 c0                	add    al,al
c0003ee0:	ac                   	lods   al,BYTE PTR ds:[esi]
c0003ee1:	0a 00                	or     al,BYTE PTR [eax]
c0003ee3:	c0 b6 0a 00 c0 c0 0a 	shl    BYTE PTR [esi-0x3f3ffff6],0xa
c0003eea:	00 c0                	add    al,al
c0003eec:	ca 0a 00             	retf   0xa
c0003eef:	c0 d4 0a             	rcl    ah,0xa
c0003ef2:	00 c0                	add    al,al
c0003ef4:	de 0a                	fimul  WORD PTR [edx]
c0003ef6:	00 c0                	add    al,al
c0003ef8:	e8 0a 00 c0 f2       	call   b2c03f07 <MAGIC_NUMBER+0x97128f05>
c0003efd:	0a 00                	or     al,BYTE PTR [eax]
c0003eff:	c0 fc 0a             	sar    ah,0xa
c0003f02:	00 c0                	add    al,al
c0003f04:	06                   	push   es
c0003f05:	0b 00                	or     eax,DWORD PTR [eax]
c0003f07:	c0 10 0b             	rcl    BYTE PTR [eax],0xb
c0003f0a:	00 c0                	add    al,al
c0003f0c:	1a 0b                	sbb    cl,BYTE PTR [ebx]
c0003f0e:	00 c0                	add    al,al
c0003f10:	24 0b                	and    al,0xb
c0003f12:	00 c0                	add    al,al
c0003f14:	2e 0b 00             	or     eax,DWORD PTR cs:[eax]
c0003f17:	c0 38 0b             	sar    BYTE PTR [eax],0xb
c0003f1a:	00 c0                	add    al,al
c0003f1c:	42                   	inc    edx
c0003f1d:	0b 00                	or     eax,DWORD PTR [eax]
c0003f1f:	c0             	rol    BYTE PTR [esi+0x2],0x20

c0003f20 <default_eflags>:
c0003f20:	46                   	inc    esi
c0003f21:	02 20                	add    ah,BYTE PTR [eax]
	...

c0003f24 <default_cs>:
c0003f24:	08 00                	or     BYTE PTR [eax],al
	...

c0003f28 <hextable>:
c0003f28:	c7                   	(bad)
c0003f29:	3a 00                	cmp    al,BYTE PTR [eax]
c0003f2b:	c0               	sar    bh,0xff

c0003f2c <GLOBAL_CURSOR_POS>:
c0003f2c:	ff                   	(bad)
c0003f2d:	ff                   	.byte 0xff

Disassembly of section .comment:

00000000 <.comment>:
   0:	47                   	inc    edi
   1:	43                   	inc    ebx
   2:	43                   	inc    ebx
   3:	3a 20                	cmp    ah,BYTE PTR [eax]
   5:	28 47 4e             	sub    BYTE PTR [edi+0x4e],al
   8:	55                   	push   ebp
   9:	29 20                	sub    DWORD PTR [eax],esp
   b:	31 35 2e 32 2e 31    	xor    DWORD PTR ds:0x312e322e,esi
  11:	20 32                	and    BYTE PTR [edx],dh
  13:	30 32                	xor    BYTE PTR [edx],dh
  15:	36 30 31             	xor    BYTE PTR ss:[ecx],dh
  18:	30 33                	xor    BYTE PTR [ebx],dh
	...
