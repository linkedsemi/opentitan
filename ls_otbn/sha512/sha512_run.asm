tool_env_var = %s RV32_TOOL_OBJDUMP
configured_tool_path = %s RV32_TOOL_OBJDUMP
objdump = %s /home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump
In archive ls_otbn/sha512/sha512_run.rv32embed.a:
rw-r--r-- 0/0  10832 Jan  1 08:00 1970 sha512_run.rv32embed.o
architecture: riscv:rv32, flags 0x00000110:
HAS_SYMS, D_PAGED
start address 0x00000000

Program Header:
    LOAD off    0x00001000 vaddr 0x00000000 paddr 0x00004000 align 2**12
         filesz 0x00000640 memsz 0x00000640 flags r-x
    LOAD off    0x00002000 vaddr 0x00000000 paddr 0x00008000 align 2**12
         filesz 0x00000380 memsz 0x00000380 flags rw-
Sections:
Idx Name          Size      VMA       LMA       File off  Algn
  0 .rodata.otbn.text 00000640  00000000  00004000  00001000  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  1 .rodata.otbn.data 00000380  00000000  00008000  00002000  2**5
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
SYMBOL TABLE:
00000000 l    d  .rodata.otbn.text	00000000 .rodata.otbn.text
00000000 l    d  .rodata.otbn.data	00000000 .rodata.otbn.data
00000000 l    df *ABS*	00000000 _otbn_local_app_sha512_run_ls_otbn/sha512/run_sha512.s
00000000 l       .rodata.otbn.text	00000000 _otbn_local_app_sha512_run_main
00000000 l    df *ABS*	00000000 _otbn_local_app_sha512_run_ls_otbn/sha512/sha512.s
00000100 l       .rodata.otbn.data	00000000 _otbn_local_app_sha512_run_K
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_sha512_run__dmem_data_start
00000640 g       .rodata.otbn.text	00000000 _otbn_local_app_sha512_run__imem_end
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_sha512_run__imem_start
00000030 g       .rodata.otbn.text	00000000 _otbn_local_app_sha512_run_sha512
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_sha512_run_state
00000380 g       .rodata.otbn.data	00000000 _otbn_local_app_sha512_run__dmem_data_end
00000380 g       *ABS*	00000000 _otbn_local_app_sha512_run__dmem_bss_offset
00000000 g       *ABS*	00000000 _otbn_remote_app_sha512_run__dmem_data_start
00000640 g       *ABS*	00000000 _otbn_remote_app_sha512_run__imem_end
00000bbc g       *ABS*	00000000 _otbn_remote_app_sha512_run_dptr_state
00000000 g       *ABS*	00000000 _otbn_remote_app_sha512_run__imem_start
00000380 g       *ABS*	00000000 _otbn_remote_app_sha512_run_n_chunks
00000bc0 g       *ABS*	00000000 _otbn_remote_app_sha512_run_dptr_msg
000003a0 g       *ABS*	00000000 _otbn_remote_app_sha512_run_msg
00000030 g       *ABS*	00000000 _otbn_remote_app_sha512_run_sha512
00000000 g       *ABS*	00000000 _otbn_remote_app_sha512_run_state
00000380 g       *ABS*	00000000 _otbn_remote_app_sha512_run__dmem_bss_start
00000380 g       *ABS*	00000000 _otbn_remote_app_sha512_run__dmem_data_end
00000bc4 g       *ABS*	00000000 _otbn_remote_app_sha512_run__dmem_bss_end
00000380 g       *ABS*	00000000 _otbn_remote_app_sha512_run__dmem_bss_offset
4b9de2e3 g       *ABS*	00000000 _otbn_remote_app_sha512_run__checksum


Contents of section .rodata.otbn.text:
 0000 37010000 13010100 b7110000 9381c1bb  7...............
 0010 23a02100 37010000 1301013a b7110000  #.!.7......:....
 0020 938101bc 23a02100 ef008000 73000000  ....#.!.....s...
 0030 fbefff01 370a0000 130a0a38 032a0a00  ....7......8.*..
 0040 b7180000 9388c8bb 83a80800 37170000  ............7...
 0050 130707bc 03270700 1305a000 9305b000  .....'..........
 0060 93096001 b7160000 938606c0 37080000  ..`.........7...
 0070 13080810 7b000a17 13860600 13013001  ....{.........0.
 0080 7b122000 0b412700 0b512600 13011100  {. ..A'..Q&.....
 0090 7b189004 7bb9f981 fbb83f41 fbf72801  {...{.....?A..(.
 00a0 7bb82809 fbe70701 7bf82f07 fbe70701  {.(.....{./.....
 00b0 ab8bf970 ab8b5b51 7b39fbc1 fbb86f81  ...p..[Q{9....o.
 00c0 fbf72813 7bf8283d fbe70701 7bb82f07  ..(.{.(=....{./.
 00d0 fbe70701 ab8bfb70 7bb9f9c1 fbb83f81  .......p{.....?.
 00e0 fbf72801 7bb82809 fbe70701 7bf82f07  ..(.{.(.....{./.
 00f0 fbe70701 2b8c3f51 2b0cfc70 2b0c5c61  ....+.?Q+..p+.\a
 0100 fbb86fc1 fbf76813 7bf8683d fbe70701  ..o...h.{.h=....
 0110 7bb86f07 fbe70701 2b0cfc70 fbb83fc1  {.o.....+..p..?.
 0120 fbf73801 7bb83809 fbe70701 7bf83f07  ..8.{.8.....{.?.
 0130 fbe70701 ab8c3f61 ab8cfc70 ab8c5c71  ......?a...p..\q
 0140 7bb9fb41 fbf72b13 7bf82b3d fbe70701  {..A..+.{.+=....
 0150 7bb82f07 fbe70701 ab8cfc70 7b39fa41  {./........p{9.A
 0160 fb772a01 7b382a09 fbe70701 7bf82f07  .w*.{8*.....{./.
 0170 fbe70701 2b8d3f71 2b0dfd70 2b0d6d01  ....+.?q+..p+.m.
 0180 7b39fc41 fb772c13 7b782c3d fbe70701  {9.A.w,.{x,=....
 0190 7bb82f07 fbe70701 2b0dfd70 8b690a00  {./.....+..p.i..
 01a0 0bea0a00 8b6a0b00 7bbb6b41 7b3b6c41  .....j..{.kA{;lA
 01b0 7bbb6c41 7b3b6d41 0b513601 13010000  {.lA{;mA.Q6.....
 01c0 8bc02800 8bc02802 8bc02804 8bc02806  ..(...(...(...(.
 01d0 8bc02808 8bc0280a 8bc0280c 8bc0280e  ..(...(...(...(.
 01e0 13860600 93070800 7b15c00f 0bc1a700  ........{.......
 01f0 0b41b600 7b3bf041 fb37601d fb3a6023  .A..{;.A.7`..:`#
 0200 fbe75701 fb7a6027 fbe75701 7b281000  ..W..z`'..W.{(..
 0210 fb2a2000 7b685801 fbaa2000 7b685801  .* .{hX... .{hX.
 0220 fbb8ffc0 ab880801 7b3bf241 7b39620f  ........{;.A{9b.
 0230 fb3a6213 7b695901 fb796229 7b693901  .:b.{iY..yb){i9.
 0240 fb295200 fb5a4000 fbaa6a00 fbe95901  .)R..Z@...j...Y.
 0250 7bba2fc1 2b0a7a00 2b0aaa00 ab8a3501  {./.+.z.+.....5.
 0260 2b0a5a01 ab814101 ab031a01 7bbbf341  +.Z...A.....{..A
 0270 fbb7631d fbba6323 fbe75701 fbfa6327  ..c...c#..W...c'
 0280 fbe75701 7ba80300 fbaa1300 7b685801  ..W.{.......{hX.
 0290 fb2a1000 7b685801 fbb8ffc0 ab880801  .*..{hX.........
 02a0 7bbbf141 7bb9610f fbba6113 7b695901  {..A{.a...a.{iY.
 02b0 fbf96129 7b693901 fba94100 fb5a3000  ..a){i9...A..Z0.
 02c0 fbaa5a00 fbe95901 7bba2fc1 2b0a6a00  ..Z...Y.{./.+.j.
 02d0 2b0aaa50 fbbabf40 ab8a3a01 2b0a5a01  +..P...@..:.+.Z.
 02e0 2b014101 2b031a01 7b3bf341 fb37631d  +.A.+...{;.A.7c.
 02f0 fb3a6323 fbe75701 fb7a6327 fbe75701  .:c#..W..zc'..W.
 0300 7b287300 fb2a0300 7b685801 fbaa0300  {(s..*..{hX.....
 0310 7b685801 fbb8ffc0 ab880801 7b3bf141  {hX.........{;.A
 0320 7b39610f fb3a6113 7b695901 fb796129  {9a..:a.{iY..ya)
 0330 7b693901 fb293100 fb5a2000 fbaa4a00  {i9..)1..Z ...J.
 0340 fbe95901 7bba2fc1 2b0a5a00 2b0aaa60  ..Y.{./.+.Z.+..`
 0350 fbbabf80 ab8a3a01 2b0a5a01 ab804001  ......:.+.Z...@.
 0360 ab021a01 7bbbf241 fbb7621d fbba6223  ....{..A..b...b#
 0370 fbe75701 fbfa6227 fbe75701 7ba86200  ..W...b'..W.{.b.
 0380 fbaa7200 7b685801 fb2a7300 7b685801  ..r.{hX..*s.{hX.
 0390 fbb8ffc0 ab880801 7bbbf041 7bb9600f  ........{..A{.`.
 03a0 fbba6013 7b695901 fbf96029 7b693901  ..`.{iY...`){i9.
 03b0 fba92000 fb5a1000 fbaa3a00 fbe95901  .. ..Z....:...Y.
 03c0 7bba2fc1 2b0a4a00 2b0aaa70 fbbabfc0  {./.+.J.+..p....
 03d0 ab8a3a01 2b0a5a01 2b004001 2b021a01  ..:.+.Z.+.@.+...
 03e0 0bc1a700 0b41b600 7b3bf241 fb37621d  .....A..{;.A.7b.
 03f0 fb3a6223 fbe75701 fb7a6227 fbe75701  .:b#..W..zb'..W.
 0400 7b285200 fb2a6200 7b685801 fbaa6200  {(R..*b.{hX...b.
 0410 7b685801 fbb8ffc0 ab880801 7b3bf041  {hX.........{;.A
 0420 7b39600f fb3a6013 7b695901 fb796029  {9`..:`.{iY..y`)
 0430 7b693901 fb291000 fb5a0000 fbaa2a00  {i9..)...Z....*.
 0440 fbe95901 7bba2fc1 2b0a3a00 2b0aaa40  ..Y.{./.+.:.+..@
 0450 fbbabf00 ab8a3a01 2b0a5a01 ab834301  ......:.+.Z...C.
 0460 ab011a01 7bbbf141 fbb7611d fbba6123  ....{..A..a...a#
 0470 fbe75701 fbfa6127 fbe75701 7ba84100  ..W...a'..W.{.A.
 0480 fbaa5100 7b685801 fb2a5200 7b685801  ..Q.{hX..*R.{hX.
 0490 fbb8ffc0 ab880801 7bbbf341 7bb9630f  ........{..A{.c.
 04a0 fbba6313 7b695901 fbf96329 7b693901  ..c.{iY...c){i9.
 04b0 fba90300 fb5a7000 fbaa1a00 fbe95901  .....Zp.......Y.
 04c0 7bba2fc1 2b0a2a00 2b0aaa50 fbbabf40  {./.+.*.+..P...@
 04d0 ab8a3a01 2b0a5a01 2b034301 2b011a01  ..:.+.Z.+.C.+...
 04e0 7b3bf141 fb37611d fb3a6123 fbe75701  {;.A.7a..:a#..W.
 04f0 fb7a6127 fbe75701 7b283100 fb2a4100  .za'..W.{(1..*A.
 0500 7b685801 fbaa4100 7b685801 fbb8ffc0  {hX...A.{hX.....
 0510 ab880801 7b3bf341 7b39630f fb3a6313  ....{;.A{9c..:c.
 0520 7b695901 fb796329 7b693901 fb297300  {iY..yc){i9..)s.
 0530 fb5a6000 fbaa0a00 fbe95901 7bba2fc1  .Z`.......Y.{./.
 0540 2b0a1a00 2b0aaa60 fbbabf80 ab8a3a01  +...+..`......:.
 0550 2b0a5a01 ab824201 ab001a01 7bbbf041  +.Z...B.....{..A
 0560 fbb7601d fbba6023 fbe75701 fbfa6027  ..`...`#..W...`'
 0570 fbe75701 7ba82000 fbaa3000 7b685801  ..W.{. ...0.{hX.
 0580 fb2a3100 7b685801 fbb8ffc0 ab880801  .*1.{hX.........
 0590 7bbbf241 7bb9620f fbba6213 7b695901  {..A{.b...b.{iY.
 05a0 fbf96229 7b693901 fba96200 fb5a5000  ..b){i9...b..ZP.
 05b0 fbaa7a00 fbe95901 7bba2fc1 2b0a0a00  ..z...Y.{./.+...
 05c0 2b0aaa70 fbbabfc0 ab8a3a01 2b0a5a01  +..p......:.+.Z.
 05d0 2b024201 2b001a01 1301f000 0bc02800  +.B.+.........(.
 05e0 ab07f000 0bd02800 0bc02802 ab87f000  ......(...(.....
 05f0 0bd02802 0bc02804 ab07f100 0bd02804  ..(...(.......(.
 0600 0bc02806 ab87f100 0bd02806 0bc02808  ..(.......(...(.
 0610 ab07f200 0bd02808 0bc0280a ab87f200  ......(...(.....
 0620 0bd0280a 0bc0280c ab07f300 0bd0280c  ..(...(.......(.
 0630 0bc0280e ab87f300 0bd0280e 67800000  ..(.......(.g...
Contents of section .rodata.otbn.data:
 0000 08c9bcf3 67e6096a 00000000 00000000  ....g..j........
 0010 00000000 00000000 00000000 00000000  ................
 0020 3ba7ca84 85ae67bb 00000000 00000000  ;.....g.........
 0030 00000000 00000000 00000000 00000000  ................
 0040 2bf894fe 72f36e3c 00000000 00000000  +...r.n<........
 0050 00000000 00000000 00000000 00000000  ................
 0060 f1361d5f 3af54fa5 00000000 00000000  .6._:.O.........
 0070 00000000 00000000 00000000 00000000  ................
 0080 d182e6ad 7f520e51 00000000 00000000  .....R.Q........
 0090 00000000 00000000 00000000 00000000  ................
 00a0 1f6c3e2b 8c68059b 00000000 00000000  .l>+.h..........
 00b0 00000000 00000000 00000000 00000000  ................
 00c0 6bbd41fb abd9831f 00000000 00000000  k.A.............
 00d0 00000000 00000000 00000000 00000000  ................
 00e0 79217e13 19cde05b 00000000 00000000  y!~....[........
 00f0 00000000 00000000 00000000 00000000  ................
 0100 22ae28d7 982f8a42 cd65ef23 91443771  ".(../.B.e.#.D7q
 0110 2f3b4dec cffbc0b5 bcdb8981 a5dbb5e9  /;M.............
 0120 38b548f3 5bc25639 19d005b6 f111f159  8.H.[.V9.......Y
 0130 9b4f19af a4823f92 18816dda d55e1cab  .O....?...m..^..
 0140 420203a3 98aa07d8 be6f7045 015b8312  B........opE.[..
 0150 8cb2e44e be853124 e2b4ffd5 c37d0c55  ...N..1$.....}.U
 0160 6f897bf2 745dbe72 b196163b feb1de80  o.{.t].r...;....
 0170 3512c725 a706dc9b 942669cf 74f19bc1  5..%.....&i.t...
 0180 d24af19e c1699be4 e3254f38 8647beef  .J...i...%O8.G..
 0190 b5d58c8b c69dc10f 659cac77 cca10c24  ........e..w...$
 01a0 75022b59 6f2ce92d 83e4a66e aa84744a  u.+Yo,.-...n..tJ
 01b0 d4fb41bd dca9b05c b5531183 da88f976  ..A....\.S.....v
 01c0 abdf66ee 52513e98 1032b42d 6dc631a8  ..f.RQ>..2.-m.1.
 01d0 3f21fb98 c82703b0 e40eefbe c77f59bf  ?!...'........Y.
 01e0 c28fa83d f30be0c6 25a70a93 4791a7d5  ...=....%...G...
 01f0 6f8203e0 5163ca06 706e0e0a 67292914  o...Qc..pn..g)).
 0200 fc2fd246 850ab727 26c9265c 38211b2e  ./.F...'&.&\8!..
 0210 ed2ac45a fc6d2c4d dfb3959d 130d3853  .*.Z.m,M......8S
 0220 de63af8b 54730a65 a8b2773c bb0a6a76  .c..Ts.e..w<..jv
 0230 e6aeed47 2ec9c281 3b358214 852c7292  ...G....;5...,r.
 0240 6403f14c a1e8bfa2 013042bc 4b661aa8  d..L.....0B.Kf..
 0250 9197f8d0 708b4bc2 30be5406 a3516cc7  ....p.K.0.T..Ql.
 0260 1852efd6 19e892d1 10a96555 240699d6  .R........eU$...
 0270 2a207157 85350ef4 b8d1bb32 70a06a10  * qW.5.....2p.j.
 0280 c8d0d2b8 16c1a419 53ab4151 086c371e  ........S.AQ.l7.
 0290 99eb8edf 4c774827 a8489be1 b5bcb034  ....LwH'.H.....4
 02a0 635ac9c5 b30c1c39 cb8a41e3 4aaad84e  cZ.....9..A.J..N
 02b0 73e36377 4fca9c5b a3b8b2d6 f36f2e68  s.cwO..[.....o.h
 02c0 fcb2ef5d ee828f74 602f1743 6f63a578  ...]...t`/.Coc.x
 02d0 72abf0a1 1478c884 ec39641a 0802c78c  r....x...9d.....
 02e0 281e6323 faffbe90 e9bd82de eb6c50a4  (.c#.........lP.
 02f0 1579c6b2 f7a3f9be 2b5372e3 f27871c6  .y......+Sr..xq.
 0300 9c6126ea ce3e27ca 07c2c021 c7b886d1  .a&..>'....!....
 0310 1eebe0cd d67ddaea 78d16eee 7f4f7df5  .....}..x.n..O}.
 0320 ba6f1772 aa67f006 a698c8a2 c57d630a  .o.r.g.......}c.
 0330 ae0df9be 04983f11 1b471c13 350b711b  ......?..G..5.q.
 0340 847d0423 f577db28 9324c740 7babca32  .}.#.w.(.$.@{..2
 0350 bcbec915 0abe9e3c 4c0d109c c4671d43  .......<L....g.C
 0360 b6423ecb bed4c54c 2a7e65fc 9c297f59  .B>....L*~e..).Y
 0370 ecfad63a ab6fcb5f 1758474a 8c19446c  ...:.o._.XGJ..Dl

Disassembly of section .rodata.otbn.text:

00000000 <_otbn_local_app_sha512_run__imem_start>:
   0:	00000137          	lui	x2,0x0
   4:	00010113          	addi	x2,x2,0 # 0 <_otbn_local_app_sha512_run__imem_start>
   8:	000011b7          	lui	x3,0x1
   c:	bbc18193          	addi	x3,x3,-1092 # bbc <_otbn_remote_app_sha512_run_dptr_state>
  10:	0021a023          	sw	x2,0(x3)
  14:	00000137          	lui	x2,0x0
  18:	3a010113          	addi	x2,x2,928 # 3a0 <_otbn_remote_app_sha512_run_msg>
  1c:	000011b7          	lui	x3,0x1
  20:	bc018193          	addi	x3,x3,-1088 # bc0 <_otbn_remote_app_sha512_run_dptr_msg>
  24:	0021a023          	sw	x2,0(x3)
  28:	008000ef          	jal	x1,30 <_otbn_local_app_sha512_run_sha512>
  2c:	00000073          	ecall

00000030 <_otbn_local_app_sha512_run_sha512>:
  30:	01ffeffb          	bn.xor         w31, w31, w31
  34:	00000a37          	lui	x20,0x0
  38:	380a0a13          	addi	x20,x20,896 # 380 <_otbn_local_app_sha512_run__dmem_bss_offset>
  3c:	000a2a03          	lw	x20,0(x20)
  40:	000018b7          	lui	x17,0x1
  44:	bbc88893          	addi	x17,x17,-1092 # bbc <_otbn_remote_app_sha512_run_dptr_state>
  48:	0008a883          	lw	x17,0(x17)
  4c:	00001737          	lui	x14,0x1
  50:	bc070713          	addi	x14,x14,-1088 # bc0 <_otbn_remote_app_sha512_run_dptr_msg>
  54:	00072703          	lw	x14,0(x14)
  58:	00a00513          	addi	x10,x0,10
  5c:	00b00593          	addi	x11,x0,11
  60:	01600993          	addi	x19,x0,22
  64:	000016b7          	lui	x13,0x1
  68:	c0068693          	addi	x13,x13,-1024 # c00 <_otbn_remote_app_sha512_run__dmem_bss_end+0x3c>
  6c:	00000837          	lui	x16,0x0
  70:	10080813          	addi	x16,x16,256 # 100 <_otbn_local_app_sha512_run_K>
  74:	170a007b          	loop           x20, 369
  78:	00068613          	addi	x12,x13,0
  7c:	01300113          	addi	x2,x0,19
  80:	0020127b          	loopi          4, 3
  84:	0027410b          	bn.lid         x2, 0(x14++)
  88:	0026510b          	bn.sid         x2, 0(x12++)
  8c:	00110113          	addi	x2,x2,1
  90:	0490187b          	loopi          16, 74
  94:	81f9b97b          	bn.rshi        w18, w19, w31 >> 128
  98:	413fb8fb          	bn.rshi        w17, w31, w19 >> 64
  9c:	0128f7fb          	bn.rshi        w15, w17, w18 >> 1
  a0:	0928b87b          	bn.rshi        w16, w17, w18 >> 8
  a4:	0107e7fb          	bn.xor         w15, w15, w16
  a8:	072ff87b          	bn.rshi        w16, w31, w18 >> 7
  ac:	0107e7fb          	bn.xor         w15, w15, w16
  b0:	70f98bab          	bn.add         w23, w19, w15 >> 192
  b4:	515b8bab          	bn.add         w23, w23, w21 >> 64
  b8:	c1fb397b          	bn.rshi        w18, w22, w31 >> 192
  bc:	816fb8fb          	bn.rshi        w17, w31, w22 >> 128
  c0:	1328f7fb          	bn.rshi        w15, w17, w18 >> 19
  c4:	3d28f87b          	bn.rshi        w16, w17, w18 >> 61
  c8:	0107e7fb          	bn.xor         w15, w15, w16
  cc:	072fb87b          	bn.rshi        w16, w31, w18 >> 6
  d0:	0107e7fb          	bn.xor         w15, w15, w16
  d4:	70fb8bab          	bn.add         w23, w23, w15 >> 192
  d8:	c1f9b97b          	bn.rshi        w18, w19, w31 >> 192
  dc:	813fb8fb          	bn.rshi        w17, w31, w19 >> 128
  e0:	0128f7fb          	bn.rshi        w15, w17, w18 >> 1
  e4:	0928b87b          	bn.rshi        w16, w17, w18 >> 8
  e8:	0107e7fb          	bn.xor         w15, w15, w16
  ec:	072ff87b          	bn.rshi        w16, w31, w18 >> 7
  f0:	0107e7fb          	bn.xor         w15, w15, w16
  f4:	513f8c2b          	bn.add         w24, w31, w19 >> 64
  f8:	70fc0c2b          	bn.add         w24, w24, w15 >> 192
  fc:	615c0c2b          	bn.add         w24, w24, w21 >> 128
 100:	c16fb8fb          	bn.rshi        w17, w31, w22 >> 192
 104:	1368f7fb          	bn.rshi        w15, w17, w22 >> 19
 108:	3d68f87b          	bn.rshi        w16, w17, w22 >> 61
 10c:	0107e7fb          	bn.xor         w15, w15, w16
 110:	076fb87b          	bn.rshi        w16, w31, w22 >> 6
 114:	0107e7fb          	bn.xor         w15, w15, w16
 118:	70fc0c2b          	bn.add         w24, w24, w15 >> 192
 11c:	c13fb8fb          	bn.rshi        w17, w31, w19 >> 192
 120:	0138f7fb          	bn.rshi        w15, w17, w19 >> 1
 124:	0938b87b          	bn.rshi        w16, w17, w19 >> 8
 128:	0107e7fb          	bn.xor         w15, w15, w16
 12c:	073ff87b          	bn.rshi        w16, w31, w19 >> 7
 130:	0107e7fb          	bn.xor         w15, w15, w16
 134:	613f8cab          	bn.add         w25, w31, w19 >> 128
 138:	70fc8cab          	bn.add         w25, w25, w15 >> 192
 13c:	715c8cab          	bn.add         w25, w25, w21 >> 192
 140:	41fbb97b          	bn.rshi        w18, w23, w31 >> 64
 144:	132bf7fb          	bn.rshi        w15, w23, w18 >> 19
 148:	3d2bf87b          	bn.rshi        w16, w23, w18 >> 61
 14c:	0107e7fb          	bn.xor         w15, w15, w16
 150:	072fb87b          	bn.rshi        w16, w31, w18 >> 6
 154:	0107e7fb          	bn.xor         w15, w15, w16
 158:	70fc8cab          	bn.add         w25, w25, w15 >> 192
 15c:	41fa397b          	bn.rshi        w18, w20, w31 >> 64
 160:	012a77fb          	bn.rshi        w15, w20, w18 >> 1
 164:	092a387b          	bn.rshi        w16, w20, w18 >> 8
 168:	0107e7fb          	bn.xor         w15, w15, w16
 16c:	072ff87b          	bn.rshi        w16, w31, w18 >> 7
 170:	0107e7fb          	bn.xor         w15, w15, w16
 174:	713f8d2b          	bn.add         w26, w31, w19 >> 192
 178:	70fd0d2b          	bn.add         w26, w26, w15 >> 192
 17c:	016d0d2b          	bn.add         w26, w26, w22
 180:	41fc397b          	bn.rshi        w18, w24, w31 >> 64
 184:	132c77fb          	bn.rshi        w15, w24, w18 >> 19
 188:	3d2c787b          	bn.rshi        w16, w24, w18 >> 61
 18c:	0107e7fb          	bn.xor         w15, w15, w16
 190:	072fb87b          	bn.rshi        w16, w31, w18 >> 6
 194:	0107e7fb          	bn.xor         w15, w15, w16
 198:	70fd0d2b          	bn.add         w26, w26, w15 >> 192
 19c:	000a698b          	bn.mov         w19, w20
 1a0:	000aea0b          	bn.mov         w20, w21
 1a4:	000b6a8b          	bn.mov         w21, w22
 1a8:	416bbb7b          	bn.rshi        w22, w23, w22 >> 64
 1ac:	416c3b7b          	bn.rshi        w22, w24, w22 >> 64
 1b0:	416cbb7b          	bn.rshi        w22, w25, w22 >> 64
 1b4:	416d3b7b          	bn.rshi        w22, w26, w22 >> 64
 1b8:	0136510b          	bn.sid         x19, 0(x12++)
 1bc:	00000113          	addi	x2,x0,0
 1c0:	0028c08b          	bn.lid         x2++, 0(x17)
 1c4:	0228c08b          	bn.lid         x2++, 32(x17)
 1c8:	0428c08b          	bn.lid         x2++, 64(x17)
 1cc:	0628c08b          	bn.lid         x2++, 96(x17)
 1d0:	0828c08b          	bn.lid         x2++, 128(x17)
 1d4:	0a28c08b          	bn.lid         x2++, 160(x17)
 1d8:	0c28c08b          	bn.lid         x2++, 192(x17)
 1dc:	0e28c08b          	bn.lid         x2++, 224(x17)
 1e0:	00068613          	addi	x12,x13,0
 1e4:	00080793          	addi	x15,x16,0
 1e8:	0fc0157b          	loopi          10, 253
 1ec:	00a7c10b          	bn.lid         x10, 0(x15++)
 1f0:	00b6410b          	bn.lid         x11, 0(x12++)
 1f4:	41f03b7b          	bn.rshi        w22, w0, w31 >> 64
 1f8:	1d6037fb          	bn.rshi        w15, w0, w22 >> 28
 1fc:	23603afb          	bn.rshi        w21, w0, w22 >> 34
 200:	0157e7fb          	bn.xor         w15, w15, w21
 204:	27607afb          	bn.rshi        w21, w0, w22 >> 39
 208:	0157e7fb          	bn.xor         w15, w15, w21
 20c:	0010287b          	bn.and         w16, w0, w1
 210:	00202afb          	bn.and         w21, w0, w2
 214:	0158687b          	bn.xor         w16, w16, w21
 218:	0020aafb          	bn.and         w21, w1, w2
 21c:	0158687b          	bn.xor         w16, w16, w21
 220:	c0ffb8fb          	bn.rshi        w17, w31, w15 >> 192
 224:	010888ab          	bn.add         w17, w17, w16
 228:	41f23b7b          	bn.rshi        w22, w4, w31 >> 64
 22c:	0f62397b          	bn.rshi        w18, w4, w22 >> 14
 230:	13623afb          	bn.rshi        w21, w4, w22 >> 18
 234:	0159697b          	bn.xor         w18, w18, w21
 238:	296279fb          	bn.rshi        w19, w4, w22 >> 41
 23c:	0139697b          	bn.xor         w18, w18, w19
 240:	005229fb          	bn.and         w19, w4, w5
 244:	00405afb          	bn.not         w21, w4
 248:	006aaafb          	bn.and         w21, w21, w6
 24c:	0159e9fb          	bn.xor         w19, w19, w21
 250:	c12fba7b          	bn.rshi        w20, w31, w18 >> 192
 254:	007a0a2b          	bn.add         w20, w20, w7
 258:	00aa0a2b          	bn.add         w20, w20, w10
 25c:	01358aab          	bn.add         w21, w11, w19
 260:	015a0a2b          	bn.add         w20, w20, w21
 264:	014181ab          	bn.add         w3, w3, w20
 268:	011a03ab          	bn.add         w7, w20, w17
 26c:	41f3bb7b          	bn.rshi        w22, w7, w31 >> 64
 270:	1d63b7fb          	bn.rshi        w15, w7, w22 >> 28
 274:	2363bafb          	bn.rshi        w21, w7, w22 >> 34
 278:	0157e7fb          	bn.xor         w15, w15, w21
 27c:	2763fafb          	bn.rshi        w21, w7, w22 >> 39
 280:	0157e7fb          	bn.xor         w15, w15, w21
 284:	0003a87b          	bn.and         w16, w7, w0
 288:	0013aafb          	bn.and         w21, w7, w1
 28c:	0158687b          	bn.xor         w16, w16, w21
 290:	00102afb          	bn.and         w21, w0, w1
 294:	0158687b          	bn.xor         w16, w16, w21
 298:	c0ffb8fb          	bn.rshi        w17, w31, w15 >> 192
 29c:	010888ab          	bn.add         w17, w17, w16
 2a0:	41f1bb7b          	bn.rshi        w22, w3, w31 >> 64
 2a4:	0f61b97b          	bn.rshi        w18, w3, w22 >> 14
 2a8:	1361bafb          	bn.rshi        w21, w3, w22 >> 18
 2ac:	0159697b          	bn.xor         w18, w18, w21
 2b0:	2961f9fb          	bn.rshi        w19, w3, w22 >> 41
 2b4:	0139697b          	bn.xor         w18, w18, w19
 2b8:	0041a9fb          	bn.and         w19, w3, w4
 2bc:	00305afb          	bn.not         w21, w3
 2c0:	005aaafb          	bn.and         w21, w21, w5
 2c4:	0159e9fb          	bn.xor         w19, w19, w21
 2c8:	c12fba7b          	bn.rshi        w20, w31, w18 >> 192
 2cc:	006a0a2b          	bn.add         w20, w20, w6
 2d0:	50aa0a2b          	bn.add         w20, w20, w10 >> 64
 2d4:	40bfbafb          	bn.rshi        w21, w31, w11 >> 64
 2d8:	013a8aab          	bn.add         w21, w21, w19
 2dc:	015a0a2b          	bn.add         w20, w20, w21
 2e0:	0141012b          	bn.add         w2, w2, w20
 2e4:	011a032b          	bn.add         w6, w20, w17
 2e8:	41f33b7b          	bn.rshi        w22, w6, w31 >> 64
 2ec:	1d6337fb          	bn.rshi        w15, w6, w22 >> 28
 2f0:	23633afb          	bn.rshi        w21, w6, w22 >> 34
 2f4:	0157e7fb          	bn.xor         w15, w15, w21
 2f8:	27637afb          	bn.rshi        w21, w6, w22 >> 39
 2fc:	0157e7fb          	bn.xor         w15, w15, w21
 300:	0073287b          	bn.and         w16, w6, w7
 304:	00032afb          	bn.and         w21, w6, w0
 308:	0158687b          	bn.xor         w16, w16, w21
 30c:	0003aafb          	bn.and         w21, w7, w0
 310:	0158687b          	bn.xor         w16, w16, w21
 314:	c0ffb8fb          	bn.rshi        w17, w31, w15 >> 192
 318:	010888ab          	bn.add         w17, w17, w16
 31c:	41f13b7b          	bn.rshi        w22, w2, w31 >> 64
 320:	0f61397b          	bn.rshi        w18, w2, w22 >> 14
 324:	13613afb          	bn.rshi        w21, w2, w22 >> 18
 328:	0159697b          	bn.xor         w18, w18, w21
 32c:	296179fb          	bn.rshi        w19, w2, w22 >> 41
 330:	0139697b          	bn.xor         w18, w18, w19
 334:	003129fb          	bn.and         w19, w2, w3
 338:	00205afb          	bn.not         w21, w2
 33c:	004aaafb          	bn.and         w21, w21, w4
 340:	0159e9fb          	bn.xor         w19, w19, w21
 344:	c12fba7b          	bn.rshi        w20, w31, w18 >> 192
 348:	005a0a2b          	bn.add         w20, w20, w5
 34c:	60aa0a2b          	bn.add         w20, w20, w10 >> 128
 350:	80bfbafb          	bn.rshi        w21, w31, w11 >> 128
 354:	013a8aab          	bn.add         w21, w21, w19
 358:	015a0a2b          	bn.add         w20, w20, w21
 35c:	014080ab          	bn.add         w1, w1, w20
 360:	011a02ab          	bn.add         w5, w20, w17
 364:	41f2bb7b          	bn.rshi        w22, w5, w31 >> 64
 368:	1d62b7fb          	bn.rshi        w15, w5, w22 >> 28
 36c:	2362bafb          	bn.rshi        w21, w5, w22 >> 34
 370:	0157e7fb          	bn.xor         w15, w15, w21
 374:	2762fafb          	bn.rshi        w21, w5, w22 >> 39
 378:	0157e7fb          	bn.xor         w15, w15, w21
 37c:	0062a87b          	bn.and         w16, w5, w6
 380:	0072aafb          	bn.and         w21, w5, w7
 384:	0158687b          	bn.xor         w16, w16, w21
 388:	00732afb          	bn.and         w21, w6, w7
 38c:	0158687b          	bn.xor         w16, w16, w21
 390:	c0ffb8fb          	bn.rshi        w17, w31, w15 >> 192
 394:	010888ab          	bn.add         w17, w17, w16
 398:	41f0bb7b          	bn.rshi        w22, w1, w31 >> 64
 39c:	0f60b97b          	bn.rshi        w18, w1, w22 >> 14
 3a0:	1360bafb          	bn.rshi        w21, w1, w22 >> 18
 3a4:	0159697b          	bn.xor         w18, w18, w21
 3a8:	2960f9fb          	bn.rshi        w19, w1, w22 >> 41
 3ac:	0139697b          	bn.xor         w18, w18, w19
 3b0:	0020a9fb          	bn.and         w19, w1, w2
 3b4:	00105afb          	bn.not         w21, w1
 3b8:	003aaafb          	bn.and         w21, w21, w3
 3bc:	0159e9fb          	bn.xor         w19, w19, w21
 3c0:	c12fba7b          	bn.rshi        w20, w31, w18 >> 192
 3c4:	004a0a2b          	bn.add         w20, w20, w4
 3c8:	70aa0a2b          	bn.add         w20, w20, w10 >> 192
 3cc:	c0bfbafb          	bn.rshi        w21, w31, w11 >> 192
 3d0:	013a8aab          	bn.add         w21, w21, w19
 3d4:	015a0a2b          	bn.add         w20, w20, w21
 3d8:	0140002b          	bn.add         w0, w0, w20
 3dc:	011a022b          	bn.add         w4, w20, w17
 3e0:	00a7c10b          	bn.lid         x10, 0(x15++)
 3e4:	00b6410b          	bn.lid         x11, 0(x12++)
 3e8:	41f23b7b          	bn.rshi        w22, w4, w31 >> 64
 3ec:	1d6237fb          	bn.rshi        w15, w4, w22 >> 28
 3f0:	23623afb          	bn.rshi        w21, w4, w22 >> 34
 3f4:	0157e7fb          	bn.xor         w15, w15, w21
 3f8:	27627afb          	bn.rshi        w21, w4, w22 >> 39
 3fc:	0157e7fb          	bn.xor         w15, w15, w21
 400:	0052287b          	bn.and         w16, w4, w5
 404:	00622afb          	bn.and         w21, w4, w6
 408:	0158687b          	bn.xor         w16, w16, w21
 40c:	0062aafb          	bn.and         w21, w5, w6
 410:	0158687b          	bn.xor         w16, w16, w21
 414:	c0ffb8fb          	bn.rshi        w17, w31, w15 >> 192
 418:	010888ab          	bn.add         w17, w17, w16
 41c:	41f03b7b          	bn.rshi        w22, w0, w31 >> 64
 420:	0f60397b          	bn.rshi        w18, w0, w22 >> 14
 424:	13603afb          	bn.rshi        w21, w0, w22 >> 18
 428:	0159697b          	bn.xor         w18, w18, w21
 42c:	296079fb          	bn.rshi        w19, w0, w22 >> 41
 430:	0139697b          	bn.xor         w18, w18, w19
 434:	001029fb          	bn.and         w19, w0, w1
 438:	00005afb          	bn.not         w21, w0
 43c:	002aaafb          	bn.and         w21, w21, w2
 440:	0159e9fb          	bn.xor         w19, w19, w21
 444:	c12fba7b          	bn.rshi        w20, w31, w18 >> 192
 448:	003a0a2b          	bn.add         w20, w20, w3
 44c:	40aa0a2b          	bn.add         w20, w20, w10 >> 0
 450:	00bfbafb          	bn.rshi        w21, w31, w11 >> 0
 454:	013a8aab          	bn.add         w21, w21, w19
 458:	015a0a2b          	bn.add         w20, w20, w21
 45c:	014383ab          	bn.add         w7, w7, w20
 460:	011a01ab          	bn.add         w3, w20, w17
 464:	41f1bb7b          	bn.rshi        w22, w3, w31 >> 64
 468:	1d61b7fb          	bn.rshi        w15, w3, w22 >> 28
 46c:	2361bafb          	bn.rshi        w21, w3, w22 >> 34
 470:	0157e7fb          	bn.xor         w15, w15, w21
 474:	2761fafb          	bn.rshi        w21, w3, w22 >> 39
 478:	0157e7fb          	bn.xor         w15, w15, w21
 47c:	0041a87b          	bn.and         w16, w3, w4
 480:	0051aafb          	bn.and         w21, w3, w5
 484:	0158687b          	bn.xor         w16, w16, w21
 488:	00522afb          	bn.and         w21, w4, w5
 48c:	0158687b          	bn.xor         w16, w16, w21
 490:	c0ffb8fb          	bn.rshi        w17, w31, w15 >> 192
 494:	010888ab          	bn.add         w17, w17, w16
 498:	41f3bb7b          	bn.rshi        w22, w7, w31 >> 64
 49c:	0f63b97b          	bn.rshi        w18, w7, w22 >> 14
 4a0:	1363bafb          	bn.rshi        w21, w7, w22 >> 18
 4a4:	0159697b          	bn.xor         w18, w18, w21
 4a8:	2963f9fb          	bn.rshi        w19, w7, w22 >> 41
 4ac:	0139697b          	bn.xor         w18, w18, w19
 4b0:	0003a9fb          	bn.and         w19, w7, w0
 4b4:	00705afb          	bn.not         w21, w7
 4b8:	001aaafb          	bn.and         w21, w21, w1
 4bc:	0159e9fb          	bn.xor         w19, w19, w21
 4c0:	c12fba7b          	bn.rshi        w20, w31, w18 >> 192
 4c4:	002a0a2b          	bn.add         w20, w20, w2
 4c8:	50aa0a2b          	bn.add         w20, w20, w10 >> 64
 4cc:	40bfbafb          	bn.rshi        w21, w31, w11 >> 64
 4d0:	013a8aab          	bn.add         w21, w21, w19
 4d4:	015a0a2b          	bn.add         w20, w20, w21
 4d8:	0143032b          	bn.add         w6, w6, w20
 4dc:	011a012b          	bn.add         w2, w20, w17
 4e0:	41f13b7b          	bn.rshi        w22, w2, w31 >> 64
 4e4:	1d6137fb          	bn.rshi        w15, w2, w22 >> 28
 4e8:	23613afb          	bn.rshi        w21, w2, w22 >> 34
 4ec:	0157e7fb          	bn.xor         w15, w15, w21
 4f0:	27617afb          	bn.rshi        w21, w2, w22 >> 39
 4f4:	0157e7fb          	bn.xor         w15, w15, w21
 4f8:	0031287b          	bn.and         w16, w2, w3
 4fc:	00412afb          	bn.and         w21, w2, w4
 500:	0158687b          	bn.xor         w16, w16, w21
 504:	0041aafb          	bn.and         w21, w3, w4
 508:	0158687b          	bn.xor         w16, w16, w21
 50c:	c0ffb8fb          	bn.rshi        w17, w31, w15 >> 192
 510:	010888ab          	bn.add         w17, w17, w16
 514:	41f33b7b          	bn.rshi        w22, w6, w31 >> 64
 518:	0f63397b          	bn.rshi        w18, w6, w22 >> 14
 51c:	13633afb          	bn.rshi        w21, w6, w22 >> 18
 520:	0159697b          	bn.xor         w18, w18, w21
 524:	296379fb          	bn.rshi        w19, w6, w22 >> 41
 528:	0139697b          	bn.xor         w18, w18, w19
 52c:	007329fb          	bn.and         w19, w6, w7
 530:	00605afb          	bn.not         w21, w6
 534:	000aaafb          	bn.and         w21, w21, w0
 538:	0159e9fb          	bn.xor         w19, w19, w21
 53c:	c12fba7b          	bn.rshi        w20, w31, w18 >> 192
 540:	001a0a2b          	bn.add         w20, w20, w1
 544:	60aa0a2b          	bn.add         w20, w20, w10 >> 128
 548:	80bfbafb          	bn.rshi        w21, w31, w11 >> 128
 54c:	013a8aab          	bn.add         w21, w21, w19
 550:	015a0a2b          	bn.add         w20, w20, w21
 554:	014282ab          	bn.add         w5, w5, w20
 558:	011a00ab          	bn.add         w1, w20, w17
 55c:	41f0bb7b          	bn.rshi        w22, w1, w31 >> 64
 560:	1d60b7fb          	bn.rshi        w15, w1, w22 >> 28
 564:	2360bafb          	bn.rshi        w21, w1, w22 >> 34
 568:	0157e7fb          	bn.xor         w15, w15, w21
 56c:	2760fafb          	bn.rshi        w21, w1, w22 >> 39
 570:	0157e7fb          	bn.xor         w15, w15, w21
 574:	0020a87b          	bn.and         w16, w1, w2
 578:	0030aafb          	bn.and         w21, w1, w3
 57c:	0158687b          	bn.xor         w16, w16, w21
 580:	00312afb          	bn.and         w21, w2, w3
 584:	0158687b          	bn.xor         w16, w16, w21
 588:	c0ffb8fb          	bn.rshi        w17, w31, w15 >> 192
 58c:	010888ab          	bn.add         w17, w17, w16
 590:	41f2bb7b          	bn.rshi        w22, w5, w31 >> 64
 594:	0f62b97b          	bn.rshi        w18, w5, w22 >> 14
 598:	1362bafb          	bn.rshi        w21, w5, w22 >> 18
 59c:	0159697b          	bn.xor         w18, w18, w21
 5a0:	2962f9fb          	bn.rshi        w19, w5, w22 >> 41
 5a4:	0139697b          	bn.xor         w18, w18, w19
 5a8:	0062a9fb          	bn.and         w19, w5, w6
 5ac:	00505afb          	bn.not         w21, w5
 5b0:	007aaafb          	bn.and         w21, w21, w7
 5b4:	0159e9fb          	bn.xor         w19, w19, w21
 5b8:	c12fba7b          	bn.rshi        w20, w31, w18 >> 192
 5bc:	000a0a2b          	bn.add         w20, w20, w0
 5c0:	70aa0a2b          	bn.add         w20, w20, w10 >> 192
 5c4:	c0bfbafb          	bn.rshi        w21, w31, w11 >> 192
 5c8:	013a8aab          	bn.add         w21, w21, w19
 5cc:	015a0a2b          	bn.add         w20, w20, w21
 5d0:	0142022b          	bn.add         w4, w4, w20
 5d4:	011a002b          	bn.add         w0, w20, w17
 5d8:	00f00113          	addi	x2,x0,15
 5dc:	0028c00b          	bn.lid         x2, 0(x17)
 5e0:	00f007ab          	bn.add         w15, w0, w15
 5e4:	0028d00b          	bn.sid         x2, 0(x17)
 5e8:	0228c00b          	bn.lid         x2, 32(x17)
 5ec:	00f087ab          	bn.add         w15, w1, w15
 5f0:	0228d00b          	bn.sid         x2, 32(x17)
 5f4:	0428c00b          	bn.lid         x2, 64(x17)
 5f8:	00f107ab          	bn.add         w15, w2, w15
 5fc:	0428d00b          	bn.sid         x2, 64(x17)
 600:	0628c00b          	bn.lid         x2, 96(x17)
 604:	00f187ab          	bn.add         w15, w3, w15
 608:	0628d00b          	bn.sid         x2, 96(x17)
 60c:	0828c00b          	bn.lid         x2, 128(x17)
 610:	00f207ab          	bn.add         w15, w4, w15
 614:	0828d00b          	bn.sid         x2, 128(x17)
 618:	0a28c00b          	bn.lid         x2, 160(x17)
 61c:	00f287ab          	bn.add         w15, w5, w15
 620:	0a28d00b          	bn.sid         x2, 160(x17)
 624:	0c28c00b          	bn.lid         x2, 192(x17)
 628:	00f307ab          	bn.add         w15, w6, w15
 62c:	0c28d00b          	bn.sid         x2, 192(x17)
 630:	0e28c00b          	bn.lid         x2, 224(x17)
 634:	00f387ab          	bn.add         w15, w7, w15
 638:	0e28d00b          	bn.sid         x2, 224(x17)
 63c:	00008067          	jalr	x0,0(x1)

Disassembly of section .rodata.otbn.data:

00000000 <_otbn_local_app_sha512_run__dmem_data_start>:
   0:	c908                	c.sw	x10,16(x10)
   2:	f3bc                	c.fsw	f15,96(x15)
   4:	6a09e667          	0x6a09e667
	...
  20:	84caa73b          	bn.mulqacc     w21.2, w12.0, 64
  24:	ae85                	c.j	394 <_otbn_local_app_sha512_run__dmem_data_end+0x14>
  26:	0000bb67          	0xbb67
	...
  3e:	0000                	c.unimp
  40:	fe94f82b          	0xfe94f82b
  44:	f372                	c.fswsp	f28,164(x2)
  46:	3c6e                	c.fldsp	f24,248(x2)
	...
  60:	36f1                	c.jal	fffffc2c <_otbn_remote_app_sha512_run__checksum+0xb4621949>
  62:	5f1d                	c.li	x30,-25
  64:	f53a                	c.fswsp	f14,168(x2)
  66:	0000a54f          	fnmadd.s	f10,f1,f0,f0,rdn
	...
  7e:	0000                	c.unimp
  80:	82d1                	c.srli	x13,0x14
  82:	ade6                	c.fsdsp	f25,216(x2)
  84:	527f                	0x527f
  86:	510e                	c.lwsp	x2,224(x2)
	...
  a0:	6c1f 2b3e 688c      	0x688c2b3e6c1f
  a6:	9b05                	c.andi	x14,-31
	...
  c0:	fb41bd6b          	0xfb41bd6b
  c4:	1f83d9ab          	bn.addm        w19, w7, w24
	...
  e0:	2179                	c.jal	56e <_otbn_remote_app_sha512_run_msg+0x1ce>
  e2:	137e                	c.slli	x6,0x3f
  e4:	cd19                	c.beqz	x10,102 <_otbn_local_app_sha512_run_K+0x2>
  e6:	5be0                	c.lw	x8,116(x15)
	...

00000100 <_otbn_local_app_sha512_run_K>:
 100:	ae22                	c.fsdsp	f8,280(x2)
 102:	d728                	c.sw	x10,104(x14)
 104:	2f98                	c.fld	f14,24(x15)
 106:	428a                	c.lwsp	x5,128(x2)
 108:	65cd                	c.lui	x11,0x13
 10a:	449123ef          	jal	x7,12d52 <_otbn_remote_app_sha512_run__dmem_bss_end+0x1218e>
 10e:	3b2f7137          	lui	x2,0x3b2f7
 112:	ec4d                	c.bnez	x8,1cc <_otbn_local_app_sha512_run_K+0xcc>
 114:	b5c0fbcf          	0xb5c0fbcf
 118:	dbbc                	c.sw	x15,112(x15)
 11a:	8189                	c.srli	x11,0x2
 11c:	dba5                	c.beqz	x15,8c <_otbn_local_app_sha512_run_sha512+0x5c>
 11e:	e9b5                	c.bnez	x11,192 <_otbn_local_app_sha512_run_K+0x92>
 120:	b538                	c.fsd	f14,104(x10)
 122:	f348                	c.fsw	f10,36(x14)
 124:	3956c25b          	0x3956c25b
 128:	d019                	c.beqz	x8,2e <_otbn_local_app_sha512_run__dmem_data_start+0x2e>
 12a:	b605                	c.j	fffffc4a <_otbn_remote_app_sha512_run__checksum+0xb4621967>
 12c:	11f1                	c.addi	x3,-4
 12e:	59f1                	c.li	x19,-4
 130:	af194f9b          	0xaf194f9b
 134:	82a4                	0x82a4
 136:	8118923f 5ed5da6d 	0x5ed5da6d8118923f
 13e:	ab1c                	c.fsd	f15,16(x14)
 140:	0242                	c.slli	x4,0x10
 142:	aa98a303          	lw	x6,-1367(x17)
 146:	6fbed807          	0x6fbed807
 14a:	4570                	c.lw	x12,76(x10)
 14c:	5b01                	c.li	x22,-32
 14e:	b28c1283          	lh	x5,-1240(x24)
 152:	4ee4                	c.lw	x9,92(x13)
 154:	85be                	c.mv	x11,x15
 156:	2431                	c.jal	362 <_otbn_local_app_sha512_run_K+0x262>
 158:	b4e2                	c.fsdsp	f24,104(x2)
 15a:	d5ff                	0xd5ff
 15c:	550c7dc3          	0x550c7dc3
 160:	f27b896f          	jal	x18,fffb9086 <_otbn_remote_app_sha512_run__checksum+0xb45dada3>
 164:	5d74                	c.lw	x13,124(x10)
 166:	72be                	c.flwsp	f5,236(x2)
 168:	96b1                	c.srai	x13,0x2c
 16a:	3b16                	c.fldsp	f22,352(x2)
 16c:	b1fe                	c.fsdsp	f31,224(x2)
 16e:	80de                	c.mv	x1,x23
 170:	1235                	c.addi	x4,-19
 172:	06a725c7          	fmsub.q	f11,f14,f10,f0,rdn
 176:	9bdc                	0x9bdc
 178:	2694                	c.fld	f13,8(x13)
 17a:	cf69                	c.beqz	x14,254 <_otbn_local_app_sha512_run_K+0x154>
 17c:	f174                	c.fsw	f13,100(x10)
 17e:	4ad2c19b          	0x4ad2c19b
 182:	9ef1                	0x9ef1
 184:	69c1                	c.lui	x19,0x10
 186:	25e3e49b          	0x25e3e49b
 18a:	4786384f          	fnmadd.q	f16,f12,f24,f8,rup
 18e:	efbe                	c.fswsp	f15,220(x2)
 190:	d5b5                	c.beqz	x11,fc <_otbn_local_app_sha512_run_sha512+0xcc>
 192:	8b8c                	0x8b8c
 194:	9dc6                	c.add	x27,x17
 196:	0fc1                	c.addi	x31,16
 198:	9c65                	0x9c65
 19a:	77ac                	c.flw	f11,104(x15)
 19c:	a1cc                	c.fsd	f11,128(x11)
 19e:	240c                	c.fld	f11,8(x8)
 1a0:	0275                	c.addi	x4,29
 1a2:	2c6f592b          	bn.addm        w18, w30, w6
 1a6:	2de9                	c.jal	880 <_otbn_local_app_sha512_run__imem_end+0x240>
 1a8:	6ea6e483          	0x6ea6e483
 1ac:	84aa                	c.mv	x9,x10
 1ae:	4a74                	c.lw	x13,84(x12)
 1b0:	fbd4                	c.fsw	f13,52(x15)
 1b2:	bd41                	c.j	42 <_otbn_local_app_sha512_run_sha512+0x12>
 1b4:	a9dc                	c.fsd	f15,144(x11)
 1b6:	5cb0                	c.lw	x12,120(x9)
 1b8:	53b5                	c.li	x7,-19
 1ba:	8311                	c.srli	x14,0x4
 1bc:	88da                	c.mv	x17,x22
 1be:	76f9                	c.lui	x13,0xffffe
 1c0:	ee66dfab          	bn.subm        w31, w13, w6
 1c4:	5152                	c.lwsp	x2,52(x2)
 1c6:	983e                	c.add	x16,x15
 1c8:	3210                	c.fld	f12,32(x12)
 1ca:	2db4                	c.fld	f13,88(x11)
 1cc:	c66d                	c.beqz	x12,2b6 <_otbn_local_app_sha512_run_K+0x1b6>
 1ce:	a831                	c.j	1ea <_otbn_local_app_sha512_run_K+0xea>
 1d0:	98fb213f b00327c8 	0xb00327c898fb213f
 1d8:	0ee4                	c.addi4spn	x9,x2,860
 1da:	7fc7beef          	jal	x29,7b9d6 <_otbn_remote_app_sha512_run__dmem_bss_end+0x7ae12>
 1de:	bf59                	c.j	174 <_otbn_local_app_sha512_run_K+0x74>
 1e0:	8fc2                	c.mv	x31,x16
 1e2:	3da8                	c.fld	f10,120(x11)
 1e4:	c6e00bf3          	0xc6e00bf3
 1e8:	a725                	c.j	910 <_otbn_local_app_sha512_run__imem_end+0x2d0>
 1ea:	930a                	c.add	x6,x2
 1ec:	d5a79147          	0xd5a79147
 1f0:	e003826f          	jal	x4,fff387f0 <_otbn_remote_app_sha512_run__checksum+0xb455a50d>
 1f4:	6351                	c.lui	x6,0x14
 1f6:	06ca                	c.slli	x13,0x12
 1f8:	6e70                	c.flw	f12,92(x12)
 1fa:	0a0e                	c.slli	x20,0x3
 1fc:	14292967          	0x14292967
 200:	2ffc                	c.fld	f15,216(x15)
 202:	46d2                	c.lwsp	x13,20(x2)
 204:	0a85                	c.addi	x21,1
 206:	c92627b7          	lui	x15,0xc9262
 20a:	5c26                	c.lwsp	x24,104(x2)
 20c:	2138                	c.fld	f14,64(x10)
 20e:	2aed2e1b          	0x2aed2e1b
 212:	5ac4                	c.lw	x9,52(x13)
 214:	6dfc                	c.flw	f15,92(x11)
 216:	4d2c                	c.lw	x11,88(x10)
 218:	b3df 9d95 0d13      	0xd139d95b3df
 21e:	5338                	c.lw	x14,96(x14)
 220:	63de                	c.flwsp	f7,212(x2)
 222:	73548baf          	0x73548baf
 226:	650a                	c.flwsp	f10,128(x2)
 228:	b2a8                	c.fsd	f10,96(x13)
 22a:	0abb3c77          	0xabb3c77
 22e:	766a                	c.flwsp	f12,184(x2)
 230:	aee6                	c.fsdsp	f25,344(x2)
 232:	47ed                	c.li	x15,27
 234:	c92e                	c.swsp	x11,144(x2)
 236:	81c2                	c.mv	x3,x16
 238:	1482353b          	bn.mulqacc.z   w4.2, w8.2, 64
 23c:	2c85                	c.jal	4ac <_otbn_remote_app_sha512_run_msg+0x10c>
 23e:	9272                	c.add	x4,x28
 240:	0364                	c.addi4spn	x9,x2,396
 242:	4cf1                	c.li	x25,28
 244:	e8a1                	c.bnez	x9,294 <_otbn_local_app_sha512_run_K+0x194>
 246:	3001a2bf 664bbc42 	0x664bbc423001a2bf
 24e:	a81a                	c.fsdsp	f6,16(x2)
 250:	9791                	c.srai	x15,0x24
 252:	d0f8                	c.sw	x14,100(x9)
 254:	8b70                	0x8b70
 256:	be30c24b          	fnmsub.q	f4,f1,f3,f23,rmm
 25a:	0654                	c.addi4spn	x13,x2,772
 25c:	c76c51a3          	0xc76c51a3
 260:	5218                	c.lw	x14,32(x12)
 262:	e819d6ef          	jal	x13,fff9e0e2 <_otbn_remote_app_sha512_run__checksum+0xb45bfdff>
 266:	d192                	c.swsp	x4,224(x2)
 268:	a910                	c.fsd	f12,16(x10)
 26a:	5565                	c.li	x10,-7
 26c:	0624                	c.addi4spn	x9,x2,776
 26e:	d699                	c.beqz	x13,17c <_otbn_local_app_sha512_run_K+0x7c>
 270:	202a                	c.fldsp	f0,136(x2)
 272:	5771                	c.li	x14,-4
 274:	3585                	c.jal	d4 <_otbn_local_app_sha512_run_sha512+0xa4>
 276:	f40e                	c.fswsp	f3,40(x2)
 278:	d1b8                	c.sw	x14,96(x11)
 27a:	a07032bb          	bn.mulqacc.wo.z w5, w0.0, w7.0, 64, FG1
 27e:	106a                	c.slli	x0,0x3a
 280:	d0c8                	c.sw	x10,36(x9)
 282:	b8d2                	c.fsdsp	f20,112(x2)
 284:	c116                	c.swsp	x5,128(x2)
 286:	19a4                	c.addi4spn	x9,x2,248
 288:	5141ab53          	0x5141ab53
 28c:	6c08                	c.flw	f10,24(x8)
 28e:	eb991e37          	lui	x28,0xeb991
 292:	df8e                	c.swsp	x3,252(x2)
 294:	774c                	c.flw	f11,44(x14)
 296:	2748                	c.fld	f10,136(x14)
 298:	48a8                	c.lw	x10,80(x9)
 29a:	bcb5e19b          	0xbcb5e19b
 29e:	34b0                	c.fld	f12,104(x9)
 2a0:	c5c95a63          	bge	x18,x28,fffff6f4 <_otbn_remote_app_sha512_run__checksum+0xb4621411>
 2a4:	391c0cb3          	0x391c0cb3
 2a8:	e3418acb          	fnmsub.d	f21,f3,f20,f28,rne
 2ac:	aa4a                	c.fsdsp	f18,272(x2)
 2ae:	4ed8                	c.lw	x14,28(x13)
 2b0:	7763e373          	csrrsi	x6,0x776,7
 2b4:	5b9cca4f          	fnmadd.d	f20,f25,f25,f11,rmm
 2b8:	d6b2b8a3          	0xd6b2b8a3
 2bc:	682e6ff3          	csrrsi	x31,0x682,28
 2c0:	b2fc                	c.fsd	f15,224(x13)
 2c2:	82ee5def          	jal	x27,fffe52f0 <_otbn_remote_app_sha512_run__checksum+0xb460700d>
 2c6:	2f60748f          	0x2f60748f
 2ca:	636f4317          	auipc	x6,0x636f4
 2ce:	78a5                	c.lui	x17,0xfffe9
 2d0:	ab72                	c.fsdsp	f28,400(x2)
 2d2:	a1f0                	c.fsd	f12,192(x11)
 2d4:	7814                	c.flw	f13,48(x8)
 2d6:	84c8                	0x84c8
 2d8:	39ec                	c.fld	f11,240(x11)
 2da:	1a64                	c.addi4spn	x9,x2,316
 2dc:	0208                	c.addi4spn	x10,x2,256
 2de:	1e288cc7          	fmsub.q	f25,f17,f2,f3,rne
 2e2:	fffa2363          	0xfffa2363
 2e6:	90be                	c.add	x1,x15
 2e8:	bde9                	c.j	1c2 <_otbn_local_app_sha512_run_K+0xc2>
 2ea:	de82                	c.swsp	x0,124(x2)
 2ec:	a4506ceb          	0xa4506ceb
 2f0:	7915                	c.lui	x18,0xfffe5
 2f2:	b2c6                	c.fsdsp	f17,352(x2)
 2f4:	bef9a3f7          	0xbef9a3f7
 2f8:	e372532b          	bn.subm        w6, w4, w23
 2fc:	78f2                	c.flwsp	f17,60(x2)
 2fe:	c671                	c.beqz	x12,3ca <_otbn_remote_app_sha512_run_msg+0x2a>
 300:	619c                	c.flw	f15,0(x11)
 302:	ea26                	c.fswsp	f9,20(x2)
 304:	3ece                	c.fldsp	f29,240(x2)
 306:	c207ca27          	fsq	f0,-972(x15) # c9261c34 <_otbn_remote_app_sha512_run__checksum+0x7d883951>
 30a:	21c0                	c.fld	f8,128(x11)
 30c:	d186b8c7          	fmsub.s	f17,f13,f24,f26,rup
 310:	eb1e                	c.fswsp	f7,148(x2)
 312:	cde0                	c.sw	x8,92(x11)
 314:	7dd6                	c.flwsp	f27,116(x2)
 316:	eada                	c.fswsp	f22,84(x2)
 318:	d178                	c.sw	x14,100(x10)
 31a:	ee6e                	c.fswsp	f27,28(x2)
 31c:	4f7f                	0x4f7f
 31e:	f57d                	c.bnez	x10,30c <_otbn_local_app_sha512_run_K+0x20c>
 320:	6fba                	c.flwsp	f31,140(x2)
 322:	67aa7217          	auipc	x4,0x67aa7
 326:	06f0                	c.addi4spn	x12,x2,844
 328:	98a6                	c.add	x17,x9
 32a:	a2c8                	c.fsd	f10,128(x13)
 32c:	7dc5                	c.lui	x27,0xffff1
 32e:	0dae0a63          	beq	x28,x26,402 <_otbn_remote_app_sha512_run_msg+0x62>
 332:	bef9                	c.j	ffffff10 <_otbn_remote_app_sha512_run__checksum+0xb4621c2d>
 334:	9804                	0x9804
 336:	471b113f 0b35131c 	0xb35131c471b113f
 33e:	1b71                	c.addi	x22,-4
 340:	7d84                	c.flw	f9,56(x11)
 342:	2304                	c.fld	f9,0(x14)
 344:	77f5                	c.lui	x15,0xffffd
 346:	249328db          	0x249328db
 34a:	ab7b40c7          	fmsub.d	f1,f22,f23,f21,rmm
 34e:	32ca                	c.fldsp	f5,176(x2)
 350:	bebc                	c.fsd	f15,120(x13)
 352:	15c9                	c.addi	x11,-14
 354:	be0a                	c.fsdsp	f2,312(x2)
 356:	3c9e                	c.fldsp	f25,480(x2)
 358:	0d4c                	c.addi4spn	x11,x2,660
 35a:	9c10                	0x9c10
 35c:	67c4                	c.flw	f9,12(x15)
 35e:	431d                	c.li	x6,7
 360:	42b6                	c.lwsp	x5,76(x2)
 362:	cb3e                	c.swsp	x15,148(x2)
 364:	d4be                	c.swsp	x15,104(x2)
 366:	4cc5                	c.li	x25,17
 368:	7e2a                	c.flwsp	f28,168(x2)
 36a:	fc65                	c.bnez	x8,362 <_otbn_local_app_sha512_run_K+0x262>
 36c:	299c                	c.fld	f15,16(x11)
 36e:	597f                	0x597f
 370:	faec                	c.fsw	f11,116(x13)
 372:	3ad6                	c.fldsp	f21,368(x2)
 374:	5fcb6fab          	0x5fcb6fab
 378:	4a475817          	auipc	x16,0x4a475
 37c:	198c                	c.addi4spn	x11,x2,240
 37e:	6c44                	c.flw	f9,28(x8)

