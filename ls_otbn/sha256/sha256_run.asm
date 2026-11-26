tool_env_var = %s RV32_TOOL_OBJDUMP
configured_tool_path = %s RV32_TOOL_OBJDUMP
objdump = %s /home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump
In archive ls_otbn/sha256/sha256_run.rv32embed.a:
rw-r--r-- 0/0  10368 Jan  1 08:00 1970 sha256_run.rv32embed.o
architecture: riscv:rv32, flags 0x00000110:
HAS_SYMS, D_PAGED
start address 0x00000000

Program Header:
    LOAD off    0x00001000 vaddr 0x00000000 paddr 0x00004000 align 2**12
         filesz 0x00000218 memsz 0x00000218 flags r-x
    LOAD off    0x00002000 vaddr 0x00000000 paddr 0x00008000 align 2**12
         filesz 0x00000160 memsz 0x00000160 flags rw-
Sections:
Idx Name          Size      VMA       LMA       File off  Algn
  0 .rodata.otbn.text 00000218  00000000  00004000  00001000  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  1 .rodata.otbn.data 00000160  00000000  00008000  00002000  2**5
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
SYMBOL TABLE:
00000000 l    d  .rodata.otbn.text	00000000 .rodata.otbn.text
00000000 l    d  .rodata.otbn.data	00000000 .rodata.otbn.data
00000000 l    df *ABS*	00000000 _otbn_local_app_sha256_run_ls_otbn/sha256/run_sha256.s
00000000 l       .rodata.otbn.text	00000000 _otbn_local_app_sha256_run_main
00000000 l    df *ABS*	00000000 _otbn_local_app_sha256_run_ls_otbn/sha256/sha256.s
00000020 l       .rodata.otbn.data	00000000 _otbn_local_app_sha256_run_bswap32_mask
0000008c l       .rodata.otbn.text	00000000 _otbn_local_app_sha256_run_bswap32_w23
000000ac l       .rodata.otbn.text	00000000 _otbn_local_app_sha256_run_sha256_process_block
00000040 l       .rodata.otbn.data	00000000 _otbn_local_app_sha256_run_sha256_K
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_sha256_run__dmem_data_start
00000218 g       .rodata.otbn.text	00000000 _otbn_local_app_sha256_run__imem_end
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_sha256_run__imem_start
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_sha256_run_state
00000160 g       .rodata.otbn.data	00000000 _otbn_local_app_sha256_run__dmem_data_end
0000001c g       .rodata.otbn.text	00000000 _otbn_local_app_sha256_run_sha256
00000160 g       *ABS*	00000000 _otbn_local_app_sha256_run__dmem_bss_offset
00000000 g       *ABS*	00000000 _otbn_remote_app_sha256_run__dmem_data_start
00000218 g       *ABS*	00000000 _otbn_remote_app_sha256_run__imem_end
00000000 g       *ABS*	00000000 _otbn_remote_app_sha256_run__imem_start
00000180 g       *ABS*	00000000 _otbn_remote_app_sha256_run_msg
00000000 g       *ABS*	00000000 _otbn_remote_app_sha256_run_state
00000160 g       *ABS*	00000000 _otbn_remote_app_sha256_run__dmem_bss_start
00000160 g       *ABS*	00000000 _otbn_remote_app_sha256_run__dmem_data_end
0000001c g       *ABS*	00000000 _otbn_remote_app_sha256_run_sha256
00000160 g       *ABS*	00000000 _otbn_remote_app_sha256_run_num_msg_chunks
00000bd8 g       *ABS*	00000000 _otbn_remote_app_sha256_run__dmem_bss_end
00000160 g       *ABS*	00000000 _otbn_remote_app_sha256_run__dmem_bss_offset
8223710b g       *ABS*	00000000 _otbn_remote_app_sha256_run__checksum


Contents of section .rodata.otbn.text:
 0000 37010000 13010116 032f0100 37050000  7......../..7...
 0010 13050518 ef008000 73000000 fbefff01  ........s.......
 0020 7b5af001 7bba4fe1 930a5001 130b6001  {Z..{.O...P...`.
 0030 930b7001 1301e001 b7010000 93810100  ..p.............
 0040 0bc02100 37010000 13010102 9301d001  ..!.7...........
 0050 0b403100 7b007f00 0b417501 ef000003  .@1.{....Au.....
 0060 0be05b81 0b417501 ef004002 0be06b81  ..[..Au...@...k.
 0070 ef00c003 13000000 1301e001 b7010000  ................
 0080 93810100 0bd02100 67800000 7bac7e01  ......!.g...{.~.
 0090 fbac7e43 7bad7e45 fbad7e47 fbcb8c03  ..~C{.~E..~G....
 00a0 fb4b7d03 fbcb7d03 67800000 b7150000  .K}...}.g.......
 00b0 938505c0 0bd15501 0bd16501 fb115001  ......U...e...P.
 00c0 7b182001 fb2b6a71 7bbcfb21 fbfc8b11  {. ..+jq{..!....
 00d0 7bfd8b13 7bbc7f0b fb6d9c79 fbedad79  {...{....m.y...y
 00e0 fb2b5a49 7bbcfb21 fbfc8b07 7bbd8b13  .+ZI{..!....{...
 00f0 7bfc7f03 7b6e9c79 7b6eae79 2b8c6d49  {...{n.y{n.y+.mI
 0100 2b0ccc01 2b0c5c01 fb3a5b21 7b3b6c21  +...+.\..:[!{;l!
 0110 0bd15501 0bd16501 8b6b0f00 b7150000  ..U...e..k......
 0120 938505c0 37060000 13060604 7b148002  ....7.......{...
 0130 0bc15501 0b416601 7b144002 7b2c7a59  ..U..Af.{.@.{,zY
 0140 fb3cfc21 7b3d9c07 fb7d9c0b 7b7e9c19  .<.!{=...}..{~..
 0150 7b6eae01 7b6ebe01 7b2d7c51 7b5c8001  {n..{n..{-|Q{\..
 0160 fb2d7c49 7b6dbd01 ab8ccb79 ab8cac01  .-|I{m.....y....
 0170 ab8c6c01 ab8c5c01 7b2c7a79 7b3d7c03  ..l...\.{,zy{=|.
 0180 fb7d7c0d 7b3e7c17 7b6eae01 7b6ebe01  .}|.{>|.{n..{n..
 0190 7b2d7c71 fb2d7c69 7b6dbd01 fbad7b49  {-|q.-|i{m....{I
 01a0 fb2dba69 7b6dbd01 2b0dcd79 2b8dac01  .-.i{m..+..y+...
 01b0 fb3b7d21 7bac4b19 fbeb8b01 2b8c8c59  .;}!{.K.....+..Y
 01c0 7b2c4c01 fbcb8b19 fbba5f21 7bbb6f21  {,L......._!{.o!
 01d0 13000000 2b0c7f01 7b3fec21 2b0c7f49  ....+...{?.!+..I
 01e0 7b3fec21 2b0c7f51 7b3fec21 2b0c7f59  {?.!+..Q{?.!+..Y
 01f0 7b3fec21 2b0c7f61 7b3fec21 2b0c7f69  {?.!+..a{?.!+..i
 0200 7b3fec21 2b0c7f71 7b3fec21 2b0c7f79  {?.!+..q{?.!+..y
 0210 7b3fec21 67800000                    {?.!g...        
Contents of section .rodata.otbn.data:
 0000 19cde05b abd9831f 8c68059b 7f520e51  ...[.....h...R.Q
 0010 3af54fa5 72f36e3c 85ae67bb 67e6096a  :.O.r.n<..g.g..j
 0020 ff000000 ff000000 ff000000 ff000000  ................
 0030 ff000000 ff000000 ff000000 ff000000  ................
 0040 982f8a42 91443771 cffbc0b5 a5dbb5e9  ./.B.D7q........
 0050 5bc25639 f111f159 a4823f92 d55e1cab  [.V9...Y..?..^..
 0060 98aa07d8 015b8312 be853124 c37d0c55  .....[....1$.}.U
 0070 745dbe72 feb1de80 a706dc9b 74f19bc1  t].r........t...
 0080 c1699be4 8647beef c69dc10f cca10c24  .i...G.........$
 0090 6f2ce92d aa84744a dca9b05c da88f976  o,.-..tJ...\...v
 00a0 52513e98 6dc631a8 c82703b0 c77f59bf  RQ>.m.1..'....Y.
 00b0 f30be0c6 4791a7d5 5163ca06 67292914  ....G...Qc..g)).
 00c0 850ab727 38211b2e fc6d2c4d 130d3853  ...'8!...m,M..8S
 00d0 54730a65 bb0a6a76 2ec9c281 852c7292  Ts.e..jv.....,r.
 00e0 a1e8bfa2 4b661aa8 708b4bc2 a3516cc7  ....Kf..p.K..Ql.
 00f0 19e892d1 240699d6 85350ef4 70a06a10  ....$....5..p.j.
 0100 16c1a419 086c371e 4c774827 b5bcb034  .....l7.LwH'...4
 0110 b30c1c39 4aaad84e 4fca9c5b f36f2e68  ...9J..NO..[.o.h
 0120 ee828f74 6f63a578 1478c884 0802c78c  ...toc.x.x......
 0130 faffbe90 eb6c50a4 f7a3f9be f27871c6  .....lP......xq.
 0140 00000000 00000000 00000000 00000000  ................
 0150 00000000 00000000 00000000 00000000  ................

Disassembly of section .rodata.otbn.text:

00000000 <_otbn_local_app_sha256_run__imem_start>:
   0:	00000137          	lui	x2,0x0
   4:	16010113          	addi	x2,x2,352 # 160 <_otbn_local_app_sha256_run__dmem_bss_offset>
   8:	00012f03          	lw	x30,0(x2)
   c:	00000537          	lui	x10,0x0
  10:	18050513          	addi	x10,x10,384 # 180 <_otbn_remote_app_sha256_run_msg>
  14:	008000ef          	jal	x1,1c <_otbn_local_app_sha256_run_sha256>
  18:	00000073          	ecall

0000001c <_otbn_local_app_sha256_run_sha256>:
  1c:	01ffeffb          	bn.xor         w31, w31, w31
  20:	01f05a7b          	bn.not         w20, w31
  24:	e14fba7b          	bn.rshi        w20, w31, w20 >> 224
  28:	01500a93          	addi	x21,x0,21
  2c:	01600b13          	addi	x22,x0,22
  30:	01700b93          	addi	x23,x0,23
  34:	01e00113          	addi	x2,x0,30
  38:	000001b7          	lui	x3,0x0
  3c:	00018193          	addi	x3,x3,0 # 0 <_otbn_local_app_sha256_run__imem_start>
  40:	0021c00b          	bn.lid         x2, 0(x3)
  44:	00000137          	lui	x2,0x0
  48:	02010113          	addi	x2,x2,32 # 20 <_otbn_local_app_sha256_run_bswap32_mask>
  4c:	01d00193          	addi	x3,x0,29
  50:	0031400b          	bn.lid         x3, 0(x2)
  54:	007f007b          	loop           x30, 8
  58:	0175410b          	bn.lid         x23, 0(x10++)
  5c:	030000ef          	jal	x1,8c <_otbn_local_app_sha256_run_bswap32_w23>
  60:	815be00b          	bn.movr        x21, x23
  64:	0175410b          	bn.lid         x23, 0(x10++)
  68:	024000ef          	jal	x1,8c <_otbn_local_app_sha256_run_bswap32_w23>
  6c:	816be00b          	bn.movr        x22, x23
  70:	03c000ef          	jal	x1,ac <_otbn_local_app_sha256_run_sha256_process_block>
  74:	00000013          	addi	x0,x0,0
  78:	01e00113          	addi	x2,x0,30
  7c:	000001b7          	lui	x3,0x0
  80:	00018193          	addi	x3,x3,0 # 0 <_otbn_local_app_sha256_run__imem_start>
  84:	0021d00b          	bn.sid         x2, 0(x3)
  88:	00008067          	jalr	x0,0(x1)

0000008c <_otbn_local_app_sha256_run_bswap32_w23>:
  8c:	017eac7b          	bn.and         w24, w29, w23
  90:	437eacfb          	bn.and         w25, w29, w23 >> 8
  94:	457ead7b          	bn.and         w26, w29, w23 >> 16
  98:	477eadfb          	bn.and         w27, w29, w23 >> 24
  9c:	038ccbfb          	bn.or          w23, w25, w24 << 8
  a0:	037d4bfb          	bn.or          w23, w26, w23 << 8
  a4:	037dcbfb          	bn.or          w23, w27, w23 << 8
  a8:	00008067          	jalr	x0,0(x1)

000000ac <_otbn_local_app_sha256_run_sha256_process_block>:
  ac:	000015b7          	lui	x11,0x1
  b0:	c0058593          	addi	x11,x11,-1024 # c00 <_otbn_remote_app_sha256_run__dmem_bss_end+0x28>
  b4:	0155d10b          	bn.sid         x21, 0(x11++)
  b8:	0165d10b          	bn.sid         x22, 0(x11++)
  bc:	015011fb          	loopi          3, 22
  c0:	0120187b          	loopi          16, 19
  c4:	716a2bfb          	bn.and         w23, w20, w22 >> 192
  c8:	21fbbc7b          	bn.rshi        w24, w23, w31 >> 32
  cc:	118bfcfb          	bn.rshi        w25, w23, w24 >> 17
  d0:	138bfd7b          	bn.rshi        w26, w23, w24 >> 19
  d4:	0b7fbc7b          	bn.rshi        w24, w31, w23 >> 10
  d8:	799c6dfb          	bn.xor         w27, w24, w25 >> 224
  dc:	79adedfb          	bn.xor         w27, w27, w26 >> 224
  e0:	495a2bfb          	bn.and         w23, w20, w21 >> 32
  e4:	21fbbc7b          	bn.rshi        w24, w23, w31 >> 32
  e8:	078bfcfb          	bn.rshi        w25, w23, w24 >> 7
  ec:	138bbd7b          	bn.rshi        w26, w23, w24 >> 18
  f0:	037ffc7b          	bn.rshi        w24, w31, w23 >> 3
  f4:	799c6e7b          	bn.xor         w28, w24, w25 >> 224
  f8:	79ae6e7b          	bn.xor         w28, w28, w26 >> 224
  fc:	496d8c2b          	bn.add         w24, w27, w22 >> 32
 100:	01cc0c2b          	bn.add         w24, w24, w28
 104:	015c0c2b          	bn.add         w24, w24, w21
 108:	215b3afb          	bn.rshi        w21, w22, w21 >> 32
 10c:	216c3b7b          	bn.rshi        w22, w24, w22 >> 32
 110:	0155d10b          	bn.sid         x21, 0(x11++)
 114:	0165d10b          	bn.sid         x22, 0(x11++)
 118:	000f6b8b          	bn.mov         w23, w30
 11c:	000015b7          	lui	x11,0x1
 120:	c0058593          	addi	x11,x11,-1024 # c00 <_otbn_remote_app_sha256_run__dmem_bss_end+0x28>
 124:	00000637          	lui	x12,0x0
 128:	04060613          	addi	x12,x12,64 # 40 <_otbn_local_app_sha256_run_sha256_K>
 12c:	0280147b          	loopi          8, 41
 130:	0155c10b          	bn.lid         x21, 0(x11++)
 134:	0166410b          	bn.lid         x22, 0(x12++)
 138:	0240147b          	loopi          8, 37
 13c:	597a2c7b          	bn.and         w24, w20, w23 >> 96
 140:	21fc3cfb          	bn.rshi        w25, w24, w31 >> 32
 144:	079c3d7b          	bn.rshi        w26, w24, w25 >> 6
 148:	0b9c7dfb          	bn.rshi        w27, w24, w25 >> 11
 14c:	199c7e7b          	bn.rshi        w28, w24, w25 >> 25
 150:	01ae6e7b          	bn.xor         w28, w28, w26
 154:	01be6e7b          	bn.xor         w28, w28, w27
 158:	517c2d7b          	bn.and         w26, w24, w23 >> 64
 15c:	01805c7b          	bn.not         w24, w24
 160:	497c2dfb          	bn.and         w27, w24, w23 >> 32
 164:	01bd6d7b          	bn.xor         w26, w26, w27
 168:	79cb8cab          	bn.add         w25, w23, w28 >> 224
 16c:	01ac8cab          	bn.add         w25, w25, w26
 170:	016c8cab          	bn.add         w25, w25, w22
 174:	015c8cab          	bn.add         w25, w25, w21
 178:	797a2c7b          	bn.and         w24, w20, w23 >> 224
 17c:	037c3d7b          	bn.rshi        w26, w24, w23 >> 2
 180:	0d7c7dfb          	bn.rshi        w27, w24, w23 >> 13
 184:	177c3e7b          	bn.rshi        w28, w24, w23 >> 22
 188:	01ae6e7b          	bn.xor         w28, w28, w26
 18c:	01be6e7b          	bn.xor         w28, w28, w27
 190:	717c2d7b          	bn.and         w26, w24, w23 >> 192
 194:	697c2dfb          	bn.and         w27, w24, w23 >> 160
 198:	01bd6d7b          	bn.xor         w26, w26, w27
 19c:	497badfb          	bn.and         w27, w23, w23 >> 32
 1a0:	69ba2dfb          	bn.and         w27, w20, w27 >> 160
 1a4:	01bd6d7b          	bn.xor         w26, w26, w27
 1a8:	79cd0d2b          	bn.add         w26, w26, w28 >> 224
 1ac:	01ac8d2b          	bn.add         w26, w25, w26
 1b0:	217d3bfb          	bn.rshi        w23, w26, w23 >> 32
 1b4:	194bac7b          	bn.and         w24, w23, w20 << 96
 1b8:	018bebfb          	bn.xor         w23, w23, w24
 1bc:	598c8c2b          	bn.add         w24, w25, w24 >> 96
 1c0:	014c2c7b          	bn.and         w24, w24, w20
 1c4:	198bcbfb          	bn.or          w23, w23, w24 << 96
 1c8:	215fbafb          	bn.rshi        w21, w31, w21 >> 32
 1cc:	216fbb7b          	bn.rshi        w22, w31, w22 >> 32
 1d0:	00000013          	addi	x0,x0,0
 1d4:	017f0c2b          	bn.add         w24, w30, w23
 1d8:	21ec3f7b          	bn.rshi        w30, w24, w30 >> 32
 1dc:	497f0c2b          	bn.add         w24, w30, w23 >> 32
 1e0:	21ec3f7b          	bn.rshi        w30, w24, w30 >> 32
 1e4:	517f0c2b          	bn.add         w24, w30, w23 >> 64
 1e8:	21ec3f7b          	bn.rshi        w30, w24, w30 >> 32
 1ec:	597f0c2b          	bn.add         w24, w30, w23 >> 96
 1f0:	21ec3f7b          	bn.rshi        w30, w24, w30 >> 32
 1f4:	617f0c2b          	bn.add         w24, w30, w23 >> 128
 1f8:	21ec3f7b          	bn.rshi        w30, w24, w30 >> 32
 1fc:	697f0c2b          	bn.add         w24, w30, w23 >> 160
 200:	21ec3f7b          	bn.rshi        w30, w24, w30 >> 32
 204:	717f0c2b          	bn.add         w24, w30, w23 >> 192
 208:	21ec3f7b          	bn.rshi        w30, w24, w30 >> 32
 20c:	797f0c2b          	bn.add         w24, w30, w23 >> 224
 210:	21ec3f7b          	bn.rshi        w30, w24, w30 >> 32
 214:	00008067          	jalr	x0,0(x1)

Disassembly of section .rodata.otbn.data:

00000000 <_otbn_local_app_sha256_run__dmem_data_start>:
   0:	cd19                	c.beqz	x10,1e <_otbn_local_app_sha256_run_sha256+0x2>
   2:	5be0                	c.lw	x8,116(x15)
   4:	1f83d9ab          	bn.addm        w19, w7, w24
   8:	688c                	c.flw	f11,16(x9)
   a:	9b05                	c.andi	x14,-31
   c:	527f                	0x527f
   e:	510e                	c.lwsp	x2,224(x2)
  10:	f53a                	c.fswsp	f14,168(x2)
  12:	f372a54f          	fnmadd.d	f10,f5,f23,f30,rdn
  16:	3c6e                	c.fldsp	f24,248(x2)
  18:	ae85                	c.j	388 <_otbn_local_app_sha256_run__imem_end+0x170>
  1a:	e667bb67          	0xe667bb67
  1e:	6a09                	c.lui	x20,0x2

00000020 <_otbn_local_app_sha256_run_bswap32_mask>:
  20:	00ff                	0xff
  22:	0000                	c.unimp
  24:	00ff                	0xff
  26:	0000                	c.unimp
  28:	00ff                	0xff
  2a:	0000                	c.unimp
  2c:	00ff                	0xff
  2e:	0000                	c.unimp
  30:	00ff                	0xff
  32:	0000                	c.unimp
  34:	00ff                	0xff
  36:	0000                	c.unimp
  38:	00ff                	0xff
  3a:	0000                	c.unimp
  3c:	00ff                	0xff
	...

00000040 <_otbn_local_app_sha256_run_sha256_K>:
  40:	2f98                	c.fld	f14,24(x15)
  42:	428a                	c.lwsp	x5,128(x2)
  44:	4491                	c.li	x9,4
  46:	fbcf7137          	lui	x2,0xfbcf7
  4a:	b5c0                	c.fsd	f8,168(x11)
  4c:	dba5                	c.beqz	x15,ffffffbc <_otbn_remote_app_sha256_run__checksum+0x7ddc8eb1>
  4e:	e9b5                	c.bnez	x11,c2 <_otbn_local_app_sha256_run_sha256_process_block+0x16>
  50:	3956c25b          	0x3956c25b
  54:	11f1                	c.addi	x3,-4
  56:	59f1                	c.li	x19,-4
  58:	82a4                	0x82a4
  5a:	5ed5923f aa98ab1c 	0xaa98ab1c5ed5923f
  62:	5b01d807          	0x5b01d807
  66:	85be1283          	lh	x5,-1957(x28)
  6a:	2431                	c.jal	276 <_otbn_local_app_sha256_run__imem_end+0x5e>
  6c:	550c7dc3          	0x550c7dc3
  70:	5d74                	c.lw	x13,124(x10)
  72:	72be                	c.flwsp	f5,236(x2)
  74:	b1fe                	c.fsdsp	f31,224(x2)
  76:	80de                	c.mv	x1,x23
  78:	9bdc06a7          	0x9bdc06a7
  7c:	f174                	c.fsw	f13,100(x10)
  7e:	69c1c19b          	0x69c1c19b
  82:	4786e49b          	0x4786e49b
  86:	efbe                	c.fswsp	f15,220(x2)
  88:	9dc6                	c.add	x27,x17
  8a:	0fc1                	c.addi	x31,16
  8c:	a1cc                	c.fsd	f11,128(x11)
  8e:	240c                	c.fld	f11,8(x8)
  90:	2de92c6f          	jal	x24,9236e <_otbn_remote_app_sha256_run__dmem_bss_end+0x91796>
  94:	84aa                	c.mv	x9,x10
  96:	4a74                	c.lw	x13,84(x12)
  98:	a9dc                	c.fsd	f15,144(x11)
  9a:	5cb0                	c.lw	x12,120(x9)
  9c:	88da                	c.mv	x17,x22
  9e:	76f9                	c.lui	x13,0xffffe
  a0:	5152                	c.lwsp	x2,52(x2)
  a2:	983e                	c.add	x16,x15
  a4:	c66d                	c.beqz	x12,18e <_otbn_remote_app_sha256_run_msg+0xe>
  a6:	a831                	c.j	c2 <_otbn_local_app_sha256_run_sha256_process_block+0x16>
  a8:	27c8                	c.fld	f10,136(x15)
  aa:	7fc7b003          	0x7fc7b003
  ae:	bf59                	c.j	44 <_otbn_local_app_sha256_run_sha256_K+0x4>
  b0:	c6e00bf3          	0xc6e00bf3
  b4:	d5a79147          	0xd5a79147
  b8:	6351                	c.lui	x6,0x14
  ba:	06ca                	c.slli	x13,0x12
  bc:	14292967          	0x14292967
  c0:	0a85                	c.addi	x21,1
  c2:	213827b7          	lui	x15,0x21382
  c6:	6dfc2e1b          	0x6dfc2e1b
  ca:	4d2c                	c.lw	x11,88(x10)
  cc:	53380d13          	addi	x26,x16,1331
  d0:	7354                	c.flw	f13,36(x14)
  d2:	650a                	c.flwsp	f10,128(x2)
  d4:	766a0abb          	bn.mulqacc.so  w21.u, w20.3, w6.2, 0
  d8:	c92e                	c.swsp	x11,144(x2)
  da:	81c2                	c.mv	x3,x16
  dc:	2c85                	c.jal	34c <_otbn_local_app_sha256_run__imem_end+0x134>
  de:	9272                	c.add	x4,x28
  e0:	e8a1                	c.bnez	x9,130 <_otbn_local_app_sha256_run_sha256_process_block+0x84>
  e2:	664ba2bf 8b70a81a 	0x8b70a81a664ba2bf
  ea:	51a3c24b          	fnmsub.s	f4,f7,f26,f10,rmm
  ee:	c76c                	c.sw	x11,76(x14)
  f0:	e819                	c.bnez	x8,106 <_otbn_local_app_sha256_run_sha256_process_block+0x5a>
  f2:	d192                	c.swsp	x4,224(x2)
  f4:	0624                	c.addi4spn	x9,x2,776
  f6:	d699                	c.beqz	x13,4 <_otbn_local_app_sha256_run__dmem_data_start+0x4>
  f8:	3585                	c.jal	ffffff58 <_otbn_remote_app_sha256_run__checksum+0x7ddc8e4d>
  fa:	f40e                	c.fswsp	f3,40(x2)
  fc:	a070                	c.fsd	f12,192(x8)
  fe:	106a                	c.slli	x0,0x3a
 100:	c116                	c.swsp	x5,128(x2)
 102:	19a4                	c.addi4spn	x9,x2,248
 104:	6c08                	c.flw	f10,24(x8)
 106:	774c1e37          	lui	x28,0x774c1
 10a:	2748                	c.fld	f10,136(x14)
 10c:	bcb5                	c.j	fffffb88 <_otbn_remote_app_sha256_run__checksum+0x7ddc8a7d>
 10e:	34b0                	c.fld	f12,104(x9)
 110:	391c0cb3          	0x391c0cb3
 114:	aa4a                	c.fsdsp	f18,272(x2)
 116:	4ed8                	c.lw	x14,28(x13)
 118:	5b9cca4f          	fnmadd.d	f20,f25,f25,f11,rmm
 11c:	682e6ff3          	csrrsi	x31,0x682,28
 120:	82ee                	c.mv	x5,x27
 122:	636f748f          	0x636f748f
 126:	78a5                	c.lui	x17,0xfffe9
 128:	7814                	c.flw	f13,48(x8)
 12a:	84c8                	0x84c8
 12c:	0208                	c.addi4spn	x10,x2,256
 12e:	fffa8cc7          	fmsub.q	f25,f21,f31,f31,rne
 132:	90be                	c.add	x1,x15
 134:	a4506ceb          	0xa4506ceb
 138:	bef9a3f7          	0xbef9a3f7
 13c:	78f2                	c.flwsp	f17,60(x2)
 13e:	c671                	c.beqz	x12,20a <_otbn_remote_app_sha256_run_msg+0x8a>
	...

