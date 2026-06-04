tool_env_var = %s RV32_TOOL_OBJDUMP
configured_tool_path = %s RV32_TOOL_OBJDUMP
objdump = %s /home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump
In archive ls_otbn_sm2_v2/otbn_sm2.rv32embed.a:
rw-r--r-- 0/0  15820 Jan  1 08:00 1970 otbn_sm2.rv32embed.o
architecture: riscv:rv32, flags 0x00000110:
HAS_SYMS, D_PAGED
start address 0x00000000

Program Header:
    LOAD off    0x00001000 vaddr 0x00000000 paddr 0x00004000 align 2**12
         filesz 0x00000ae0 memsz 0x00000ae0 flags r-x
    LOAD off    0x00002000 vaddr 0x00000000 paddr 0x00008000 align 2**12
         filesz 0x00000324 memsz 0x00000324 flags rw-
Sections:
Idx Name          Size      VMA       LMA       File off  Algn
  0 .rodata.otbn.text 00000ae0  00000000  00004000  00001000  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  1 .rodata.otbn.data 00000324  00000000  00008000  00002000  2**5
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
SYMBOL TABLE:
00000000 l    d  .rodata.otbn.text	00000000 .rodata.otbn.text
00000000 l    d  .rodata.otbn.data	00000000 .rodata.otbn.data
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_sm2_ls_otbn_sm2_v2/src/sm2.s
00000040 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_random_keygen
0000006c l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_ecdsa_sign
00000074 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_ecdsa_verify
000000c4 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_shared_key
0000009c l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_sm2_valid_point
00000094 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_key_valid1
000000bc l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_key_valid5
000000e4 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_key_valid2
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_sm2_ls_otbn_sm2_v2/src/sm2_base.s
00000739 l       *ABS*	00000000 _otbn_local_app_otbn_sm2_HARDENED_BOOL_TRUE
000001d4 l       *ABS*	00000000 _otbn_local_app_otbn_sm2_HARDENED_BOOL_FALSE
000003c8 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_nomul
000003d0 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_fetch_proj_randomize
000003f8 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_proj_double
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_sm2_ls_otbn_sm2_v2/src/sm2_shared_key.s
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_sm2_ls_otbn_sm2_v2/src/sm2_sign.s
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_sm2_ls_otbn_sm2_v2/src/sm2_verify.s
00000584 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_p256_invalid_input
00000214 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_proj_add
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2__dmem_data_start
000000e0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_rand1
00000598 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_valid_point_input
00000240 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_x
00000280 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_x_r
00000ae0 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2__imem_end
0000062c g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_sm2_shared_key
00000727 g       *ABS*	00000000 _otbn_local_app_otbn_sm2_MODE_VERIFY
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2__imem_start
000001a0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_d1
00000080 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_p256_u_n
000003d4 g       *ABS*	00000000 _otbn_local_app_otbn_sm2_MODE_KEYGEN
000001e0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_msg
0000051c g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_p256_base_mult
000005ac g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_valid_point
0000010c g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_p256_reduce
00000200 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_r
000008f4 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_sm2_get_k
00000060 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_p256_n
000000ec g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_trigger_fault_if_fg0_z
000007a4 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_sm2_sign
00000040 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_p256_u_p
00000140 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_mode
00000120 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_d_zero
00000020 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_p256_p
000006a4 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_arithmetic_to_boolean_mod
0000040c g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_scalar_mult_int
00000968 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_sm2_verify
00000160 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_d0
000000c0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_p256_gy
00000260 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_y
000001c8 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_mod_mul_256x256
00000324 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2__dmem_data_end
00000384 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_mod_inv
000005e8 g       *ABS*	00000000 _otbn_local_app_otbn_sm2_MODE_VALID_POINT
000002a0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_k0
000000a0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_p256_gx
00000320 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_ok
00000220 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_s
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_p256_b
000006f8 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_arithmetic_to_boolean
0000015b g       *ABS*	00000000 _otbn_local_app_otbn_sm2_MODE_SIGN
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_start
000005ec g       *ABS*	00000000 _otbn_local_app_otbn_sm2_MODE_SHARED_KEY
000002e0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_sm2_k1
00000354 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_proj_to_affine
00000340 g       *ABS*	00000000 _otbn_local_app_otbn_sm2__dmem_bss_offset
00000924 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_sm2_mul256_w24xw25
00000584 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_invalid_input
00000214 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_proj_add
00000000 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2__dmem_data_start
000000e0 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_rand1
00000598 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_valid_point_input
00000240 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_x
00000280 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_x_r
00000ae0 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2__imem_end
0000062c g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_sm2_shared_key
00000420 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_proj_sG
00000727 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_MODE_VERIFY
00000000 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2__imem_start
000001a0 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_d1
00000080 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_u_n
000003d4 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_MODE_KEYGEN
000001e0 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_msg
0000051c g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_base_mult
000005ac g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_valid_point
0000010c g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_reduce
00000200 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_r
000008f4 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_sm2_get_k
00000060 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_n
000000ec g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_trigger_fault_if_fg0_z
000007a4 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_sm2_sign
00000040 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_u_p
00000140 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_mode
00000120 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_d_zero
00000020 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_p
000006a4 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_arithmetic_to_boolean_mod
0000040c g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_scalar_mult_int
00000968 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_sm2_verify
00000160 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_d0
000000c0 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_gy
00000340 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2__dmem_bss_start
00000260 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_y
000001c8 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_mod_mul_256x256
00000324 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2__dmem_data_end
00000384 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_mod_inv
000005e8 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_MODE_VALID_POINT
000002a0 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_k0
000000a0 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_gx
00000320 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_ok
00000220 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_s
00000000 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_p256_b
000006f8 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_arithmetic_to_boolean
0000015b g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_MODE_SIGN
00000000 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_start
000005ec g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_MODE_SHARED_KEY
000002e0 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_k1
00000480 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2__dmem_bss_end
00000354 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_proj_to_affine
00000340 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2__dmem_bss_offset
00000924 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2_mul256_w24xw25
1796d6f6 g       *ABS*	00000000 _otbn_remote_app_otbn_sm2__checksum


Contents of section .rodata.otbn.text:
 0000 37010000 13010114 03210100 9301403d  7........!....@=
 0010 63083102 9301b015 630a3104 93017072  c.1.....c.1...pr
 0020 630a3104 9301c05e 630e3108 9301805e  c.1....^c.1....^
 0030 63063106 731000c0 731000c0 731000c0  c.1.s...s...s...
 0040 fbefff01 ef00100b 13014001 370a0000  ..........@.7...
 0050 130a0a0e 0b402a00 370a0000 130a0a16  .....@*.7.......
 0060 0b502a00 ef00804b 73000000 ef008073  .P*....Ks......s
 0070 73000000 b70a0000 938a0a24 370b0000  s..........$7...
 0080 130b0b26 ef008052 63160500 6f00804f  ...&...Rc...o..O
 0090 731000c0 ef00500d 73000000 b70a0000  s.....P.s.......
 00a0 938a0a24 370b0000 130b0b26 ef000050  ...$7......&...P
 00b0 63160500 6f00004d 731000c0 6f00c04d  c...o..Ms...o..M
 00c0 73000000 b70a0000 938a0a24 370b0000  s..........$7...
 00d0 130b0b26 ef00804d 63160500 6f00804a  ...&...Mc...o..J
 00e0 731000c0 ef008054 73000000 7311007c  s......Ts...s..|
 00f0 13718100 13513100 33012040 9301f001  .q...Q1.3. @....
 0100 0b403100 fbefff01 67800000 fb7a3aff  .@1.....g....z:.
 0110 3b90ca01 3ba0ca03 bbabca49 3b80ca05  ;...;......I;...
 0120 3b80ca0b 3b80ca11 3ba0ca07 3ba0ca0d  ;...;...;...;...
 0130 3ba0ca13 bbabca79 3b80ca0f 3b80ca15  ;......y;...;...
 0140 3b80ca1b 3ba0ca17 3bacca5d 3b8cca7f  ;...;...;..];...
 0150 2b0afa01 fbfc4fff 2b0c5c01 abacfc01  +.....O.+.\.....
 0160 2b0c6c01 abacfc01 fbfa8c01 3b905e01  +.l.........;.^.
 0170 3ba05e03 3bab5e49 3b805e05 3b805e0b  ;.^.;.^I;.^.;.^.
 0180 3b805e11 3ba05e07 3ba05e0d 3ba05e13  ;.^.;.^.;.^.;.^.
 0190 3bab5e79 3b805e0f 3b805e15 3b805e1b  ;.^y;.^.;.^.;.^.
 01a0 3ba05e17 bbab5e5d bb8b5e7f ab8bfb01  ;.^...^]..^.....
 01b0 2b9b6901 2b3a7a01 8b8afe05 ab1a5b01  +.i.+:z.......[.
 01c0 abd9fa01 67800000 3b109c01 3b209c03  ....g...;...; ..
 01d0 bb299c49 3b009c05 3b009c0b 3b009c11  .).I;...;...;...
 01e0 3b209c07 3b209c0d 3b209c13 bb299c79  ; ..; ..; ...).y
 01f0 3b009c0f 3b009c15 3b009c1b 3b209c17  ;...;...;...; ..
 0200 3b2a9c5d 3b0a9c7f 0b0bfe03 eff01ff0  ;*.];...........
 0210 67800000 0bec0500 8b6c0400 eff0dffa  g........l......
 0220 0be70900 0b6c0600 8bec0400 eff0dff9  .....l..........
 0230 8be70900 0bec0600 8b6c0500 eff0dff8  .........l......
 0240 0be80900 abd8c500 2b599400 0bec0800  ........+Y......
 0250 8b6c0900 eff05ff7 2b59f700 abd82941  .l...._.+Y....)A
 0260 2b59d600 abd9a400 0b6c0900 8bec0900  +Y.......l......
 0270 eff09ff5 0be90900 abd90701 2b593941  ............+Y9A
 0280 abd9d500 2b56a400 0bec0900 8b6c0600  ....+V.......l..
 0290 eff09ff3 8be50900 2b560701 2bd6c540  ........+V..+..@
 02a0 0bec0d00 8b6c0800 eff01ff2 ab553641  .....l.......U6A
 02b0 abd6b500 abd5d500 abd6b740 abd5b700  ...........@....
 02c0 0bec0d00 8b6c0600 eff01ff0 ab570801  .....l.......W..
 02d0 2bd80701 2bd60941 2b56e640 ab57c600  +...+..A+V.@.W..
 02e0 2bd6c700 ab57e700 2bd7e700 2b570741  +....W..+...+W.A
 02f0 0b6c0900 8b6c0600 eff01fed 8be70900  .l...l..........
 0300 0b6c0700 8b6c0600 eff01fec 0be80900  .l...l..........
 0310 0bec0500 8bec0600 eff01feb 2bd60901  ............+...
 0320 0bec0800 8bec0500 eff01fea abd5f940  ...............@
 0330 0b6c0900 8bec0600 eff01fe9 8be60900  .l..............
 0340 0bec0800 8b6c0700 eff01fe8 abd63601  .....l........6.
 0350 67800000 0b600500 ef00c002 0be70000  g....`..........
 0360 0b6c0700 8b6c0400 eff01fe6 8be50900  .l...l..........
 0370 0b6c0700 8bec0400 eff01fe5 0be60900  .l..............
 0380 67800000 0b710000 2b412140 abc01f00  g....q..+A!@....
 0390 7b10d400 0bec0000 8bec0000 eff0dfe2  {...............
 03a0 8be10900 2b012100 8b803000 7321007c  ....+.!...0.s!.|
 03b0 13711100 630a0100 0bec0100 8b6c0000  .q..c........l..
 03c0 eff09fe0 8be00900 13000000 67800000  ............g...
 03d0 2bc81f00 0bc0aa00 8b6c0800 eff0dfde  +........l......
 03e0 0be70900 0b40ab00 8b6c0800 eff0dfdd  .....@...l......
 03f0 8be70900 67800000 8b650400 0be60400  ....g....e......
 0400 8b660500 eff01fe1 67800000 fbefff01  .f......g.......
 0410 1301d001 b7010000 93810102 0bc02100  ..............!.
 0420 0bf00e80 1301c001 b7010000 93810104  ................
 0430 0bc02100 1301b001 b7010000 93810100  ..!.............
 0440 0bc02100 13058001 eff09ff8 0b640700  ..!..........d..
 0450 8be40700 0b650800 eff01ffa 0be20500  .....e..........
 0460 8b620600 0be30600 0be40f00 abc41f00  .b..............
 0470 0be50f00 fbb00040 7b30f041 fbb12140  .......@{0.A..!@
 0480 7b31f141 7b101502 eff01ff7 eff05ff4  {1.A{........._.
 0490 7bea3000 0b044702 8b845702 0b056802  {.0...G...W...h.
 04a0 8be30500 0b6d0600 0bef0600 eff09fd6  .....m..........
 04b0 7bca3000 0b847502 8b04a603 0b85e603  {.0...u.........
 04c0 fbf000fe 7b70f0ff fbf121fe 7b71f1ff  ....{p....!.{q..
 04d0 8be50f00 0be60f00 8be60f00 8be30f00  ................
 04e0 0b6c0200 8bec0300 eff01fce 0be20900  .l..............
 04f0 0bec0200 8bec0300 eff01fcd 8be20900  ................
 0500 0b6c0300 8bec0300 eff01fcc 0be30900  .l..............
 0510 0b10f501 eff09fbd 67800000 37080000  ........g...7...
 0520 13080816 13010000 0b412800 13011000  .........A(.....
 0530 0b402800 37080000 1308081a 13012000  .@(.7......... .
 0540 0b412800 13013000 0b402800 b70a0000  .A(...0..@(.....
 0550 938a0a0a 370b0000 130b0b0c eff01feb  ....7...........
 0560 eff05fdf 1301b000 b70a0000 938a0a24  .._............$
 0570 8bd02a00 370b0000 130b0b26 0b502b00  ..*.7......&.P+.
 0580 67800000 37010000 13010132 9301401d  g...7......2..@.
 0590 23203100 73000000 37010000 13010132  # 1.s...7......2
 05a0 93019073 23203100 73000000 fbefff01  ...s# 1.s.......
 05b0 1301d001 b7010000 93810102 0bc02100  ..............!.
 05c0 0bf00e80 1301c001 b7010000 93810104  ................
 05d0 0bc02100 1301b001 b7010000 93810100  ..!.............
 05e0 0bc02100 1305a001 0bc0aa00 0b6c0d00  ..!..........l..
 05f0 8b6c0d00 eff05fbd 2bcc3f00 2bdc8941  .l...._.+.?.+..A
 0600 8b6c0d00 eff05fbc 2bddb901 13058001  .l...._.+.......
 0610 0b40ab00 8b6c0c00 eff01fbb 0b90a901  .@...l..........
 0620 7315007c 13758500 67800000 fbefff01  s..|.u..g.......
 0630 37080000 13080816 13010000 0b412800  7............A(.
 0640 13011000 0b402800 37080000 1308081a  .....@(.7.......
 0650 13012000 0b412800 13013000 0b402800  .. ..A(...0..@(.
 0660 b70a0000 938a0a24 370b0000 130b0b26  .......$7......&
 0670 eff0dfd9 2bc10f00 2b542440 eff09fcd  ....+...+T$@....
 0680 1301f001 37020000 13020226 0b502200  ....7......&.P".
 0690 9301b000 37020000 13020224 0b503200  ....7......$.P2.
 06a0 67800000 0bec0900 8bec0500 0be90900  g...............
 06b0 8be90f00 0be60f00 ef000004 0b6d0a00  .............m..
 06c0 8bed0a00 0b690c00 8be90f00 8be50c00  .....i..........
 06d0 0be60f00 8b7e0000 2b462600 ab95d501  .....~..+F&.....
 06e0 2b36f601 ef004001 8b690c00 0b90fa01  +6....@..i......
 06f0 0b0aaa07 67800000 fbf9f901 fbf93fff  ....g.........?.
 0700 7b76f601 7bf6cffe abc01f00 2bc11f00  {v..{.......+...
 0710 7bf12ffe ab811000 2b222100 7b72f201  {./.....+"!.{r..
 0720 7bf24ffe 7bea2001 fb6a3101 fba24001  {.O.{. ..j1...@.
 0730 7b235101 7beab100 fb6ac200 fbe04001  {#Q.{....j....@.
 0740 7b615101 fba02001 7b213101 fbe21200  {aQ... .{!1.....
 0750 7b632300 fba0b100 7b21c200 fbe21200  {c#.....{!......
 0760 7b632300 7b10b400 fba02101 7b213201  {c#.{.....!.{!2.
 0770 fbe05000 7b616100 fba1b100 7b22c200  ..P.{aa.....{"..
 0780 fbe03000 7b614100 ab811000 2b222100  ..0.{aA.....+"!.
 0790 7b72f201 7bf24ffe 7b6a3a00 fbea4a00  {r..{.O.{j:...J.
 07a0 67800000 fbefff01 ef00c014 13014001  g.............@.
 07b0 b7010000 9381010e 0bc02100 0b600a00  ..........!..`..
 07c0 8be00f00 0be10f00 8be10f00 b70a0000  ................
 07d0 938a0a0a 370b0000 130b0b0c eff01fc3  ....7...........
 07e0 eff05fb7 13018001 b7010000 9381011e  .._.............
 07f0 0bc02100 8bec0500 1301d001 b7010000  ..!.............
 0800 93810106 0bc02100 0bf00e80 1301c001  ......!.........
 0810 b7010000 93810108 0bc02100 2b539c01  ..........!.+S..
 0820 13015000 b7010000 93810116 0bc02100  ..P...........!.
 0830 2bc01200 eff01fb5 13011000 370a0000  +...........7...
 0840 130a0a3a 0b502a00 0b6c0300 8bec0200  ...:.P*..l......
 0850 ef00400d 8be90d00 0b6a0d00 1301d001  ..@......j......
 0860 b7010000 93810106 0bc02100 1301c001  ..........!.....
 0870 b7010000 93810108 0bc02100 0b0bfe03  ..........!.....
 0880 eff0df88 13014001 b7010000 9381010e  ......@.........
 0890 0bc02100 2b5c3a41 13019001 b7010000  ..!.+\:A........
 08a0 9381013a 0bc02100 1301d001 b7010000  ...:..!.........
 08b0 93810106 0bc02100 1301c001 b7010000  ......!.........
 08c0 93810108 0bc02100 0bf00e80 eff0df8f  ......!.........
 08d0 370a0000 130a0a22 13013001 0b502a00  7......"..0..P*.
 08e0 370a0000 130a0a20 13016000 0b502a00  7...... ..`..P*.
 08f0 67800000 1301d001 b7010000 93810106  g...............
 0900 0bc02100 0bf00e80 13014001 370a0000  ..!.......@.7...
 0910 130a0a0e 0b402a00 2b5afa01 0b502a00  .....@*.+Z...P*.
 0920 67800000 3b109c01 3b209c03 bb2d9c49  g...;...; ...-.I
 0930 3b009c05 3b009c0b 3b009c11 3b209c07  ;...;...;...; ..
 0940 3b209c0d 3b209c13 bb2d9c79 3b009c0f  ; ..; ...-.y;...
 0950 3b009c15 3b009c1b 3b209c17 3b2d9c5d  ;...;...; ..;-.]
 0960 3b0d9c7f 67800000 fbefff01 1301b001  ;...g...........
 0970 b7010000 93810100 0bc02100 370a0000  ..........!.7...
 0980 130a0a22 0b400a00 1301d001 b7010000  ...".@..........
 0990 93810102 0bc02100 0bf00e80 1301c001  ......!.........
 09a0 b7010000 93810104 0bc02100 37080000  ..........!.7...
 09b0 13080812 13011000 0b402800 13012000  .........@(... .
 09c0 0b402800 13013000 0b402800 b70a0000  .@(...0..@(.....
 09d0 938a0a0a 370b0000 130b0b0c eff01fa3  ....7...........
 09e0 b7010000 93810142 13018000 0bd12100  .......B......!.
 09f0 13019000 0bd12100 1301a000 0bd12100  ......!.......!.
 0a00 b7090000 93890920 13018001 0bc02900  ....... ......).
 0a10 370a0000 130a0a22 0b400a00 13019001  7......".@......
 0a20 b7010000 93810106 0bc02100 0bf00c80  ..........!.....
 0a30 2b508001 0bf00e80 13011000 0b402800  +P...........@(.
 0a40 13012000 0b402800 13013000 0b402800  .. ..@(...0..@(.
 0a50 b70a0000 938a0a24 370b0000 130b0b26  .......$7......&
 0a60 eff0df9a b7010000 93810142 1301b000  ...........B....
 0a70 0bc12100 1301c000 0bc12100 1301d000  ..!.......!.....
 0a80 0bc12100 eff00ff9 0be40500 8b640600  ..!..........d..
 0a90 0be50600 eff01f8c 1301d001 b7010000  ................
 0aa0 93810106 0bc02100 0bf00e80 1301c001  ......!.........
 0ab0 b7010000 93810108 0bc02100 13018001  ..........!.....
 0ac0 b7010000 9381011e 0bc02100 2b5cbc00  ..........!.+\..
 0ad0 b7010000 93810128 0bd02100 67800000  .......(..!.g...
Contents of section .rodata.otbn.data:
 0000 930e944d 41bdbcdd 928fab15 f58997f3  ...MA...........
 0010 a70965cf 4b9e5a4d 345e9f9d 9efae928  ..e.K.ZM4^.....(
 0020 ffffffff ffffffff 00000000 ffffffff  ................
 0030 ffffffff ffffffff ffffffff feffffff  ................
 0040 03000000 02000000 02000000 02000000  ................
 0050 01000000 01000000 01000000 01000000  ................
 0060 2341d539 09f4bb53 2b05c621 6bdf0372  #A.9...S+..!k..r
 0070 ffffffff ffffffff ffffffff feffffff  ................
 0080 a04951f1 6163ac12 013c32fa 9620fc8d  .IQ.ac...<2.. ..
 0090 01000000 01000000 01000000 01000000  ................
 00a0 c7744c33 89455a71 e10b66f2 bf0be38f  .tL3.EZq..f.....
 00b0 94c9396a 4604995f 1981191f 2caec432  ..9jF.._....,..2
 00c0 a0f03921 e532df02 40472ac6 7c87a9d0  ..9!.2..@G*.|...
 00d0 5321696b e3cebd59 9c77f6f4 a23637bc  S!ik...Y.w...67.
 00e0 68040511 00000000 00000000 00000000  h...............
 00f0 00000000 00000000 00000000 00000000  ................
 0100 00000000 00000000 00000000 00000000  ................
 0110 00000000 00000000 00000000 00000000  ................
 0120 00000000 00000000 00000000 00000000  ................
 0130 00000000 00000000 00000000 00000000  ................
 0140 d4030000 00000000 00000000 00000000  ................
 0150 00000000 00000000 00000000 00000000  ................
 0160 00000000 00000000 00000000 00000000  ................
 0170 00000000 00000000 00000000 00000000  ................
 0180 00000000 00000000 00000000 00000000  ................
 0190 00000000 00000000 00000000 00000000  ................
 01a0 00000000 00000000 00000000 00000000  ................
 01b0 00000000 00000000 00000000 00000000  ................
 01c0 00000000 00000000 00000000 00000000  ................
 01d0 00000000 00000000 00000000 00000000  ................
 01e0 00000000 00000000 00000000 00000000  ................
 01f0 00000000 00000000 00000000 00000000  ................
 0200 00000000 00000000 00000000 00000000  ................
 0210 00000000 00000000 00000000 00000000  ................
 0220 00000000 00000000 00000000 00000000  ................
 0230 00000000 00000000 00000000 00000000  ................
 0240 00000000 00000000 00000000 00000000  ................
 0250 00000000 00000000 00000000 00000000  ................
 0260 00000000 00000000 00000000 00000000  ................
 0270 00000000 00000000 00000000 00000000  ................
 0280 00000000 00000000 00000000 00000000  ................
 0290 00000000 00000000 00000000 00000000  ................
 02a0 00000000 00000000 00000000 00000000  ................
 02b0 00000000 00000000 00000000 00000000  ................
 02c0 00000000 00000000 00000000 00000000  ................
 02d0 00000000 00000000 00000000 00000000  ................
 02e0 00000000 00000000 00000000 00000000  ................
 02f0 00000000 00000000 00000000 00000000  ................
 0300 00000000 00000000 00000000 00000000  ................
 0310 00000000 00000000 00000000 00000000  ................
 0320 00000000                             ....            

Disassembly of section .rodata.otbn.text:

00000000 <_otbn_local_app_otbn_sm2__imem_start>:
   0:	00000137          	lui	x2,0x0
   4:	14010113          	addi	x2,x2,320 # 140 <_otbn_local_app_otbn_sm2_mode>
   8:	00012103          	lw	x2,0(x2)
   c:	3d400193          	addi	x3,x0,980
  10:	02310863          	beq	x2,x3,40 <_otbn_local_app_otbn_sm2_random_keygen>
  14:	15b00193          	addi	x3,x0,347
  18:	04310a63          	beq	x2,x3,6c <_otbn_local_app_otbn_sm2_ecdsa_sign>
  1c:	72700193          	addi	x3,x0,1831
  20:	04310a63          	beq	x2,x3,74 <_otbn_local_app_otbn_sm2_ecdsa_verify>
  24:	5ec00193          	addi	x3,x0,1516
  28:	08310e63          	beq	x2,x3,c4 <_otbn_local_app_otbn_sm2_shared_key>
  2c:	5e800193          	addi	x3,x0,1512
  30:	06310663          	beq	x2,x3,9c <_otbn_local_app_otbn_sm2_sm2_valid_point>
  34:	c0001073          	unimp
  38:	c0001073          	unimp
  3c:	c0001073          	unimp

00000040 <_otbn_local_app_otbn_sm2_random_keygen>:
  40:	01ffeffb          	bn.xor         w31, w31, w31
  44:	0b1000ef          	jal	x1,8f4 <_otbn_local_app_otbn_sm2_sm2_get_k>
  48:	01400113          	addi	x2,x0,20
  4c:	00000a37          	lui	x20,0x0
  50:	0e0a0a13          	addi	x20,x20,224 # e0 <_otbn_local_app_otbn_sm2_rand1>
  54:	002a400b          	bn.lid         x2, 0(x20)
  58:	00000a37          	lui	x20,0x0
  5c:	160a0a13          	addi	x20,x20,352 # 160 <_otbn_local_app_otbn_sm2_d0>
  60:	002a500b          	bn.sid         x2, 0(x20)
  64:	4b8000ef          	jal	x1,51c <_otbn_local_app_otbn_sm2_p256_base_mult>
  68:	00000073          	ecall

0000006c <_otbn_local_app_otbn_sm2_ecdsa_sign>:
  6c:	738000ef          	jal	x1,7a4 <_otbn_local_app_otbn_sm2_sm2_sign>
  70:	00000073          	ecall

00000074 <_otbn_local_app_otbn_sm2_ecdsa_verify>:
  74:	00000ab7          	lui	x21,0x0
  78:	240a8a93          	addi	x21,x21,576 # 240 <_otbn_local_app_otbn_sm2_x>
  7c:	00000b37          	lui	x22,0x0
  80:	260b0b13          	addi	x22,x22,608 # 260 <_otbn_local_app_otbn_sm2_y>
  84:	528000ef          	jal	x1,5ac <_otbn_local_app_otbn_sm2_valid_point>
  88:	00051663          	bne	x10,x0,94 <_otbn_local_app_otbn_sm2_key_valid1>
  8c:	4f80006f          	jal	x0,584 <_otbn_local_app_otbn_sm2_p256_invalid_input>
  90:	c0001073          	unimp

00000094 <_otbn_local_app_otbn_sm2_key_valid1>:
  94:	0d5000ef          	jal	x1,968 <_otbn_local_app_otbn_sm2_sm2_verify>
  98:	00000073          	ecall

0000009c <_otbn_local_app_otbn_sm2_sm2_valid_point>:
  9c:	00000ab7          	lui	x21,0x0
  a0:	240a8a93          	addi	x21,x21,576 # 240 <_otbn_local_app_otbn_sm2_x>
  a4:	00000b37          	lui	x22,0x0
  a8:	260b0b13          	addi	x22,x22,608 # 260 <_otbn_local_app_otbn_sm2_y>
  ac:	500000ef          	jal	x1,5ac <_otbn_local_app_otbn_sm2_valid_point>
  b0:	00051663          	bne	x10,x0,bc <_otbn_local_app_otbn_sm2_key_valid5>
  b4:	4d00006f          	jal	x0,584 <_otbn_local_app_otbn_sm2_p256_invalid_input>
  b8:	c0001073          	unimp

000000bc <_otbn_local_app_otbn_sm2_key_valid5>:
  bc:	4dc0006f          	jal	x0,598 <_otbn_local_app_otbn_sm2_valid_point_input>
  c0:	00000073          	ecall

000000c4 <_otbn_local_app_otbn_sm2_shared_key>:
  c4:	00000ab7          	lui	x21,0x0
  c8:	240a8a93          	addi	x21,x21,576 # 240 <_otbn_local_app_otbn_sm2_x>
  cc:	00000b37          	lui	x22,0x0
  d0:	260b0b13          	addi	x22,x22,608 # 260 <_otbn_local_app_otbn_sm2_y>
  d4:	4d8000ef          	jal	x1,5ac <_otbn_local_app_otbn_sm2_valid_point>
  d8:	00051663          	bne	x10,x0,e4 <_otbn_local_app_otbn_sm2_key_valid2>
  dc:	4a80006f          	jal	x0,584 <_otbn_local_app_otbn_sm2_p256_invalid_input>
  e0:	c0001073          	unimp

000000e4 <_otbn_local_app_otbn_sm2_key_valid2>:
  e4:	548000ef          	jal	x1,62c <_otbn_local_app_otbn_sm2_sm2_shared_key>
  e8:	00000073          	ecall

000000ec <_otbn_local_app_otbn_sm2_trigger_fault_if_fg0_z>:
  ec:	7c001173          	csrrw	x2,0x7c0,x0
  f0:	00817113          	andi	x2,x2,8
  f4:	00315113          	srli	x2,x2,0x3
  f8:	40200133          	sub	x2,x0,x2
  fc:	01f00193          	addi	x3,x0,31
 100:	0031400b          	bn.lid         x3, 0(x2)
 104:	01ffeffb          	bn.xor         w31, w31, w31
 108:	00008067          	jalr	x0,0(x1)

0000010c <_otbn_local_app_otbn_sm2_p256_reduce>:
 10c:	ff3a7afb          	bn.rshi        w21, w20, w19 >> 255
 110:	01ca903b          	bn.mulqacc.z   w21.0, w28.0, 0
 114:	03caa03b          	bn.mulqacc     w21.1, w28.0, 64
 118:	49caabbb          	bn.mulqacc.so  w23.l, w21.0, w28.1, 64
 11c:	05ca803b          	bn.mulqacc     w21.2, w28.0, 0
 120:	0bca803b          	bn.mulqacc     w21.1, w28.1, 0
 124:	11ca803b          	bn.mulqacc     w21.0, w28.2, 0
 128:	07caa03b          	bn.mulqacc     w21.3, w28.0, 64
 12c:	0dcaa03b          	bn.mulqacc     w21.2, w28.1, 64
 130:	13caa03b          	bn.mulqacc     w21.1, w28.2, 64
 134:	79caabbb          	bn.mulqacc.so  w23.u, w21.0, w28.3, 64
 138:	0fca803b          	bn.mulqacc     w21.3, w28.1, 0
 13c:	15ca803b          	bn.mulqacc     w21.2, w28.2, 0
 140:	1bca803b          	bn.mulqacc     w21.1, w28.3, 0
 144:	17caa03b          	bn.mulqacc     w21.3, w28.2, 64
 148:	5dcaac3b          	bn.mulqacc.so  w24.l, w21.2, w28.3, 64
 14c:	7fca8c3b          	bn.mulqacc.so  w24.u, w21.3, w28.3, 0
 150:	01fa0a2b          	bn.add         w20, w20, w31
 154:	ff4ffcfb          	bn.rshi        w25, w31, w20 >> 255
 158:	015c0c2b          	bn.add         w24, w24, w21
 15c:	01fcacab          	bn.addc        w25, w25, w31
 160:	016c0c2b          	bn.add         w24, w24, w22
 164:	01fcacab          	bn.addc        w25, w25, w31
 168:	018cfafb          	bn.rshi        w21, w25, w24 >> 1
 16c:	015e903b          	bn.mulqacc.z   w29.0, w21.0, 0
 170:	035ea03b          	bn.mulqacc     w29.1, w21.0, 64
 174:	495eab3b          	bn.mulqacc.so  w22.l, w29.0, w21.1, 64
 178:	055e803b          	bn.mulqacc     w29.2, w21.0, 0
 17c:	0b5e803b          	bn.mulqacc     w29.1, w21.1, 0
 180:	115e803b          	bn.mulqacc     w29.0, w21.2, 0
 184:	075ea03b          	bn.mulqacc     w29.3, w21.0, 64
 188:	0d5ea03b          	bn.mulqacc     w29.2, w21.1, 64
 18c:	135ea03b          	bn.mulqacc     w29.1, w21.2, 64
 190:	795eab3b          	bn.mulqacc.so  w22.u, w29.0, w21.3, 64
 194:	0f5e803b          	bn.mulqacc     w29.3, w21.1, 0
 198:	155e803b          	bn.mulqacc     w29.2, w21.2, 0
 19c:	1b5e803b          	bn.mulqacc     w29.1, w21.3, 0
 1a0:	175ea03b          	bn.mulqacc     w29.3, w21.2, 64
 1a4:	5d5eabbb          	bn.mulqacc.so  w23.l, w29.2, w21.3, 64
 1a8:	7f5e8bbb          	bn.mulqacc.so  w23.u, w29.3, w21.3, 0
 1ac:	01fb8bab          	bn.add         w23, w23, w31
 1b0:	01699b2b          	bn.sub         w22, w19, w22
 1b4:	017a3a2b          	bn.subb        w20, w20, w23
 1b8:	05fe8a8b          	bn.sel         w21, w29, w31, l
 1bc:	015b1aab          	bn.sub         w21, w22, w21
 1c0:	01fad9ab          	bn.addm        w19, w21, w31
 1c4:	00008067          	jalr	x0,0(x1)

000001c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>:
 1c8:	019c103b          	bn.mulqacc.z   w24.0, w25.0, 0
 1cc:	039c203b          	bn.mulqacc     w24.1, w25.0, 64
 1d0:	499c29bb          	bn.mulqacc.so  w19.l, w24.0, w25.1, 64
 1d4:	059c003b          	bn.mulqacc     w24.2, w25.0, 0
 1d8:	0b9c003b          	bn.mulqacc     w24.1, w25.1, 0
 1dc:	119c003b          	bn.mulqacc     w24.0, w25.2, 0
 1e0:	079c203b          	bn.mulqacc     w24.3, w25.0, 64
 1e4:	0d9c203b          	bn.mulqacc     w24.2, w25.1, 64
 1e8:	139c203b          	bn.mulqacc     w24.1, w25.2, 64
 1ec:	799c29bb          	bn.mulqacc.so  w19.u, w24.0, w25.3, 64
 1f0:	0f9c003b          	bn.mulqacc     w24.3, w25.1, 0
 1f4:	159c003b          	bn.mulqacc     w24.2, w25.2, 0
 1f8:	1b9c003b          	bn.mulqacc     w24.1, w25.3, 0
 1fc:	179c203b          	bn.mulqacc     w24.3, w25.2, 64
 200:	5d9c2a3b          	bn.mulqacc.so  w20.l, w24.2, w25.3, 64
 204:	7f9c0a3b          	bn.mulqacc.so  w20.u, w24.3, w25.3, 0
 208:	03fe0b0b          	bn.sel         w22, w28, w31, m
 20c:	f01ff0ef          	jal	x1,10c <_otbn_local_app_otbn_sm2_p256_reduce>
 210:	00008067          	jalr	x0,0(x1)

00000214 <_otbn_local_app_otbn_sm2_proj_add>:
 214:	0005ec0b          	bn.mov         w24, w11
 218:	00046c8b          	bn.mov         w25, w8
 21c:	fadff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 220:	0009e70b          	bn.mov         w14, w19
 224:	00066c0b          	bn.mov         w24, w12
 228:	0004ec8b          	bn.mov         w25, w9
 22c:	f9dff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 230:	0009e78b          	bn.mov         w15, w19
 234:	0006ec0b          	bn.mov         w24, w13
 238:	00056c8b          	bn.mov         w25, w10
 23c:	f8dff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 240:	0009e80b          	bn.mov         w16, w19
 244:	00c5d8ab          	bn.addm        w17, w11, w12
 248:	0094592b          	bn.addm        w18, w8, w9
 24c:	0008ec0b          	bn.mov         w24, w17
 250:	00096c8b          	bn.mov         w25, w18
 254:	f75ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 258:	00f7592b          	bn.addm        w18, w14, w15
 25c:	4129d8ab          	bn.subm        w17, w19, w18
 260:	00d6592b          	bn.addm        w18, w12, w13
 264:	00a4d9ab          	bn.addm        w19, w9, w10
 268:	00096c0b          	bn.mov         w24, w18
 26c:	0009ec8b          	bn.mov         w25, w19
 270:	f59ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 274:	0009e90b          	bn.mov         w18, w19
 278:	0107d9ab          	bn.addm        w19, w15, w16
 27c:	4139592b          	bn.subm        w18, w18, w19
 280:	00d5d9ab          	bn.addm        w19, w11, w13
 284:	00a4562b          	bn.addm        w12, w8, w10
 288:	0009ec0b          	bn.mov         w24, w19
 28c:	00066c8b          	bn.mov         w25, w12
 290:	f39ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 294:	0009e58b          	bn.mov         w11, w19
 298:	0107562b          	bn.addm        w12, w14, w16
 29c:	40c5d62b          	bn.subm        w12, w11, w12
 2a0:	000dec0b          	bn.mov         w24, w27
 2a4:	00086c8b          	bn.mov         w25, w16
 2a8:	f21ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 2ac:	413655ab          	bn.subm        w11, w12, w19
 2b0:	00b5d6ab          	bn.addm        w13, w11, w11
 2b4:	00d5d5ab          	bn.addm        w11, w11, w13
 2b8:	40b7d6ab          	bn.subm        w13, w15, w11
 2bc:	00b7d5ab          	bn.addm        w11, w15, w11
 2c0:	000dec0b          	bn.mov         w24, w27
 2c4:	00066c8b          	bn.mov         w25, w12
 2c8:	f01ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 2cc:	010857ab          	bn.addm        w15, w16, w16
 2d0:	0107d82b          	bn.addm        w16, w15, w16
 2d4:	4109d62b          	bn.subm        w12, w19, w16
 2d8:	40e6562b          	bn.subm        w12, w12, w14
 2dc:	00c657ab          	bn.addm        w15, w12, w12
 2e0:	00c7d62b          	bn.addm        w12, w15, w12
 2e4:	00e757ab          	bn.addm        w15, w14, w14
 2e8:	00e7d72b          	bn.addm        w14, w15, w14
 2ec:	4107572b          	bn.subm        w14, w14, w16
 2f0:	00096c0b          	bn.mov         w24, w18
 2f4:	00066c8b          	bn.mov         w25, w12
 2f8:	ed1ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 2fc:	0009e78b          	bn.mov         w15, w19
 300:	00076c0b          	bn.mov         w24, w14
 304:	00066c8b          	bn.mov         w25, w12
 308:	ec1ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 30c:	0009e80b          	bn.mov         w16, w19
 310:	0005ec0b          	bn.mov         w24, w11
 314:	0006ec8b          	bn.mov         w25, w13
 318:	eb1ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 31c:	0109d62b          	bn.addm        w12, w19, w16
 320:	0008ec0b          	bn.mov         w24, w17
 324:	0005ec8b          	bn.mov         w25, w11
 328:	ea1ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 32c:	40f9d5ab          	bn.subm        w11, w19, w15
 330:	00096c0b          	bn.mov         w24, w18
 334:	0006ec8b          	bn.mov         w25, w13
 338:	e91ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 33c:	0009e68b          	bn.mov         w13, w19
 340:	0008ec0b          	bn.mov         w24, w17
 344:	00076c8b          	bn.mov         w25, w14
 348:	e81ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 34c:	0136d6ab          	bn.addm        w13, w13, w19
 350:	00008067          	jalr	x0,0(x1)

00000354 <_otbn_local_app_otbn_sm2_proj_to_affine>:
 354:	0005600b          	bn.mov         w0, w10
 358:	02c000ef          	jal	x1,384 <_otbn_local_app_otbn_sm2_mod_inv>
 35c:	0000e70b          	bn.mov         w14, w1
 360:	00076c0b          	bn.mov         w24, w14
 364:	00046c8b          	bn.mov         w25, w8
 368:	e61ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 36c:	0009e58b          	bn.mov         w11, w19
 370:	00076c0b          	bn.mov         w24, w14
 374:	0004ec8b          	bn.mov         w25, w9
 378:	e51ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 37c:	0009e60b          	bn.mov         w12, w19
 380:	00008067          	jalr	x0,0(x1)

00000384 <_otbn_local_app_otbn_sm2_mod_inv>:
 384:	0000710b          	bn.wsrr        w2, mod
 388:	4021412b          	bn.subi        w2, w2, 2
 38c:	001fc0ab          	bn.addi        w1, w31, 1
 390:	00d4107b          	loopi          256, 14
 394:	0000ec0b          	bn.mov         w24, w1
 398:	0000ec8b          	bn.mov         w25, w1
 39c:	e2dff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 3a0:	0009e18b          	bn.mov         w3, w19
 3a4:	0021012b          	bn.add         w2, w2, w2
 3a8:	0030808b          	bn.sel         w1, w1, w3, c
 3ac:	7c002173          	csrrs	x2,0x7c0,x0
 3b0:	00117113          	andi	x2,x2,1
 3b4:	00010a63          	beq	x2,x0,3c8 <_otbn_local_app_otbn_sm2_nomul>
 3b8:	0001ec0b          	bn.mov         w24, w3
 3bc:	00006c8b          	bn.mov         w25, w0
 3c0:	e09ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 3c4:	0009e08b          	bn.mov         w1, w19

000003c8 <_otbn_local_app_otbn_sm2_nomul>:
 3c8:	00000013          	addi	x0,x0,0
 3cc:	00008067          	jalr	x0,0(x1)

000003d0 <_otbn_local_app_otbn_sm2_fetch_proj_randomize>:
 3d0:	001fc82b          	bn.addi        w16, w31, 1
 3d4:	00aac00b          	bn.lid         x10, 0(x21)
 3d8:	00086c8b          	bn.mov         w25, w16
 3dc:	dedff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 3e0:	0009e70b          	bn.mov         w14, w19
 3e4:	00ab400b          	bn.lid         x10, 0(x22)
 3e8:	00086c8b          	bn.mov         w25, w16
 3ec:	dddff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 3f0:	0009e78b          	bn.mov         w15, w19
 3f4:	00008067          	jalr	x0,0(x1)

000003f8 <_otbn_local_app_otbn_sm2_proj_double>:
 3f8:	0004658b          	bn.mov         w11, w8
 3fc:	0004e60b          	bn.mov         w12, w9
 400:	0005668b          	bn.mov         w13, w10
 404:	e11ff0ef          	jal	x1,214 <_otbn_local_app_otbn_sm2_proj_add>
 408:	00008067          	jalr	x0,0(x1)

0000040c <_otbn_local_app_otbn_sm2_scalar_mult_int>:
 40c:	01ffeffb          	bn.xor         w31, w31, w31
 410:	01d00113          	addi	x2,x0,29
 414:	000001b7          	lui	x3,0x0
 418:	02018193          	addi	x3,x3,32 # 20 <_otbn_local_app_otbn_sm2_p256_p>
 41c:	0021c00b          	bn.lid         x2, 0(x3)
 420:	800ef00b          	bn.wsrw        mod, w29
 424:	01c00113          	addi	x2,x0,28
 428:	000001b7          	lui	x3,0x0
 42c:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_otbn_sm2_random_keygen>
 430:	0021c00b          	bn.lid         x2, 0(x3)
 434:	01b00113          	addi	x2,x0,27
 438:	000001b7          	lui	x3,0x0
 43c:	00018193          	addi	x3,x3,0 # 0 <_otbn_local_app_otbn_sm2__imem_start>
 440:	0021c00b          	bn.lid         x2, 0(x3)
 444:	01800513          	addi	x10,x0,24
 448:	f89ff0ef          	jal	x1,3d0 <_otbn_local_app_otbn_sm2_fetch_proj_randomize>
 44c:	0007640b          	bn.mov         w8, w14
 450:	0007e48b          	bn.mov         w9, w15
 454:	0008650b          	bn.mov         w10, w16
 458:	fa1ff0ef          	jal	x1,3f8 <_otbn_local_app_otbn_sm2_proj_double>
 45c:	0005e20b          	bn.mov         w4, w11
 460:	0006628b          	bn.mov         w5, w12
 464:	0006e30b          	bn.mov         w6, w13
 468:	000fe40b          	bn.mov         w8, w31
 46c:	001fc4ab          	bn.addi        w9, w31, 1
 470:	000fe50b          	bn.mov         w10, w31
 474:	4000b0fb          	bn.rshi        w1, w1, w0 >> 64
 478:	41f0307b          	bn.rshi        w0, w0, w31 >> 64
 47c:	4021b1fb          	bn.rshi        w3, w3, w2 >> 64
 480:	41f1317b          	bn.rshi        w2, w2, w31 >> 64
 484:	0215107b          	loopi          320, 34
 488:	f71ff0ef          	jal	x1,3f8 <_otbn_local_app_otbn_sm2_proj_double>
 48c:	f45ff0ef          	jal	x1,3d0 <_otbn_local_app_otbn_sm2_fetch_proj_randomize>
 490:	0030ea7b          	bn.xor         w20, w1, w3
 494:	0247040b          	bn.sel         w8, w14, w4, m
 498:	0257848b          	bn.sel         w9, w15, w5, m
 49c:	0268050b          	bn.sel         w10, w16, w6, m
 4a0:	0005e38b          	bn.mov         w7, w11
 4a4:	00066d0b          	bn.mov         w26, w12
 4a8:	0006ef0b          	bn.mov         w30, w13
 4ac:	d69ff0ef          	jal	x1,214 <_otbn_local_app_otbn_sm2_proj_add>
 4b0:	0030ca7b          	bn.or          w20, w1, w3
 4b4:	0275840b          	bn.sel         w8, w11, w7, m
 4b8:	03a6048b          	bn.sel         w9, w12, w26, m
 4bc:	03e6850b          	bn.sel         w10, w13, w30, m
 4c0:	fe00f0fb          	bn.rshi        w1, w1, w0 >> 255
 4c4:	fff0707b          	bn.rshi        w0, w0, w31 >> 255
 4c8:	fe21f1fb          	bn.rshi        w3, w3, w2 >> 255
 4cc:	fff1717b          	bn.rshi        w2, w2, w31 >> 255
 4d0:	000fe58b          	bn.mov         w11, w31
 4d4:	000fe60b          	bn.mov         w12, w31
 4d8:	000fe68b          	bn.mov         w13, w31
 4dc:	000fe38b          	bn.mov         w7, w31
 4e0:	00026c0b          	bn.mov         w24, w4
 4e4:	0003ec8b          	bn.mov         w25, w7
 4e8:	ce1ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 4ec:	0009e20b          	bn.mov         w4, w19
 4f0:	0002ec0b          	bn.mov         w24, w5
 4f4:	0003ec8b          	bn.mov         w25, w7
 4f8:	cd1ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 4fc:	0009e28b          	bn.mov         w5, w19
 500:	00036c0b          	bn.mov         w24, w6
 504:	0003ec8b          	bn.mov         w25, w7
 508:	cc1ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 50c:	0009e30b          	bn.mov         w6, w19
 510:	01f5100b          	bn.cmp         w10, w31
 514:	bd9ff0ef          	jal	x1,ec <_otbn_local_app_otbn_sm2_trigger_fault_if_fg0_z>
 518:	00008067          	jalr	x0,0(x1)

0000051c <_otbn_local_app_otbn_sm2_p256_base_mult>:
 51c:	00000837          	lui	x16,0x0
 520:	16080813          	addi	x16,x16,352 # 160 <_otbn_local_app_otbn_sm2_d0>
 524:	00000113          	addi	x2,x0,0
 528:	0028410b          	bn.lid         x2, 0(x16++)
 52c:	00100113          	addi	x2,x0,1
 530:	0028400b          	bn.lid         x2, 0(x16)
 534:	00000837          	lui	x16,0x0
 538:	1a080813          	addi	x16,x16,416 # 1a0 <_otbn_local_app_otbn_sm2_d1>
 53c:	00200113          	addi	x2,x0,2
 540:	0028410b          	bn.lid         x2, 0(x16++)
 544:	00300113          	addi	x2,x0,3
 548:	0028400b          	bn.lid         x2, 0(x16)
 54c:	00000ab7          	lui	x21,0x0
 550:	0a0a8a93          	addi	x21,x21,160 # a0 <_otbn_local_app_otbn_sm2_p256_gx>
 554:	00000b37          	lui	x22,0x0
 558:	0c0b0b13          	addi	x22,x22,192 # c0 <_otbn_local_app_otbn_sm2_p256_gy>
 55c:	eb1ff0ef          	jal	x1,40c <_otbn_local_app_otbn_sm2_scalar_mult_int>
 560:	df5ff0ef          	jal	x1,354 <_otbn_local_app_otbn_sm2_proj_to_affine>
 564:	00b00113          	addi	x2,x0,11
 568:	00000ab7          	lui	x21,0x0
 56c:	240a8a93          	addi	x21,x21,576 # 240 <_otbn_local_app_otbn_sm2_x>
 570:	002ad08b          	bn.sid         x2++, 0(x21)
 574:	00000b37          	lui	x22,0x0
 578:	260b0b13          	addi	x22,x22,608 # 260 <_otbn_local_app_otbn_sm2_y>
 57c:	002b500b          	bn.sid         x2, 0(x22)
 580:	00008067          	jalr	x0,0(x1)

00000584 <_otbn_local_app_otbn_sm2_p256_invalid_input>:
 584:	00000137          	lui	x2,0x0
 588:	32010113          	addi	x2,x2,800 # 320 <_otbn_local_app_otbn_sm2_ok>
 58c:	1d400193          	addi	x3,x0,468
 590:	00312023          	sw	x3,0(x2)
 594:	00000073          	ecall

00000598 <_otbn_local_app_otbn_sm2_valid_point_input>:
 598:	00000137          	lui	x2,0x0
 59c:	32010113          	addi	x2,x2,800 # 320 <_otbn_local_app_otbn_sm2_ok>
 5a0:	73900193          	addi	x3,x0,1849
 5a4:	00312023          	sw	x3,0(x2)
 5a8:	00000073          	ecall

000005ac <_otbn_local_app_otbn_sm2_valid_point>:
 5ac:	01ffeffb          	bn.xor         w31, w31, w31
 5b0:	01d00113          	addi	x2,x0,29
 5b4:	000001b7          	lui	x3,0x0
 5b8:	02018193          	addi	x3,x3,32 # 20 <_otbn_local_app_otbn_sm2_p256_p>
 5bc:	0021c00b          	bn.lid         x2, 0(x3)
 5c0:	800ef00b          	bn.wsrw        mod, w29
 5c4:	01c00113          	addi	x2,x0,28
 5c8:	000001b7          	lui	x3,0x0
 5cc:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_otbn_sm2_random_keygen>
 5d0:	0021c00b          	bn.lid         x2, 0(x3)
 5d4:	01b00113          	addi	x2,x0,27
 5d8:	000001b7          	lui	x3,0x0
 5dc:	00018193          	addi	x3,x3,0 # 0 <_otbn_local_app_otbn_sm2__imem_start>
 5e0:	0021c00b          	bn.lid         x2, 0(x3)
 5e4:	01a00513          	addi	x10,x0,26
 5e8:	00aac00b          	bn.lid         x10, 0(x21)
 5ec:	000d6c0b          	bn.mov         w24, w26
 5f0:	000d6c8b          	bn.mov         w25, w26
 5f4:	bd5ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 5f8:	003fcc2b          	bn.addi        w24, w31, 3
 5fc:	4189dc2b          	bn.subm        w24, w19, w24
 600:	000d6c8b          	bn.mov         w25, w26
 604:	bc5ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 608:	01b9dd2b          	bn.addm        w26, w19, w27
 60c:	01800513          	addi	x10,x0,24
 610:	00ab400b          	bn.lid         x10, 0(x22)
 614:	000c6c8b          	bn.mov         w25, w24
 618:	bb1ff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 61c:	01a9900b          	bn.cmp         w19, w26
 620:	7c001573          	csrrw	x10,0x7c0,x0
 624:	00857513          	andi	x10,x10,8
 628:	00008067          	jalr	x0,0(x1)

0000062c <_otbn_local_app_otbn_sm2_sm2_shared_key>:
 62c:	01ffeffb          	bn.xor         w31, w31, w31
 630:	00000837          	lui	x16,0x0
 634:	16080813          	addi	x16,x16,352 # 160 <_otbn_local_app_otbn_sm2_d0>
 638:	00000113          	addi	x2,x0,0
 63c:	0028410b          	bn.lid         x2, 0(x16++)
 640:	00100113          	addi	x2,x0,1
 644:	0028400b          	bn.lid         x2, 0(x16)
 648:	00000837          	lui	x16,0x0
 64c:	1a080813          	addi	x16,x16,416 # 1a0 <_otbn_local_app_otbn_sm2_d1>
 650:	00200113          	addi	x2,x0,2
 654:	0028410b          	bn.lid         x2, 0(x16++)
 658:	00300113          	addi	x2,x0,3
 65c:	0028400b          	bn.lid         x2, 0(x16)
 660:	00000ab7          	lui	x21,0x0
 664:	240a8a93          	addi	x21,x21,576 # 240 <_otbn_local_app_otbn_sm2_x>
 668:	00000b37          	lui	x22,0x0
 66c:	260b0b13          	addi	x22,x22,608 # 260 <_otbn_local_app_otbn_sm2_y>
 670:	d9dff0ef          	jal	x1,40c <_otbn_local_app_otbn_sm2_scalar_mult_int>
 674:	000fc12b          	bn.addi        w2, w31, 0
 678:	4024542b          	bn.subm        w8, w8, w2
 67c:	cd9ff0ef          	jal	x1,354 <_otbn_local_app_otbn_sm2_proj_to_affine>
 680:	01f00113          	addi	x2,x0,31
 684:	00000237          	lui	x4,0x0
 688:	26020213          	addi	x4,x4,608 # 260 <_otbn_local_app_otbn_sm2_y>
 68c:	0022500b          	bn.sid         x2, 0(x4)
 690:	00b00193          	addi	x3,x0,11
 694:	00000237          	lui	x4,0x0
 698:	24020213          	addi	x4,x4,576 # 240 <_otbn_local_app_otbn_sm2_x>
 69c:	0032500b          	bn.sid         x3, 0(x4)
 6a0:	00008067          	jalr	x0,0(x1)

000006a4 <_otbn_local_app_otbn_sm2_arithmetic_to_boolean_mod>:
 6a4:	0009ec0b          	bn.mov         w24, w19
 6a8:	0005ec8b          	bn.mov         w25, w11
 6ac:	0009e90b          	bn.mov         w18, w19
 6b0:	000fe98b          	bn.mov         w19, w31
 6b4:	000fe60b          	bn.mov         w12, w31
 6b8:	040000ef          	jal	x1,6f8 <_otbn_local_app_otbn_sm2_arithmetic_to_boolean>
 6bc:	000a6d0b          	bn.mov         w26, w20
 6c0:	000aed8b          	bn.mov         w27, w21
 6c4:	000c690b          	bn.mov         w18, w24
 6c8:	000fe98b          	bn.mov         w19, w31
 6cc:	000ce58b          	bn.mov         w11, w25
 6d0:	000fe60b          	bn.mov         w12, w31
 6d4:	00007e8b          	bn.wsrr        w29, mod
 6d8:	0026462b          	bn.addi        w12, w12, 2
 6dc:	01d595ab          	bn.sub         w11, w11, w29
 6e0:	01f6362b          	bn.subb        w12, w12, w31
 6e4:	014000ef          	jal	x1,6f8 <_otbn_local_app_otbn_sm2_arithmetic_to_boolean>
 6e8:	000c698b          	bn.mov         w19, w24
 6ec:	01fa900b          	bn.cmp         w21, w31
 6f0:	07aa0a0b          	bn.sel         w20, w20, w26, z
 6f4:	00008067          	jalr	x0,0(x1)

000006f8 <_otbn_local_app_otbn_sm2_arithmetic_to_boolean>:
 6f8:	01f9f9fb          	bn.rshi        w19, w19, w31 >> 1
 6fc:	ff3ff9fb          	bn.rshi        w19, w31, w19 >> 255
 700:	01f6767b          	bn.rshi        w12, w12, w31 >> 1
 704:	fecff67b          	bn.rshi        w12, w31, w12 >> 255
 708:	001fc0ab          	bn.addi        w1, w31, 1
 70c:	001fc12b          	bn.addi        w2, w31, 1
 710:	fe2ff17b          	bn.rshi        w2, w31, w2 >> 255
 714:	001081ab          	bn.add         w3, w1, w1
 718:	0021222b          	bn.addc        w4, w2, w2
 71c:	01f2727b          	bn.rshi        w4, w4, w31 >> 1
 720:	fe4ff27b          	bn.rshi        w4, w31, w4 >> 255
 724:	0120ea7b          	bn.xor         w20, w1, w18
 728:	01316afb          	bn.xor         w21, w2, w19
 72c:	0140a2fb          	bn.and         w5, w1, w20
 730:	0151237b          	bn.and         w6, w2, w21
 734:	00b1ea7b          	bn.xor         w20, w3, w11
 738:	00c26afb          	bn.xor         w21, w4, w12
 73c:	0140e0fb          	bn.xor         w1, w1, w20
 740:	0151617b          	bn.xor         w2, w2, w21
 744:	0120a0fb          	bn.and         w1, w1, w18
 748:	0131217b          	bn.and         w2, w2, w19
 74c:	0012e2fb          	bn.xor         w5, w5, w1
 750:	0023637b          	bn.xor         w6, w6, w2
 754:	00b1a0fb          	bn.and         w1, w3, w11
 758:	00c2217b          	bn.and         w2, w4, w12
 75c:	0012e2fb          	bn.xor         w5, w5, w1
 760:	0023637b          	bn.xor         w6, w6, w2
 764:	00b4107b          	loopi          256, 12
 768:	0121a0fb          	bn.and         w1, w3, w18
 76c:	0132217b          	bn.and         w2, w4, w19
 770:	0050e0fb          	bn.xor         w1, w1, w5
 774:	0061617b          	bn.xor         w2, w2, w6
 778:	00b1a1fb          	bn.and         w3, w3, w11
 77c:	00c2227b          	bn.and         w4, w4, w12
 780:	0030e0fb          	bn.xor         w1, w1, w3
 784:	0041617b          	bn.xor         w2, w2, w4
 788:	001081ab          	bn.add         w3, w1, w1
 78c:	0021222b          	bn.addc        w4, w2, w2
 790:	01f2727b          	bn.rshi        w4, w4, w31 >> 1
 794:	fe4ff27b          	bn.rshi        w4, w31, w4 >> 255
 798:	003a6a7b          	bn.xor         w20, w20, w3
 79c:	004aeafb          	bn.xor         w21, w21, w4
 7a0:	00008067          	jalr	x0,0(x1)

000007a4 <_otbn_local_app_otbn_sm2_sm2_sign>:
 7a4:	01ffeffb          	bn.xor         w31, w31, w31
 7a8:	14c000ef          	jal	x1,8f4 <_otbn_local_app_otbn_sm2_sm2_get_k>
 7ac:	01400113          	addi	x2,x0,20
 7b0:	000001b7          	lui	x3,0x0
 7b4:	0e018193          	addi	x3,x3,224 # e0 <_otbn_local_app_otbn_sm2_rand1>
 7b8:	0021c00b          	bn.lid         x2, 0(x3)
 7bc:	000a600b          	bn.mov         w0, w20
 7c0:	000fe08b          	bn.mov         w1, w31
 7c4:	000fe10b          	bn.mov         w2, w31
 7c8:	000fe18b          	bn.mov         w3, w31
 7cc:	00000ab7          	lui	x21,0x0
 7d0:	0a0a8a93          	addi	x21,x21,160 # a0 <_otbn_local_app_otbn_sm2_p256_gx>
 7d4:	00000b37          	lui	x22,0x0
 7d8:	0c0b0b13          	addi	x22,x22,192 # c0 <_otbn_local_app_otbn_sm2_p256_gy>
 7dc:	c31ff0ef          	jal	x1,40c <_otbn_local_app_otbn_sm2_scalar_mult_int>
 7e0:	b75ff0ef          	jal	x1,354 <_otbn_local_app_otbn_sm2_proj_to_affine>
 7e4:	01800113          	addi	x2,x0,24
 7e8:	000001b7          	lui	x3,0x0
 7ec:	1e018193          	addi	x3,x3,480 # 1e0 <_otbn_local_app_otbn_sm2_msg>
 7f0:	0021c00b          	bn.lid         x2, 0(x3)
 7f4:	0005ec8b          	bn.mov         w25, w11
 7f8:	01d00113          	addi	x2,x0,29
 7fc:	000001b7          	lui	x3,0x0
 800:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_otbn_sm2_p256_n>
 804:	0021c00b          	bn.lid         x2, 0(x3)
 808:	800ef00b          	bn.wsrw        mod, w29
 80c:	01c00113          	addi	x2,x0,28
 810:	000001b7          	lui	x3,0x0
 814:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_sm2_p256_u_n>
 818:	0021c00b          	bn.lid         x2, 0(x3)
 81c:	019c532b          	bn.addm        w6, w24, w25
 820:	00500113          	addi	x2,x0,5
 824:	000001b7          	lui	x3,0x0
 828:	16018193          	addi	x3,x3,352 # 160 <_otbn_local_app_otbn_sm2_d0>
 82c:	0021c00b          	bn.lid         x2, 0(x3)
 830:	0012c02b          	bn.addi        w0, w5, 1
 834:	b51ff0ef          	jal	x1,384 <_otbn_local_app_otbn_sm2_mod_inv>
 838:	00100113          	addi	x2,x0,1
 83c:	00000a37          	lui	x20,0x0
 840:	3a0a0a13          	addi	x20,x20,928 # 3a0 <_otbn_local_app_otbn_sm2_mod_inv+0x1c>
 844:	002a500b          	bn.sid         x2, 0(x20)
 848:	00036c0b          	bn.mov         w24, w6
 84c:	0002ec8b          	bn.mov         w25, w5
 850:	0d4000ef          	jal	x1,924 <_otbn_local_app_otbn_sm2_mul256_w24xw25>
 854:	000de98b          	bn.mov         w19, w27
 858:	000d6a0b          	bn.mov         w20, w26
 85c:	01d00113          	addi	x2,x0,29
 860:	000001b7          	lui	x3,0x0
 864:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_otbn_sm2_p256_n>
 868:	0021c00b          	bn.lid         x2, 0(x3)
 86c:	01c00113          	addi	x2,x0,28
 870:	000001b7          	lui	x3,0x0
 874:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_sm2_p256_u_n>
 878:	0021c00b          	bn.lid         x2, 0(x3)
 87c:	03fe0b0b          	bn.sel         w22, w28, w31, m
 880:	88dff0ef          	jal	x1,10c <_otbn_local_app_otbn_sm2_p256_reduce>
 884:	01400113          	addi	x2,x0,20
 888:	000001b7          	lui	x3,0x0
 88c:	0e018193          	addi	x3,x3,224 # e0 <_otbn_local_app_otbn_sm2_rand1>
 890:	0021c00b          	bn.lid         x2, 0(x3)
 894:	413a5c2b          	bn.subm        w24, w20, w19
 898:	01900113          	addi	x2,x0,25
 89c:	000001b7          	lui	x3,0x0
 8a0:	3a018193          	addi	x3,x3,928 # 3a0 <_otbn_local_app_otbn_sm2_mod_inv+0x1c>
 8a4:	0021c00b          	bn.lid         x2, 0(x3)
 8a8:	01d00113          	addi	x2,x0,29
 8ac:	000001b7          	lui	x3,0x0
 8b0:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_otbn_sm2_p256_n>
 8b4:	0021c00b          	bn.lid         x2, 0(x3)
 8b8:	01c00113          	addi	x2,x0,28
 8bc:	000001b7          	lui	x3,0x0
 8c0:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_sm2_p256_u_n>
 8c4:	0021c00b          	bn.lid         x2, 0(x3)
 8c8:	800ef00b          	bn.wsrw        mod, w29
 8cc:	8fdff0ef          	jal	x1,1c8 <_otbn_local_app_otbn_sm2_mod_mul_256x256>
 8d0:	00000a37          	lui	x20,0x0
 8d4:	220a0a13          	addi	x20,x20,544 # 220 <_otbn_local_app_otbn_sm2_s>
 8d8:	01300113          	addi	x2,x0,19
 8dc:	002a500b          	bn.sid         x2, 0(x20)
 8e0:	00000a37          	lui	x20,0x0
 8e4:	200a0a13          	addi	x20,x20,512 # 200 <_otbn_local_app_otbn_sm2_r>
 8e8:	00600113          	addi	x2,x0,6
 8ec:	002a500b          	bn.sid         x2, 0(x20)
 8f0:	00008067          	jalr	x0,0(x1)

000008f4 <_otbn_local_app_otbn_sm2_sm2_get_k>:
 8f4:	01d00113          	addi	x2,x0,29
 8f8:	000001b7          	lui	x3,0x0
 8fc:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_otbn_sm2_p256_n>
 900:	0021c00b          	bn.lid         x2, 0(x3)
 904:	800ef00b          	bn.wsrw        mod, w29
 908:	01400113          	addi	x2,x0,20
 90c:	00000a37          	lui	x20,0x0
 910:	0e0a0a13          	addi	x20,x20,224 # e0 <_otbn_local_app_otbn_sm2_rand1>
 914:	002a400b          	bn.lid         x2, 0(x20)
 918:	01fa5a2b          	bn.addm        w20, w20, w31
 91c:	002a500b          	bn.sid         x2, 0(x20)
 920:	00008067          	jalr	x0,0(x1)

00000924 <_otbn_local_app_otbn_sm2_mul256_w24xw25>:
 924:	019c103b          	bn.mulqacc.z   w24.0, w25.0, 0
 928:	039c203b          	bn.mulqacc     w24.1, w25.0, 64
 92c:	499c2dbb          	bn.mulqacc.so  w27.l, w24.0, w25.1, 64
 930:	059c003b          	bn.mulqacc     w24.2, w25.0, 0
 934:	0b9c003b          	bn.mulqacc     w24.1, w25.1, 0
 938:	119c003b          	bn.mulqacc     w24.0, w25.2, 0
 93c:	079c203b          	bn.mulqacc     w24.3, w25.0, 64
 940:	0d9c203b          	bn.mulqacc     w24.2, w25.1, 64
 944:	139c203b          	bn.mulqacc     w24.1, w25.2, 64
 948:	799c2dbb          	bn.mulqacc.so  w27.u, w24.0, w25.3, 64
 94c:	0f9c003b          	bn.mulqacc     w24.3, w25.1, 0
 950:	159c003b          	bn.mulqacc     w24.2, w25.2, 0
 954:	1b9c003b          	bn.mulqacc     w24.1, w25.3, 0
 958:	179c203b          	bn.mulqacc     w24.3, w25.2, 64
 95c:	5d9c2d3b          	bn.mulqacc.so  w26.l, w24.2, w25.3, 64
 960:	7f9c0d3b          	bn.mulqacc.so  w26.u, w24.3, w25.3, 0
 964:	00008067          	jalr	x0,0(x1)

00000968 <_otbn_local_app_otbn_sm2_sm2_verify>:
 968:	01ffeffb          	bn.xor         w31, w31, w31
 96c:	01b00113          	addi	x2,x0,27
 970:	000001b7          	lui	x3,0x0
 974:	00018193          	addi	x3,x3,0 # 0 <_otbn_local_app_otbn_sm2__imem_start>
 978:	0021c00b          	bn.lid         x2, 0(x3)
 97c:	00000a37          	lui	x20,0x0
 980:	220a0a13          	addi	x20,x20,544 # 220 <_otbn_local_app_otbn_sm2_s>
 984:	000a400b          	bn.lid         x0, 0(x20)
 988:	01d00113          	addi	x2,x0,29
 98c:	000001b7          	lui	x3,0x0
 990:	02018193          	addi	x3,x3,32 # 20 <_otbn_local_app_otbn_sm2_p256_p>
 994:	0021c00b          	bn.lid         x2, 0(x3)
 998:	800ef00b          	bn.wsrw        mod, w29
 99c:	01c00113          	addi	x2,x0,28
 9a0:	000001b7          	lui	x3,0x0
 9a4:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_otbn_sm2_random_keygen>
 9a8:	0021c00b          	bn.lid         x2, 0(x3)
 9ac:	00000837          	lui	x16,0x0
 9b0:	12080813          	addi	x16,x16,288 # 120 <_otbn_local_app_otbn_sm2_d_zero>
 9b4:	00100113          	addi	x2,x0,1
 9b8:	0028400b          	bn.lid         x2, 0(x16)
 9bc:	00200113          	addi	x2,x0,2
 9c0:	0028400b          	bn.lid         x2, 0(x16)
 9c4:	00300113          	addi	x2,x0,3
 9c8:	0028400b          	bn.lid         x2, 0(x16)
 9cc:	00000ab7          	lui	x21,0x0
 9d0:	0a0a8a93          	addi	x21,x21,160 # a0 <_otbn_local_app_otbn_sm2_p256_gx>
 9d4:	00000b37          	lui	x22,0x0
 9d8:	0c0b0b13          	addi	x22,x22,192 # c0 <_otbn_local_app_otbn_sm2_p256_gy>
 9dc:	a31ff0ef          	jal	x1,40c <_otbn_local_app_otbn_sm2_scalar_mult_int>
 9e0:	000001b7          	lui	x3,0x0
 9e4:	42018193          	addi	x3,x3,1056 # 420 <_otbn_remote_app_otbn_sm2_proj_sG>
 9e8:	00800113          	addi	x2,x0,8
 9ec:	0021d10b          	bn.sid         x2, 0(x3++)
 9f0:	00900113          	addi	x2,x0,9
 9f4:	0021d10b          	bn.sid         x2, 0(x3++)
 9f8:	00a00113          	addi	x2,x0,10
 9fc:	0021d10b          	bn.sid         x2, 0(x3++)
 a00:	000009b7          	lui	x19,0x0
 a04:	20098993          	addi	x19,x19,512 # 200 <_otbn_local_app_otbn_sm2_r>
 a08:	01800113          	addi	x2,x0,24
 a0c:	0029c00b          	bn.lid         x2, 0(x19)
 a10:	00000a37          	lui	x20,0x0
 a14:	220a0a13          	addi	x20,x20,544 # 220 <_otbn_local_app_otbn_sm2_s>
 a18:	000a400b          	bn.lid         x0, 0(x20)
 a1c:	01900113          	addi	x2,x0,25
 a20:	000001b7          	lui	x3,0x0
 a24:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_otbn_sm2_p256_n>
 a28:	0021c00b          	bn.lid         x2, 0(x3)
 a2c:	800cf00b          	bn.wsrw        mod, w25
 a30:	0180502b          	bn.addm        w0, w0, w24
 a34:	800ef00b          	bn.wsrw        mod, w29
 a38:	00100113          	addi	x2,x0,1
 a3c:	0028400b          	bn.lid         x2, 0(x16)
 a40:	00200113          	addi	x2,x0,2
 a44:	0028400b          	bn.lid         x2, 0(x16)
 a48:	00300113          	addi	x2,x0,3
 a4c:	0028400b          	bn.lid         x2, 0(x16)
 a50:	00000ab7          	lui	x21,0x0
 a54:	240a8a93          	addi	x21,x21,576 # 240 <_otbn_local_app_otbn_sm2_x>
 a58:	00000b37          	lui	x22,0x0
 a5c:	260b0b13          	addi	x22,x22,608 # 260 <_otbn_local_app_otbn_sm2_y>
 a60:	9adff0ef          	jal	x1,40c <_otbn_local_app_otbn_sm2_scalar_mult_int>
 a64:	000001b7          	lui	x3,0x0
 a68:	42018193          	addi	x3,x3,1056 # 420 <_otbn_remote_app_otbn_sm2_proj_sG>
 a6c:	00b00113          	addi	x2,x0,11
 a70:	0021c10b          	bn.lid         x2, 0(x3++)
 a74:	00c00113          	addi	x2,x0,12
 a78:	0021c10b          	bn.lid         x2, 0(x3++)
 a7c:	00d00113          	addi	x2,x0,13
 a80:	0021c10b          	bn.lid         x2, 0(x3++)
 a84:	f90ff0ef          	jal	x1,214 <_otbn_local_app_otbn_sm2_proj_add>
 a88:	0005e40b          	bn.mov         w8, w11
 a8c:	0006648b          	bn.mov         w9, w12
 a90:	0006e50b          	bn.mov         w10, w13
 a94:	8c1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_sm2_proj_to_affine>
 a98:	01d00113          	addi	x2,x0,29
 a9c:	000001b7          	lui	x3,0x0
 aa0:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_otbn_sm2_p256_n>
 aa4:	0021c00b          	bn.lid         x2, 0(x3)
 aa8:	800ef00b          	bn.wsrw        mod, w29
 aac:	01c00113          	addi	x2,x0,28
 ab0:	000001b7          	lui	x3,0x0
 ab4:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_sm2_p256_u_n>
 ab8:	0021c00b          	bn.lid         x2, 0(x3)
 abc:	01800113          	addi	x2,x0,24
 ac0:	000001b7          	lui	x3,0x0
 ac4:	1e018193          	addi	x3,x3,480 # 1e0 <_otbn_local_app_otbn_sm2_msg>
 ac8:	0021c00b          	bn.lid         x2, 0(x3)
 acc:	00bc5c2b          	bn.addm        w24, w24, w11
 ad0:	000001b7          	lui	x3,0x0
 ad4:	28018193          	addi	x3,x3,640 # 280 <_otbn_local_app_otbn_sm2_x_r>
 ad8:	0021d00b          	bn.sid         x2, 0(x3)
 adc:	00008067          	jalr	x0,0(x1)

Disassembly of section .rodata.otbn.data:

00000000 <_otbn_local_app_otbn_sm2__dmem_data_start>:
   0:	4d940e93          	addi	x29,x8,1241
   4:	bd41                	c.j	fffffe94 <_otbn_remote_app_otbn_sm2__checksum+0xe869279e>
   6:	ddbc                	c.sw	x15,120(x11)
   8:	8f92                	c.mv	x31,x4
   a:	89f515ab          	bn.sub         w11, w10, w31 << 32, FG1
   e:	09a7f397          	auipc	x7,0x9a7f
  12:	cf65                	c.beqz	x14,10a <_otbn_local_app_otbn_sm2_trigger_fault_if_fg0_z+0x1e>
  14:	4d5a9e4b          	0x4d5a9e4b
  18:	5e34                	c.lw	x13,120(x12)
  1a:	9d9f fa9e 28e9      	0x28e9fa9e9d9f

00000020 <_otbn_local_app_otbn_sm2_p256_p>:
  20:	ffff                	0xffff
  22:	ffff                	0xffff
  24:	ffff                	0xffff
  26:	ffff                	0xffff
  28:	0000                	c.unimp
  2a:	0000                	c.unimp
  2c:	ffff                	0xffff
  2e:	ffff                	0xffff
  30:	ffff                	0xffff
  32:	ffff                	0xffff
  34:	ffff                	0xffff
  36:	ffff                	0xffff
  38:	ffff                	0xffff
  3a:	ffff                	0xffff
  3c:	fffe                	c.fswsp	f31,252(x2)
  3e:	ffff                	0xffff

00000040 <_otbn_local_app_otbn_sm2_p256_u_p>:
  40:	00000003          	lb	x0,0(x0) # 0 <_otbn_local_app_otbn_sm2__dmem_data_start>
  44:	0002                	c.slli64	x0
  46:	0000                	c.unimp
  48:	0002                	c.slli64	x0
  4a:	0000                	c.unimp
  4c:	0002                	c.slli64	x0
  4e:	0000                	c.unimp
  50:	0001                	c.addi	x0,0
  52:	0000                	c.unimp
  54:	0001                	c.addi	x0,0
  56:	0000                	c.unimp
  58:	0001                	c.addi	x0,0
  5a:	0000                	c.unimp
  5c:	0001                	c.addi	x0,0
	...

00000060 <_otbn_local_app_otbn_sm2_p256_n>:
  60:	39d54123          	0x39d54123
  64:	f409                	c.bnez	x8,ffffff6e <_otbn_remote_app_otbn_sm2__checksum+0xe8692878>
  66:	052b53bb          	bn.mulqacc.z   w22.2, w18.0, 128
  6a:	21c6                	c.fldsp	f3,80(x2)
  6c:	7203df6b          	0x7203df6b
  70:	ffff                	0xffff
  72:	ffff                	0xffff
  74:	ffff                	0xffff
  76:	ffff                	0xffff
  78:	ffff                	0xffff
  7a:	ffff                	0xffff
  7c:	fffe                	c.fswsp	f31,252(x2)
  7e:	ffff                	0xffff

00000080 <_otbn_local_app_otbn_sm2_p256_u_n>:
  80:	49a0                	c.lw	x8,80(x11)
  82:	f151                	c.bnez	x10,6 <_otbn_local_app_otbn_sm2__dmem_data_start+0x6>
  84:	6361                	c.lui	x6,0x18
  86:	12ac                	c.addi4spn	x11,x2,360
  88:	3c01                	c.jal	fffffa98 <_otbn_remote_app_otbn_sm2__checksum+0xe86923a2>
  8a:	fa32                	c.fswsp	f12,52(x2)
  8c:	2096                	c.fldsp	f1,320(x2)
  8e:	8dfc                	0x8dfc
  90:	0001                	c.addi	x0,0
  92:	0000                	c.unimp
  94:	0001                	c.addi	x0,0
  96:	0000                	c.unimp
  98:	0001                	c.addi	x0,0
  9a:	0000                	c.unimp
  9c:	0001                	c.addi	x0,0
	...

000000a0 <_otbn_local_app_otbn_sm2_p256_gx>:
  a0:	334c74c7          	fmsub.d	f9,f24,f20,f6
  a4:	4589                	c.li	x11,2
  a6:	715a                	c.flwsp	f2,180(x2)
  a8:	0be1                	c.addi	x23,24
  aa:	f266                	c.fswsp	f25,36(x2)
  ac:	8fe30bbf 6a39c994 	0x6a39c9948fe30bbf
  b4:	0446                	c.slli	x8,0x11
  b6:	5f99                	c.li	x31,-26
  b8:	8119                	c.srli	x10,0x6
  ba:	1f19                	c.addi	x30,-26
  bc:	ae2c                	c.fsd	f11,88(x12)
  be:	32c4                	c.fld	f9,160(x13)

000000c0 <_otbn_local_app_otbn_sm2_p256_gy>:
  c0:	f0a0                	c.fsw	f8,96(x9)
  c2:	2139                	c.jal	4d0 <_otbn_remote_app_otbn_sm2__dmem_bss_end+0x50>
  c4:	32e5                	c.jal	fffffaac <_otbn_remote_app_otbn_sm2__checksum+0xe86923b6>
  c6:	02df 4740 c62a      	0xc62a474002df
  cc:	877c                	0x877c
  ce:	d0a9                	c.beqz	x9,10 <_otbn_local_app_otbn_sm2__dmem_data_start+0x10>
  d0:	6b692153          	0x6b692153
  d4:	59bdcee3          	blt	x27,x27,e70 <_otbn_local_app_otbn_sm2__imem_end+0x390>
  d8:	779c                	c.flw	f15,40(x15)
  da:	f4f6                	c.fswsp	f29,104(x2)
  dc:	36a2                	c.fldsp	f13,40(x2)
  de:	          	lui	x24,0x468b

000000e0 <_otbn_local_app_otbn_sm2_rand1>:
  e0:	0468                	c.addi4spn	x10,x2,524
  e2:	1105                	c.addi	x2,-31
	...

00000120 <_otbn_local_app_otbn_sm2_d_zero>:
	...

00000140 <_otbn_local_app_otbn_sm2_mode>:
 140:	03d4                	c.addi4spn	x13,x2,452
	...

00000160 <_otbn_local_app_otbn_sm2_d0>:
	...

000001a0 <_otbn_local_app_otbn_sm2_d1>:
	...

000001e0 <_otbn_local_app_otbn_sm2_msg>:
	...

00000200 <_otbn_local_app_otbn_sm2_r>:
	...

00000220 <_otbn_local_app_otbn_sm2_s>:
	...

00000240 <_otbn_local_app_otbn_sm2_x>:
	...

00000260 <_otbn_local_app_otbn_sm2_y>:
	...

00000280 <_otbn_local_app_otbn_sm2_x_r>:
	...

000002a0 <_otbn_local_app_otbn_sm2_k0>:
	...

000002e0 <_otbn_local_app_otbn_sm2_k1>:
	...

00000320 <_otbn_local_app_otbn_sm2_ok>:
 320:	0000                	c.unimp
	...

