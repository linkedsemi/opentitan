tool_env_var = %s RV32_TOOL_OBJDUMP
configured_tool_path = %s RV32_TOOL_OBJDUMP
objdump = %s /home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump
In archive ls_otbn_rsa4096/rsa4096.rv32embed.a:
rw-r--r-- 0/0   9388 Jan  1 08:00 1970 rsa4096.rv32embed.o
architecture: riscv:rv32, flags 0x00000110:
HAS_SYMS, D_PAGED
start address 0x00000000

Program Header:
    LOAD off    0x00001000 vaddr 0x00000000 paddr 0x00004000 align 2**12
         filesz 0x00000638 memsz 0x00000638 flags r-x
    LOAD off    0x00000074 vaddr 0x00000000 paddr 0x00000000 align 2**12
         filesz 0x00000000 memsz 0x00000000 flags rw-
Sections:
Idx Name          Size      VMA       LMA       File off  Algn
  0 .rodata.otbn.text 00000638  00000000  00004000  00001000  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  1 .rodata.otbn.data 00000000  00000000  00000000  00001640  2**5
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
SYMBOL TABLE:
00000000 l    d  .rodata.otbn.text	00000000 .rodata.otbn.text
00000000 l    d  .rodata.otbn.data	00000000 .rodata.otbn.data
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa4096_ls_otbn_rsa4096/src/run_rsa_modexp.s
00000000 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_start
0000004c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_rsa_2048_modexp
00000054 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_rsa_2048_modexp_f4
0000005c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_rsa_3072_modexp
00000064 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_rsa_3072_modexp_f4
0000006c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_rsa_4096_modexp
00000074 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_rsa_4096_modexp_f4
0000007c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_do_modexp
000000d4 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_do_modexp_f4
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa4096_ls_otbn_rsa4096/src/modexp.s
00000124 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_sel_sqr_or_sqrmul
000002e8 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_montmul_mul1
000002cc l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_cond_sub_to_dmem
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa4096_ls_otbn_rsa4096/src/montmul.s
00000358 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_m0inv
000003a4 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_double_and_reduce
00000500 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_cond_sub_to_reg
000003f8 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_compute_rr
00000478 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_mul256_w30xw25
000004bc l       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_mul256_w30xw2
00000614 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_modload
0000013c g       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_modexp
00000565 g       *ABS*	00000000 _otbn_local_app_rsa4096_MODE_RSA_2048_MODEXP_F4
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_rsa4096__dmem_data_start
00000524 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_mont_loop
00000638 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096__imem_end
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096__imem_start
00000378 g       *ABS*	00000000 _otbn_local_app_rsa4096_MODE_RSA_3072_MODEXP
000000ee g       *ABS*	00000000 _otbn_local_app_rsa4096_MODE_RSA_4096_MODEXP_F4
0000070b g       *ABS*	00000000 _otbn_local_app_rsa4096_MODE_RSA_4096_MODEXP
000006d1 g       *ABS*	00000000 _otbn_local_app_rsa4096_MODE_RSA_3072_MODEXP_F4
000005d0 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_montmul
000001f0 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa4096_modexp_65537
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_rsa4096__dmem_data_end
0000076b g       *ABS*	00000000 _otbn_local_app_rsa4096_MODE_RSA_2048_MODEXP
00000000 g       *ABS*	00000000 _otbn_local_app_rsa4096__dmem_bss_offset
00000614 g       *ABS*	00000000 _otbn_remote_app_rsa4096_modload
0000013c g       *ABS*	00000000 _otbn_remote_app_rsa4096_modexp
00000565 g       *ABS*	00000000 _otbn_remote_app_rsa4096_MODE_RSA_2048_MODEXP_F4
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa4096__dmem_data_start
00000020 g       *ABS*	00000000 _otbn_remote_app_rsa4096_n
00000524 g       *ABS*	00000000 _otbn_remote_app_rsa4096_mont_loop
00000638 g       *ABS*	00000000 _otbn_remote_app_rsa4096__imem_end
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa4096__imem_start
00000378 g       *ABS*	00000000 _otbn_remote_app_rsa4096_MODE_RSA_3072_MODEXP
000000ee g       *ABS*	00000000 _otbn_remote_app_rsa4096_MODE_RSA_4096_MODEXP_F4
0000070b g       *ABS*	00000000 _otbn_remote_app_rsa4096_MODE_RSA_4096_MODEXP
000006d1 g       *ABS*	00000000 _otbn_remote_app_rsa4096_MODE_RSA_3072_MODEXP_F4
000005d0 g       *ABS*	00000000 _otbn_remote_app_rsa4096_montmul
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa4096_mode
000001f0 g       *ABS*	00000000 _otbn_remote_app_rsa4096_modexp_65537
00000420 g       *ABS*	00000000 _otbn_remote_app_rsa4096_inout
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa4096__dmem_bss_start
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa4096__dmem_data_end
00000220 g       *ABS*	00000000 _otbn_remote_app_rsa4096_d
0000076b g       *ABS*	00000000 _otbn_remote_app_rsa4096_MODE_RSA_2048_MODEXP
00000640 g       *ABS*	00000000 _otbn_remote_app_rsa4096__dmem_bss_end
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa4096__dmem_bss_offset
caaec9d8 g       *ABS*	00000000 _otbn_remote_app_rsa4096__checksum


Contents of section .rodata.otbn.text:
 0000 fbefff01 37010000 13010100 03210100  ....7........!..
 0010 9301b076 630c3102 93015056 630c3102  ...vc.1...PVc.1.
 0020 93018037 630c3102 9301106d 630c3102  ...7c.1....mc.1.
 0030 9301b070 630c3102 9301e00e 630c3102  ...pc.1.....c.1.
 0040 731000c0 731000c0 731000c0 130f8000  s...s...s.......
 0050 6f00c002 130f8000 6f00c007 130fc000  o.......o.......
 0060 6f00c001 130fc000 6f00c006 130f0001  o.......o.......
 0070 6f00c000 130f0001 6f00c005 37080000  o.......o...7...
 0080 13080802 b7080000 93880862 37190000  ...........b7...
 0090 130909c0 ef000058 37070000 13070742  .......X7......B
 00a0 b7070000 93870722 37110000 130101e0  ......."7.......
 00b0 ef00c008 b7110000 938101e0 37020000  ............7...
 00c0 13020242 7b001f00 0bc10100 0b510200  ...B{........Q..
 00d0 73000000 37080000 13080802 b7080000  s...7...........
 00e0 93880862 37190000 130909c0 ef008052  ...b7..........R
 00f0 37070000 13070742 37110000 130101e0  7......B7.......
 0100 ef00000f b7110000 938101e0 37020000  ............7...
 0110 13020242 7b001f00 0bc10100 0b510200  ...B{........Q..
 0120 73000000 7b003f00 0bc09a00 0b62b480  s...{.?......b..
 0130 0b003100 0bd10a00 67800000 13044000  ..1.....g.....@.
 0140 93043000 13054000 93052000 930fffff  ..0...@... .....
 0150 93090700 130a0900 930a0700 ef004047  ..............@G
 0160 7b001f00 0bd18a00 13041400 2b112100  {...........+.!.
 0170 93010800 930a0100 7b002f00 0bc1b100  ........{./.....
 0180 2bb12f00 0bd1ba00 131c8f00 7b003c01  +./.........{.<.
 0190 93090100 130a0100 930a0100 ef004043  ..............@C
 01a0 7b001f00 0bd18a00 13041400 93090700  {...............
 01b0 130a0100 930a0100 ef008041 2b012100  ...........A+.!.
 01c0 138a0700 7b002f00 0b40ba00 2b212100  ....{./..@..+!!.
 01d0 0b51ba00 930a0100 eff0dff4 13000000  .Q..............
 01e0 93090100 930a0100 ef000010 67800000  ............g...
 01f0 13044000 93043000 13054000 93052000  ..@...0...@... .
 0200 930fffff 93090700 130a0900 930a0700  ................
 0210 ef00003c 7b001f00 0bd18a00 13041400  ...<{...........
 0220 930a0100 2b112100 93010800 7b002f00  ....+.!.....{./.
 0230 0bc1b100 2bb12f00 0bd1ba00 93090100  ....+./.........
 0240 130a0100 ef00c038 930a0100 7b001f00  .......8....{...
 0250 0bd18a00 13041400 93090700 130a0100  ................
 0260 ef000037 930a0100 13044000 7b001f00  ...7......@.{...
 0270 0bd18a00 13041400 7b187000 93090100  ........{.p.....
 0280 130a0100 ef00c034 930a0100 7b001f00  .......4....{...
 0290 0bd18a00 13041400 13000000 93090700  ................
 02a0 130a0100 ef00c032 930a0100 13044000  .......2......@.
 02b0 7b001f00 0bd18a00 13041400 93090100  {...............
 02c0 930a0100 ef004002 67800000 7b004f00  ......@.g...{.O.
 02d0 0b419800 0b62b480 ab313100 0b812180  .A...b...11...!.
 02e0 0bd1ba00 67800000 0bc09800 0be10f00  ....g...........
 02f0 7b000f00 8be0a580 7b612100 2b411100  {.......{a!.+A..
 0300 13030800 93830900 7b003f00 13080300  ........{.?.....
 0310 93890300 ef000021 0be10f00 13080300  .......!........
 0320 93890300 2b112180 7b002f00 0b419800  ....+.!.{./..A..
 0330 0b62b480 0bb02180 13044000 13054000  .b....!...@...@.
 0340 13080300 93890300 eff05ff8 13080300  .........._.....
 0350 93890300 67800000 7b600000 2b401000  ....g...{`..+@..
 0360 8b6e0000 7b10c400 3b10de01 3b20de03  .n..{...;...; ..
 0370 bb20de49 3b00de05 3b00de0b 3b00de11  . .I;...;...;...
 0380 3b20de07 3b20de0d 3b20de13 bb20de79  ; ..; ..; ... .y
 0390 fba00000 fbce1e00 2b000000 ab9edf01  ........+.......
 03a0 67800000 ab9fff01 ab9fff81 13012000  g............. .
 03b0 93013000 13054000 93050800 7b004f00  ..0...@.....{.O.
 03c0 0b603580 aba13100 0bc12500 0bb02180  .`5...1...%...!.
 03d0 8be0a180 2ba1ff01 aba1ff81 7b613100  ....+.......{a1.
 03e0 2b4111c0 13044000 13050800 ef004011  +A....@.......@.
 03f0 13080500 67800000 ab9fff01 13050800  ....g...........
 0400 93054000 93013000 7b002f00 0b413500  ..@...0.{./..A5.
 0410 abb13f00 8be0b180 13153f00 7b001500  ..?.......?.{...
 0420 eff05ff8 13000000 13044000 930a0900  .._.......@.....
 0430 7b001f00 0bd18a00 13041400 93043000  {.............0.
 0440 13054000 93052000 13044000 fb128000  ..@... ...@.....
 0450 93090900 130a0900 ef008017 13010900  ................
 0460 93010400 7b001f00 0b513100 93811100  ....{....Q1.....
 0470 13000000 67800000 3b109f01 3b209f03  ....g...;...; ..
 0480 bb2d9f49 3b009f05 3b009f0b 3b009f11  .-.I;...;...;...
 0490 3b209f07 3b209f0d 3b209f13 bb2d9f79  ; ..; ..; ...-.y
 04a0 3b009f0f 3b009f15 3b009f1b 3b209f17  ;...;...;...; ..
 04b0 3b2d9f5d 3b0d9f7f 67800000 3b102f00  ;-.];...g...;./.
 04c0 3b202f02 bb2d2f48 3b002f04 3b002f0a  ; /..-/H;./.;./.
 04d0 3b002f10 3b202f06 3b202f0c 3b202f12  ;./.; /.; /.; /.
 04e0 bb2d2f78 3b002f0e 3b002f14 3b002f1a  .-/x;./.;./.;./.
 04f0 3b202f16 3b2d2f5c 3b0d2f7e 67800000  ; /.;-/\;./~g...
 0500 1306e001 93068001 7b004f00 0b41d800  ........{.O..A..
 0510 0b60c480 ab3e8f01 0b8cee81 8be08680  .`...>..........
 0520 67800000 130b0800 1306e001 93068001  g...............
 0530 13044000 13054000 0bc1c900 eff01ff8  ..@...@.........
 0540 0b62d480 2b8f8d01 ab2efd01 8bec0100  .b..+...........
 0550 eff09ff2 8bec0d00 0b6e0d00 0b6c0f00  .........n...l..
 0560 0b41c800 eff05ff1 ab8d8d01 2b2efd01  .A...._.....+...
 0570 7b80df00 0bc1c900 eff05ff4 0b62d480  {........._..b..
 0580 ab8d8d01 2b2dfd01 2b8cdd01 ab2efd01  ....+-..+.......
 0590 0b41c800 eff05fee ab8d8d01 2b2dfd01  .A...._.....+-..
 05a0 2b8ccd81 8be0a680 2b2efd81 2bacce81  +.......+...+...
 05b0 8be0a680 13080b00 13044000 13054000  ..........@...@.
 05c0 eff01ff4 13080b00 13044000 67800000  ..........@.g...
 05d0 0bc09800 0be10f00 7b000f00 8be0a580  ........{.......
 05e0 7b007f00 0b41ba00 93020a00 13030800  {....A..........
 05f0 93830900 eff01ff3 138a0200 13080300  ................
 0600 93890300 13044000 13054000 93052000  ......@...@... .
 0610 67800000 1304c001 0b408800 13011000  g........@......
 0620 b30f2f40 eff05fd3 9304d001 0bd09800  ../@.._.........
 0630 eff09fdc 67800000                    ....g...        

Disassembly of section .rodata.otbn.text:

00000000 <_otbn_local_app_rsa4096__imem_start>:
   0:	01ffeffb          	bn.xor         w31, w31, w31
   4:	00000137          	lui	x2,0x0
   8:	00010113          	addi	x2,x2,0 # 0 <_otbn_local_app_rsa4096__imem_start>
   c:	00012103          	lw	x2,0(x2)
  10:	76b00193          	addi	x3,x0,1899
  14:	02310c63          	beq	x2,x3,4c <_otbn_local_app_rsa4096_rsa_2048_modexp>
  18:	56500193          	addi	x3,x0,1381
  1c:	02310c63          	beq	x2,x3,54 <_otbn_local_app_rsa4096_rsa_2048_modexp_f4>
  20:	37800193          	addi	x3,x0,888
  24:	02310c63          	beq	x2,x3,5c <_otbn_local_app_rsa4096_rsa_3072_modexp>
  28:	6d100193          	addi	x3,x0,1745
  2c:	02310c63          	beq	x2,x3,64 <_otbn_local_app_rsa4096_rsa_3072_modexp_f4>
  30:	70b00193          	addi	x3,x0,1803
  34:	02310c63          	beq	x2,x3,6c <_otbn_local_app_rsa4096_rsa_4096_modexp>
  38:	0ee00193          	addi	x3,x0,238
  3c:	02310c63          	beq	x2,x3,74 <_otbn_local_app_rsa4096_rsa_4096_modexp_f4>
  40:	c0001073          	unimp
  44:	c0001073          	unimp
  48:	c0001073          	unimp

0000004c <_otbn_local_app_rsa4096_rsa_2048_modexp>:
  4c:	00800f13          	addi	x30,x0,8
  50:	02c0006f          	jal	x0,7c <_otbn_local_app_rsa4096_do_modexp>

00000054 <_otbn_local_app_rsa4096_rsa_2048_modexp_f4>:
  54:	00800f13          	addi	x30,x0,8
  58:	07c0006f          	jal	x0,d4 <_otbn_local_app_rsa4096_do_modexp_f4>

0000005c <_otbn_local_app_rsa4096_rsa_3072_modexp>:
  5c:	00c00f13          	addi	x30,x0,12
  60:	01c0006f          	jal	x0,7c <_otbn_local_app_rsa4096_do_modexp>

00000064 <_otbn_local_app_rsa4096_rsa_3072_modexp_f4>:
  64:	00c00f13          	addi	x30,x0,12
  68:	06c0006f          	jal	x0,d4 <_otbn_local_app_rsa4096_do_modexp_f4>

0000006c <_otbn_local_app_rsa4096_rsa_4096_modexp>:
  6c:	01000f13          	addi	x30,x0,16
  70:	00c0006f          	jal	x0,7c <_otbn_local_app_rsa4096_do_modexp>

00000074 <_otbn_local_app_rsa4096_rsa_4096_modexp_f4>:
  74:	01000f13          	addi	x30,x0,16
  78:	05c0006f          	jal	x0,d4 <_otbn_local_app_rsa4096_do_modexp_f4>

0000007c <_otbn_local_app_rsa4096_do_modexp>:
  7c:	00000837          	lui	x16,0x0
  80:	02080813          	addi	x16,x16,32 # 20 <_otbn_remote_app_rsa4096_n>
  84:	000008b7          	lui	x17,0x0
  88:	62088893          	addi	x17,x17,1568 # 620 <_otbn_local_app_rsa4096_modload+0xc>
  8c:	00001937          	lui	x18,0x1
  90:	c0090913          	addi	x18,x18,-1024 # c00 <_otbn_local_app_rsa4096_MODE_RSA_2048_MODEXP+0x495>
  94:	580000ef          	jal	x1,614 <_otbn_local_app_rsa4096_modload>
  98:	00000737          	lui	x14,0x0
  9c:	42070713          	addi	x14,x14,1056 # 420 <_otbn_remote_app_rsa4096_inout>
  a0:	000007b7          	lui	x15,0x0
  a4:	22078793          	addi	x15,x15,544 # 220 <_otbn_remote_app_rsa4096_d>
  a8:	00001137          	lui	x2,0x1
  ac:	e0010113          	addi	x2,x2,-512 # e00 <_otbn_local_app_rsa4096_MODE_RSA_2048_MODEXP+0x695>
  b0:	08c000ef          	jal	x1,13c <_otbn_local_app_rsa4096_modexp>
  b4:	000011b7          	lui	x3,0x1
  b8:	e0018193          	addi	x3,x3,-512 # e00 <_otbn_local_app_rsa4096_MODE_RSA_2048_MODEXP+0x695>
  bc:	00000237          	lui	x4,0x0
  c0:	42020213          	addi	x4,x4,1056 # 420 <_otbn_remote_app_rsa4096_inout>
  c4:	001f007b          	loop           x30, 2
  c8:	0001c10b          	bn.lid         x0, 0(x3++)
  cc:	0002510b          	bn.sid         x0, 0(x4++)
  d0:	00000073          	ecall

000000d4 <_otbn_local_app_rsa4096_do_modexp_f4>:
  d4:	00000837          	lui	x16,0x0
  d8:	02080813          	addi	x16,x16,32 # 20 <_otbn_remote_app_rsa4096_n>
  dc:	000008b7          	lui	x17,0x0
  e0:	62088893          	addi	x17,x17,1568 # 620 <_otbn_local_app_rsa4096_modload+0xc>
  e4:	00001937          	lui	x18,0x1
  e8:	c0090913          	addi	x18,x18,-1024 # c00 <_otbn_local_app_rsa4096_MODE_RSA_2048_MODEXP+0x495>
  ec:	528000ef          	jal	x1,614 <_otbn_local_app_rsa4096_modload>
  f0:	00000737          	lui	x14,0x0
  f4:	42070713          	addi	x14,x14,1056 # 420 <_otbn_remote_app_rsa4096_inout>
  f8:	00001137          	lui	x2,0x1
  fc:	e0010113          	addi	x2,x2,-512 # e00 <_otbn_local_app_rsa4096_MODE_RSA_2048_MODEXP+0x695>
 100:	0f0000ef          	jal	x1,1f0 <_otbn_local_app_rsa4096_modexp_65537>
 104:	000011b7          	lui	x3,0x1
 108:	e0018193          	addi	x3,x3,-512 # e00 <_otbn_local_app_rsa4096_MODE_RSA_2048_MODEXP+0x695>
 10c:	00000237          	lui	x4,0x0
 110:	42020213          	addi	x4,x4,1056 # 420 <_otbn_remote_app_rsa4096_inout>
 114:	001f007b          	loop           x30, 2
 118:	0001c10b          	bn.lid         x0, 0(x3++)
 11c:	0002510b          	bn.sid         x0, 0(x4++)
 120:	00000073          	ecall

00000124 <_otbn_local_app_rsa4096_sel_sqr_or_sqrmul>:
 124:	003f007b          	loop           x30, 4
 128:	009ac00b          	bn.lid         x9, 0(x21)
 12c:	80b4620b          	bn.movr        x11, x8++
 130:	0031000b          	bn.sel         w0, w2, w3, c
 134:	000ad10b          	bn.sid         x0, 0(x21++)
 138:	00008067          	jalr	x0,0(x1)

0000013c <_otbn_local_app_rsa4096_modexp>:
 13c:	00400413          	addi	x8,x0,4
 140:	00300493          	addi	x9,x0,3
 144:	00400513          	addi	x10,x0,4
 148:	00200593          	addi	x11,x0,2
 14c:	ffff0f93          	addi	x31,x30,-1
 150:	00070993          	addi	x19,x14,0
 154:	00090a13          	addi	x20,x18,0
 158:	00070a93          	addi	x21,x14,0
 15c:	474000ef          	jal	x1,5d0 <_otbn_local_app_rsa4096_montmul>
 160:	001f007b          	loop           x30, 2
 164:	008ad10b          	bn.sid         x8, 0(x21++)
 168:	00140413          	addi	x8,x8,1
 16c:	0021112b          	bn.sub         w2, w2, w2
 170:	00080193          	addi	x3,x16,0
 174:	00010a93          	addi	x21,x2,0
 178:	002f007b          	loop           x30, 3
 17c:	00b1c10b          	bn.lid         x11, 0(x3++)
 180:	002fb12b          	bn.subb        w2, w31, w2
 184:	00bad10b          	bn.sid         x11, 0(x21++)
 188:	008f1c13          	slli	x24,x30,0x8
 18c:	013c007b          	loop           x24, 20
 190:	00010993          	addi	x19,x2,0
 194:	00010a13          	addi	x20,x2,0
 198:	00010a93          	addi	x21,x2,0
 19c:	434000ef          	jal	x1,5d0 <_otbn_local_app_rsa4096_montmul>
 1a0:	001f007b          	loop           x30, 2
 1a4:	008ad10b          	bn.sid         x8, 0(x21++)
 1a8:	00140413          	addi	x8,x8,1
 1ac:	00070993          	addi	x19,x14,0
 1b0:	00010a13          	addi	x20,x2,0
 1b4:	00010a93          	addi	x21,x2,0
 1b8:	418000ef          	jal	x1,5d0 <_otbn_local_app_rsa4096_montmul>
 1bc:	0021012b          	bn.add         w2, w2, w2
 1c0:	00078a13          	addi	x20,x15,0
 1c4:	002f007b          	loop           x30, 3
 1c8:	00ba400b          	bn.lid         x11, 0(x20)
 1cc:	0021212b          	bn.addc        w2, w2, w2
 1d0:	00ba510b          	bn.sid         x11, 0(x20++)
 1d4:	00010a93          	addi	x21,x2,0
 1d8:	f4dff0ef          	jal	x1,124 <_otbn_local_app_rsa4096_sel_sqr_or_sqrmul>
 1dc:	00000013          	addi	x0,x0,0
 1e0:	00010993          	addi	x19,x2,0
 1e4:	00010a93          	addi	x21,x2,0
 1e8:	100000ef          	jal	x1,2e8 <_otbn_local_app_rsa4096_montmul_mul1>
 1ec:	00008067          	jalr	x0,0(x1)

000001f0 <_otbn_local_app_rsa4096_modexp_65537>:
 1f0:	00400413          	addi	x8,x0,4
 1f4:	00300493          	addi	x9,x0,3
 1f8:	00400513          	addi	x10,x0,4
 1fc:	00200593          	addi	x11,x0,2
 200:	ffff0f93          	addi	x31,x30,-1
 204:	00070993          	addi	x19,x14,0
 208:	00090a13          	addi	x20,x18,0
 20c:	00070a93          	addi	x21,x14,0
 210:	3c0000ef          	jal	x1,5d0 <_otbn_local_app_rsa4096_montmul>
 214:	001f007b          	loop           x30, 2
 218:	008ad10b          	bn.sid         x8, 0(x21++)
 21c:	00140413          	addi	x8,x8,1
 220:	00010a93          	addi	x21,x2,0
 224:	0021112b          	bn.sub         w2, w2, w2
 228:	00080193          	addi	x3,x16,0
 22c:	002f007b          	loop           x30, 3
 230:	00b1c10b          	bn.lid         x11, 0(x3++)
 234:	002fb12b          	bn.subb        w2, w31, w2
 238:	00bad10b          	bn.sid         x11, 0(x21++)
 23c:	00010993          	addi	x19,x2,0
 240:	00010a13          	addi	x20,x2,0
 244:	38c000ef          	jal	x1,5d0 <_otbn_local_app_rsa4096_montmul>
 248:	00010a93          	addi	x21,x2,0
 24c:	001f007b          	loop           x30, 2
 250:	008ad10b          	bn.sid         x8, 0(x21++)
 254:	00140413          	addi	x8,x8,1
 258:	00070993          	addi	x19,x14,0
 25c:	00010a13          	addi	x20,x2,0
 260:	370000ef          	jal	x1,5d0 <_otbn_local_app_rsa4096_montmul>
 264:	00010a93          	addi	x21,x2,0
 268:	00400413          	addi	x8,x0,4
 26c:	001f007b          	loop           x30, 2
 270:	008ad10b          	bn.sid         x8, 0(x21++)
 274:	00140413          	addi	x8,x8,1
 278:	0070187b          	loopi          16, 8
 27c:	00010993          	addi	x19,x2,0
 280:	00010a13          	addi	x20,x2,0
 284:	34c000ef          	jal	x1,5d0 <_otbn_local_app_rsa4096_montmul>
 288:	00010a93          	addi	x21,x2,0
 28c:	001f007b          	loop           x30, 2
 290:	008ad10b          	bn.sid         x8, 0(x21++)
 294:	00140413          	addi	x8,x8,1
 298:	00000013          	addi	x0,x0,0
 29c:	00070993          	addi	x19,x14,0
 2a0:	00010a13          	addi	x20,x2,0
 2a4:	32c000ef          	jal	x1,5d0 <_otbn_local_app_rsa4096_montmul>
 2a8:	00010a93          	addi	x21,x2,0
 2ac:	00400413          	addi	x8,x0,4
 2b0:	001f007b          	loop           x30, 2
 2b4:	008ad10b          	bn.sid         x8, 0(x21++)
 2b8:	00140413          	addi	x8,x8,1
 2bc:	00010993          	addi	x19,x2,0
 2c0:	00010a93          	addi	x21,x2,0
 2c4:	024000ef          	jal	x1,2e8 <_otbn_local_app_rsa4096_montmul_mul1>
 2c8:	00008067          	jalr	x0,0(x1)

000002cc <_otbn_local_app_rsa4096_cond_sub_to_dmem>:
 2cc:	004f007b          	loop           x30, 5
 2d0:	0098410b          	bn.lid         x9, 0(x16++)
 2d4:	80b4620b          	bn.movr        x11, x8++
 2d8:	003131ab          	bn.subb        w3, w2, w3
 2dc:	8021810b          	bn.sel         w2, w3, w2, FG1.c
 2e0:	00bad10b          	bn.sid         x11, 0(x21++)
 2e4:	00008067          	jalr	x0,0(x1)

000002e8 <_otbn_local_app_rsa4096_montmul_mul1>:
 2e8:	0098c00b          	bn.lid         x9, 0(x17)
 2ec:	000fe10b          	bn.mov         w2, w31
 2f0:	000f007b          	loop           x30, 1
 2f4:	80a5e08b          	bn.movr        x10++, x11
 2f8:	0021617b          	bn.xor         w2, w2, w2
 2fc:	0011412b          	bn.addi        w2, w2, 1
 300:	00080313          	addi	x6,x16,0
 304:	00098393          	addi	x7,x19,0
 308:	003f007b          	loop           x30, 4
 30c:	00030813          	addi	x16,x6,0
 310:	00038993          	addi	x19,x7,0
 314:	210000ef          	jal	x1,524 <_otbn_local_app_rsa4096_mont_loop>
 318:	000fe10b          	bn.mov         w2, w31
 31c:	00030813          	addi	x16,x6,0
 320:	00038993          	addi	x19,x7,0
 324:	8021112b          	bn.sub         w2, w2, w2, FG1
 328:	002f007b          	loop           x30, 3
 32c:	0098410b          	bn.lid         x9, 0(x16++)
 330:	80b4620b          	bn.movr        x11, x8++
 334:	8021b00b          	bn.cmpb        w3, w2, FG1
 338:	00400413          	addi	x8,x0,4
 33c:	00400513          	addi	x10,x0,4
 340:	00030813          	addi	x16,x6,0
 344:	00038993          	addi	x19,x7,0
 348:	f85ff0ef          	jal	x1,2cc <_otbn_local_app_rsa4096_cond_sub_to_dmem>
 34c:	00030813          	addi	x16,x6,0
 350:	00038993          	addi	x19,x7,0
 354:	00008067          	jalr	x0,0(x1)

00000358 <_otbn_local_app_rsa4096_m0inv>:
 358:	0000607b          	bn.xor         w0, w0, w0
 35c:	0010402b          	bn.addi        w0, w0, 1
 360:	00006e8b          	bn.mov         w29, w0
 364:	00c4107b          	loopi          256, 13
 368:	01de103b          	bn.mulqacc.z   w28.0, w29.0, 0
 36c:	03de203b          	bn.mulqacc     w28.1, w29.0, 64
 370:	49de20bb          	bn.mulqacc.so  w1.l, w28.0, w29.1, 64
 374:	05de003b          	bn.mulqacc     w28.2, w29.0, 0
 378:	0bde003b          	bn.mulqacc     w28.1, w29.1, 0
 37c:	11de003b          	bn.mulqacc     w28.0, w29.2, 0
 380:	07de203b          	bn.mulqacc     w28.3, w29.0, 64
 384:	0dde203b          	bn.mulqacc     w28.2, w29.1, 64
 388:	13de203b          	bn.mulqacc     w28.1, w29.2, 64
 38c:	79de20bb          	bn.mulqacc.so  w1.u, w28.0, w29.3, 64
 390:	0000a0fb          	bn.and         w1, w1, w0
 394:	001ecefb          	bn.or          w29, w29, w1
 398:	0000002b          	bn.add         w0, w0, w0
 39c:	01df9eab          	bn.sub         w29, w31, w29
 3a0:	00008067          	jalr	x0,0(x1)

000003a4 <_otbn_local_app_rsa4096_double_and_reduce>:
 3a4:	01ff9fab          	bn.sub         w31, w31, w31
 3a8:	81ff9fab          	bn.sub         w31, w31, w31, FG1
 3ac:	00200113          	addi	x2,x0,2
 3b0:	00300193          	addi	x3,x0,3
 3b4:	00400513          	addi	x10,x0,4
 3b8:	00080593          	addi	x11,x16,0
 3bc:	004f007b          	loop           x30, 5
 3c0:	8035600b          	bn.movr        x3, x10
 3c4:	0031a1ab          	bn.addc        w3, w3, w3
 3c8:	0025c10b          	bn.lid         x2, 0(x11++)
 3cc:	8021b00b          	bn.cmpb        w3, w2, FG1
 3d0:	80a1e08b          	bn.movr        x10++, x3
 3d4:	01ffa12b          	bn.addc        w2, w31, w31
 3d8:	81ffa1ab          	bn.addc        w3, w31, w31, FG1
 3dc:	0031617b          	bn.xor         w2, w2, w3
 3e0:	c011412b          	bn.subi        w2, w2, 1, FG1
 3e4:	00400413          	addi	x8,x0,4
 3e8:	00080513          	addi	x10,x16,0
 3ec:	114000ef          	jal	x1,500 <_otbn_local_app_rsa4096_cond_sub_to_reg>
 3f0:	00050813          	addi	x16,x10,0
 3f4:	00008067          	jalr	x0,0(x1)

000003f8 <_otbn_local_app_rsa4096_compute_rr>:
 3f8:	01ff9fab          	bn.sub         w31, w31, w31
 3fc:	00080513          	addi	x10,x16,0
 400:	00400593          	addi	x11,x0,4
 404:	00300193          	addi	x3,x0,3
 408:	002f007b          	loop           x30, 3
 40c:	0035410b          	bn.lid         x3, 0(x10++)
 410:	003fb1ab          	bn.subb        w3, w31, w3
 414:	80b1e08b          	bn.movr        x11++, x3
 418:	003f1513          	slli	x10,x30,0x3
 41c:	0015007b          	loop           x10, 2
 420:	f85ff0ef          	jal	x1,3a4 <_otbn_local_app_rsa4096_double_and_reduce>
 424:	00000013          	addi	x0,x0,0
 428:	00400413          	addi	x8,x0,4
 42c:	00090a93          	addi	x21,x18,0
 430:	001f007b          	loop           x30, 2
 434:	008ad10b          	bn.sid         x8, 0(x21++)
 438:	00140413          	addi	x8,x8,1
 43c:	00300493          	addi	x9,x0,3
 440:	00400513          	addi	x10,x0,4
 444:	00200593          	addi	x11,x0,2
 448:	00400413          	addi	x8,x0,4
 44c:	008012fb          	loopi          5, 9
 450:	00090993          	addi	x19,x18,0
 454:	00090a13          	addi	x20,x18,0
 458:	178000ef          	jal	x1,5d0 <_otbn_local_app_rsa4096_montmul>
 45c:	00090113          	addi	x2,x18,0
 460:	00040193          	addi	x3,x8,0
 464:	001f007b          	loop           x30, 2
 468:	0031510b          	bn.sid         x3, 0(x2++)
 46c:	00118193          	addi	x3,x3,1
 470:	00000013          	addi	x0,x0,0
 474:	00008067          	jalr	x0,0(x1)

00000478 <_otbn_local_app_rsa4096_mul256_w30xw25>:
 478:	019f103b          	bn.mulqacc.z   w30.0, w25.0, 0
 47c:	039f203b          	bn.mulqacc     w30.1, w25.0, 64
 480:	499f2dbb          	bn.mulqacc.so  w27.l, w30.0, w25.1, 64
 484:	059f003b          	bn.mulqacc     w30.2, w25.0, 0
 488:	0b9f003b          	bn.mulqacc     w30.1, w25.1, 0
 48c:	119f003b          	bn.mulqacc     w30.0, w25.2, 0
 490:	079f203b          	bn.mulqacc     w30.3, w25.0, 64
 494:	0d9f203b          	bn.mulqacc     w30.2, w25.1, 64
 498:	139f203b          	bn.mulqacc     w30.1, w25.2, 64
 49c:	799f2dbb          	bn.mulqacc.so  w27.u, w30.0, w25.3, 64
 4a0:	0f9f003b          	bn.mulqacc     w30.3, w25.1, 0
 4a4:	159f003b          	bn.mulqacc     w30.2, w25.2, 0
 4a8:	1b9f003b          	bn.mulqacc     w30.1, w25.3, 0
 4ac:	179f203b          	bn.mulqacc     w30.3, w25.2, 64
 4b0:	5d9f2d3b          	bn.mulqacc.so  w26.l, w30.2, w25.3, 64
 4b4:	7f9f0d3b          	bn.mulqacc.so  w26.u, w30.3, w25.3, 0
 4b8:	00008067          	jalr	x0,0(x1)

000004bc <_otbn_local_app_rsa4096_mul256_w30xw2>:
 4bc:	002f103b          	bn.mulqacc.z   w30.0, w2.0, 0
 4c0:	022f203b          	bn.mulqacc     w30.1, w2.0, 64
 4c4:	482f2dbb          	bn.mulqacc.so  w27.l, w30.0, w2.1, 64
 4c8:	042f003b          	bn.mulqacc     w30.2, w2.0, 0
 4cc:	0a2f003b          	bn.mulqacc     w30.1, w2.1, 0
 4d0:	102f003b          	bn.mulqacc     w30.0, w2.2, 0
 4d4:	062f203b          	bn.mulqacc     w30.3, w2.0, 64
 4d8:	0c2f203b          	bn.mulqacc     w30.2, w2.1, 64
 4dc:	122f203b          	bn.mulqacc     w30.1, w2.2, 64
 4e0:	782f2dbb          	bn.mulqacc.so  w27.u, w30.0, w2.3, 64
 4e4:	0e2f003b          	bn.mulqacc     w30.3, w2.1, 0
 4e8:	142f003b          	bn.mulqacc     w30.2, w2.2, 0
 4ec:	1a2f003b          	bn.mulqacc     w30.1, w2.3, 0
 4f0:	162f203b          	bn.mulqacc     w30.3, w2.2, 64
 4f4:	5c2f2d3b          	bn.mulqacc.so  w26.l, w30.2, w2.3, 64
 4f8:	7e2f0d3b          	bn.mulqacc.so  w26.u, w30.3, w2.3, 0
 4fc:	00008067          	jalr	x0,0(x1)

00000500 <_otbn_local_app_rsa4096_cond_sub_to_reg>:
 500:	01e00613          	addi	x12,x0,30
 504:	01800693          	addi	x13,x0,24
 508:	004f007b          	loop           x30, 5
 50c:	00d8410b          	bn.lid         x13, 0(x16++)
 510:	80c4600b          	bn.movr        x12, x8
 514:	018f3eab          	bn.subb        w29, w30, w24
 518:	81ee8c0b          	bn.sel         w24, w29, w30, FG1.c
 51c:	8086e08b          	bn.movr        x8++, x13
 520:	00008067          	jalr	x0,0(x1)

00000524 <_otbn_local_app_rsa4096_mont_loop>:
 524:	00080b13          	addi	x22,x16,0
 528:	01e00613          	addi	x12,x0,30
 52c:	01800693          	addi	x13,x0,24
 530:	00400413          	addi	x8,x0,4
 534:	00400513          	addi	x10,x0,4
 538:	00c9c10b          	bn.lid         x12, 0(x19++)
 53c:	f81ff0ef          	jal	x1,4bc <_otbn_local_app_rsa4096_mul256_w30xw2>
 540:	80d4620b          	bn.movr        x13, x8++
 544:	018d8f2b          	bn.add         w30, w27, w24
 548:	01fd2eab          	bn.addc        w29, w26, w31
 54c:	0001ec8b          	bn.mov         w25, w3
 550:	f29ff0ef          	jal	x1,478 <_otbn_local_app_rsa4096_mul256_w30xw25>
 554:	000dec8b          	bn.mov         w25, w27
 558:	000d6e0b          	bn.mov         w28, w26
 55c:	000f6c0b          	bn.mov         w24, w30
 560:	00c8410b          	bn.lid         x12, 0(x16++)
 564:	f15ff0ef          	jal	x1,478 <_otbn_local_app_rsa4096_mul256_w30xw25>
 568:	018d8dab          	bn.add         w27, w27, w24
 56c:	01fd2e2b          	bn.addc        w28, w26, w31
 570:	00df807b          	loop           x31, 14
 574:	00c9c10b          	bn.lid         x12, 0(x19++)
 578:	f45ff0ef          	jal	x1,4bc <_otbn_local_app_rsa4096_mul256_w30xw2>
 57c:	80d4620b          	bn.movr        x13, x8++
 580:	018d8dab          	bn.add         w27, w27, w24
 584:	01fd2d2b          	bn.addc        w26, w26, w31
 588:	01dd8c2b          	bn.add         w24, w27, w29
 58c:	01fd2eab          	bn.addc        w29, w26, w31
 590:	00c8410b          	bn.lid         x12, 0(x16++)
 594:	ee5ff0ef          	jal	x1,478 <_otbn_local_app_rsa4096_mul256_w30xw25>
 598:	018d8dab          	bn.add         w27, w27, w24
 59c:	01fd2d2b          	bn.addc        w26, w26, w31
 5a0:	81cd8c2b          	bn.add         w24, w27, w28, FG1
 5a4:	80a6e08b          	bn.movr        x10++, x13
 5a8:	81fd2e2b          	bn.addc        w28, w26, w31, FG1
 5ac:	81ceac2b          	bn.addc        w24, w29, w28, FG1
 5b0:	80a6e08b          	bn.movr        x10++, x13
 5b4:	000b0813          	addi	x16,x22,0
 5b8:	00400413          	addi	x8,x0,4
 5bc:	00400513          	addi	x10,x0,4
 5c0:	f41ff0ef          	jal	x1,500 <_otbn_local_app_rsa4096_cond_sub_to_reg>
 5c4:	000b0813          	addi	x16,x22,0
 5c8:	00400413          	addi	x8,x0,4
 5cc:	00008067          	jalr	x0,0(x1)

000005d0 <_otbn_local_app_rsa4096_montmul>:
 5d0:	0098c00b          	bn.lid         x9, 0(x17)
 5d4:	000fe10b          	bn.mov         w2, w31
 5d8:	000f007b          	loop           x30, 1
 5dc:	80a5e08b          	bn.movr        x10++, x11
 5e0:	007f007b          	loop           x30, 8
 5e4:	00ba410b          	bn.lid         x11, 0(x20++)
 5e8:	000a0293          	addi	x5,x20,0
 5ec:	00080313          	addi	x6,x16,0
 5f0:	00098393          	addi	x7,x19,0
 5f4:	f31ff0ef          	jal	x1,524 <_otbn_local_app_rsa4096_mont_loop>
 5f8:	00028a13          	addi	x20,x5,0
 5fc:	00030813          	addi	x16,x6,0
 600:	00038993          	addi	x19,x7,0
 604:	00400413          	addi	x8,x0,4
 608:	00400513          	addi	x10,x0,4
 60c:	00200593          	addi	x11,x0,2
 610:	00008067          	jalr	x0,0(x1)

00000614 <_otbn_local_app_rsa4096_modload>:
 614:	01c00413          	addi	x8,x0,28
 618:	0088400b          	bn.lid         x8, 0(x16)
 61c:	00100113          	addi	x2,x0,1
 620:	402f0fb3          	sub	x31,x30,x2
 624:	d35ff0ef          	jal	x1,358 <_otbn_local_app_rsa4096_m0inv>
 628:	01d00493          	addi	x9,x0,29
 62c:	0098d00b          	bn.sid         x9, 0(x17)
 630:	dc9ff0ef          	jal	x1,3f8 <_otbn_local_app_rsa4096_compute_rr>
 634:	00008067          	jalr	x0,0(x1)

