tool_env_var = %s RV32_TOOL_OBJDUMP
configured_tool_path = %s RV32_TOOL_OBJDUMP
objdump = %s /home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump
In archive ls_otbn/ecc_p384_fix/otbn_ecc_p384.rv32embed.a:
rw-r--r-- 0/0  21636 Jan  1 08:00 1970 otbn_ecc_p384.rv32embed.o
architecture: riscv:rv32, flags 0x00000110:
HAS_SYMS, D_PAGED
start address 0x00000000

Program Header:
    LOAD off    0x00001000 vaddr 0x00000000 paddr 0x00004000 align 2**12
         filesz 0x000015c4 memsz 0x000015c4 flags r-x
    LOAD off    0x00003000 vaddr 0x00000000 paddr 0x00008000 align 2**12
         filesz 0x00000480 memsz 0x00000480 flags rw-
Sections:
Idx Name          Size      VMA       LMA       File off  Algn
  0 .rodata.otbn.text 000015c4  00000000  00004000  00001000  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  1 .rodata.otbn.data 00000480  00000000  00008000  00003000  2**6
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
SYMBOL TABLE:
00000000 l    d  .rodata.otbn.text	00000000 .rodata.otbn.text
00000000 l    d  .rodata.otbn.data	00000000 .rodata.otbn.data
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_main.s
00000ea8 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_ecdsa_generate_k
00000e94 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_ecdsa_sign
00000ea0 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_ecdsa_verify
00000e88 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_keypair_random
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_b2a.s
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_base_mult.s
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_base.s
000001d4 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_mul448x128
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_ecdh_shared_key.s
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_internal_mult.s
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_keygen.s
00000d74 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_random_scalar
00000d8c l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_random_scalar_retry
00000e24 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_trigger_scalar_fault
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_scalar_mult.s
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_sign.s
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_verify.s
00001194 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_store_aff_proj
000011c8 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_store_proj
00001474 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_fail
00001408 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_ver_end_loop
000013f8 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_u1_set
00001404 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_both
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_modinv.s
000014c8 l       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_nomul
00000000 l    df *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_ls_otbn/ecc_p384_fix/src/p384_a2b.s
00000b7c g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_scalar_mult_int_p384
00000fb4 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_sign
00000364 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_mulmod448x128_n
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384__dmem_data_start
000003c0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_x
00000440 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_x_r
00000214 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_reduce_p
000015c4 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384__imem_end
00000b0c g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_store_proj_randomize
00000727 g       *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_MODE_VERIFY
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384__imem_start
00000200 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_d1
000014d0 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_arithmetic_to_boolean_mod
000003d4 g       *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_MODE_KEYGEN
00000100 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_p384_gy
00000140 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_mul384
00000a54 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_ecdh_shared_key
00000300 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_msg
00000040 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic
0000035c g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_mulmod_n
00000354 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_mulmod_p
00000340 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_r
00000e28 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_generate_random_key
00001480 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_mod_inv_n_p384
00000080 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_p384_n
00000180 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_mode
00000040 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_p384_p
00000e58 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_generate_k
000001c0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_d0
00000400 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_y
00000480 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384__dmem_data_end
00000240 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_k0
00000380 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_s
00000eb0 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_scalar_mult
000002a0 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_reduce_n
000000c0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_p384_gx
000002c0 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_rnd
0000015b g       *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_MODE_SIGN
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_start
000005ec g       *ABS*	00000000 _otbn_local_app_otbn_ecc_p384_MODE_SHARED_KEY
00000280 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_k1
00000140 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_random_seed
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_otbn_ecc_p384_p384_b
00001528 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_arithmetic_to_boolean
0000036c g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_proj_add_p384
000000b8 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_base_mult
000011e0 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_p384_verify
00000480 g       *ABS*	00000000 _otbn_local_app_otbn_ecc_p384__dmem_bss_offset
00000810 g       .rodata.otbn.text	00000000 _otbn_local_app_otbn_ecc_p384_proj_to_affine_p384
00000b7c g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_scalar_mult_int_p384
00000fb4 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_sign
00000364 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_mulmod448x128_n
00000000 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384__dmem_data_start
000003c0 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_x
00000440 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_x_r
00000214 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_reduce_p
000015c4 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384__imem_end
00000b0c g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_store_proj_randomize
00000727 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_MODE_VERIFY
00000000 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384__imem_start
00000200 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_d1
000014d0 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_arithmetic_to_boolean_mod
000003d4 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_MODE_KEYGEN
00000100 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_gy
00000140 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_mul384
00000a54 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_ecdh_shared_key
00000300 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_msg
00000040 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_boolean_to_arithmetic
0000035c g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_mulmod_n
00000354 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_mulmod_p
00000340 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_r
00000e28 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_generate_random_key
00001480 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_mod_inv_n_p384
00000080 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_n
00000180 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_mode
00000040 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_p
00000e58 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_generate_k
000001c0 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_d0
00000480 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384__dmem_bss_start
00000400 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_y
00000480 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384__dmem_data_end
00000240 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_k0
00000380 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_s
00000eb0 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_scalar_mult
000002a0 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_reduce_n
000000c0 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_gx
000002c0 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_rnd
0000015b g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_MODE_SIGN
00000000 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_start
000005ec g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_MODE_SHARED_KEY
00000280 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_k1
00000140 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_random_seed
00000000 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_b
00001528 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_arithmetic_to_boolean
00000c00 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384__dmem_bss_end
0000036c g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_proj_add_p384
000000b8 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_base_mult
000011e0 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_p384_verify
00000480 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384__dmem_bss_offset
00000810 g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384_proj_to_affine_p384
1b48ab6c g       *ABS*	00000000 _otbn_remote_app_otbn_ecc_p384__checksum


Contents of section .rodata.otbn.text:
 0000 37010000 13010118 03210100 9301403d  7........!....@=
 0010 63143100 6f005069 9301b015 63143100  c.1.o.Pi....c.1.
 0020 6f005067 93017072 63143100 6f005067  o.Pg..prc.1.o.Pg
 0030 9301c05e 63143100 6f00d021 731000c0  ...^c.1.o..!s...
 0040 abc01f00 2bc11f00 7bf12f7e fb611a00  ....+...{./~.a..
 0050 7be22a00 ab911100 2b322200 ab9fff01  {.*.....+2".....
 0060 7b72f281 7bf24f7e fbe14101 7b625201  {r..{.O~..A.{bR.
 0070 fbe0a000 7b61b100 7b6a1a00 fbea2a00  ....{a..{j....*.
 0080 2b1a1a00 abba2a00 ab9fff01 fbfafa81  +.....*.........
 0090 fbfa5f7f 2bce1f00 abce1f00 7b6a4e01  .._.+.......{jN.
 00a0 fbea5e01 7b6a3a00 fbea4a00 7b6a4e01  ..^.{j:...J.{jN.
 00b0 fbea5e01 67800000 370a0000 130a0a0c  ..^.g...7.......
 00c0 b70a0000 938a0a10 370e0000 130e0e00  ........7.......
 00d0 370f0000 130f0f58 b7080000 9388081c  7......X........
 00e0 b7090000 93890920 1301a000 b7010000  ....... ........
 00f0 93810108 8bc02100 8bc02102 b7010000  ......!...!.....
 0100 93810104 8bc02100 8bc02102 fbefff01  ......!...!.....
 0110 ef00d026 ef00c06f 370a0000 130a0a3c  ...&...o7......<
 0120 b70a0000 938a0a40 13019001 8b502a00  .......@.....P*.
 0130 8b502a02 8bd02a00 8bd02a02 67800000  .P*...*...*.g...
 0140 3b100501 3b200509 3b290543 3b000511  ;...; ..;).C;...
 0150 3b00050b 3b000505 3b200519 3b200513  ;...;...; ..; ..
 0160 3b20050d 3b290567 3b001501 3b00051b  ; ..;).g;...;...
 0170 3b000515 3b00050f 3b800501 3b201509  ;...;...;...; ..
 0180 3b201503 3b20051d 3b200517 3ba00509  ; ..; ..; ..;...
 0190 bba90543 3b00150b 3b001505 3b00051f  ...C;...;...;...
 01a0 3b800511 3b80050b 3b20150d 3b201507  ;...;...; ..; ..
 01b0 3ba00519 bba90573 3b00150f 3b801501  ;......s;...;...
 01c0 3b80051b 3ba01509 3baa1543 3b8a156b  ;...;...;..C;..k
 01d0 67800000 3b100501 3b200509 3b290543  g...;...; ..;).C
 01e0 3b00050b 3b000505 3b20050d 3b290567  ;...;...; ..;).g
 01f0 3b00050f 3b800501 3ba00503 bba90549  ;...;...;......I
 0200 3b800505 3b80050b bba9056d 3b8aff21  ;...;......m;..!
 0210 67800000 fb3a3a81 ab8b5a21 2bac5f61  g....::...Z!+._a
 0220 ab8b5b19 2b2c5c69 ab9b5b09 2b3c5c79  ..[.+,\i..[.+<\y
 0230 7b5bf001 fba96961 2b097901 aba98901  {[....ia+.y.....
 0240 fbba4f81 ab8b5a21 2bac5f61 ab8b5b19  ..O...Z!+._a..[.
 0250 2b2c5c69 ab9b5b09 2b3c5c79 ab897901  +,\i..[.+<\y..y.
 0260 2baa8f01 fb3a3a81 ab8b5a21 2bac5f61  +....::...Z!+._a
 0270 ab8b5b19 2b2c5c69 ab9b5b09 2b3c5c79  ..[.+,\i..[.+<\y
 0280 fba96961 2b097901 aba98901 2b18c900  ..ia+.y.....+...
 0290 abb8d900 0b080901 8b881901 67800000  ............g...
 02a0 fb3a3a81 3b90ea00 3ba0ea08 bbabea42  .::.;...;......B
 02b0 3b80ea10 3b80ea0a 3b80ea04 3ba0ea12  ;...;...;...;...
 02c0 3ba0ea0c bbabea66 3b80ea14 3b80ea0e  ;......f;...;...
 02d0 3bacea36 7b5bf001 fba96961 2b097901  ;..6{[....ia+.y.
 02e0 aba98901 fbba4f81 3b90ea00 3ba0ea08  ......O.;...;...
 02f0 bbabea42 3b80ea10 3b80ea0a bbabea72  ...B;...;......r
 0300 3b8cff21 ab897901 2baa8f01 fb3a3a81  ;..!..y.+....::.
 0310 3b90ea00 3ba0ea08 bbabea42 3b80ea10  ;...;......B;...
 0320 3b80ea0a 3b80ea04 3ba0ea12 bbabea6c  ;...;...;......l
 0330 3b8cea34 fba96961 2b097901 aba98901  ;..4..ia+.y.....
 0340 2b18c900 abb8d900 0b080901 8b881901  +...............
 0350 67800000 eff0dfde 6ff0dfeb eff05fde  g.......o....._.
 0360 6ff01ff4 eff01fe7 6ff09ff3 0b406d01  o.......o....@m.
 0370 0b407d03 0bc08d01 0bc09d03 eff09ffd  .@}.............
 0380 0b600800 8be00800 0b406d05 0b407d07  .`.......@m..@}.
 0390 0bc08d05 0bc09d07 eff0dffb 0b610800  .............a..
 03a0 8be10800 0b406d09 0b407d0b 0bc08d09  .....@m..@}.....
 03b0 0bc09d0b eff01ffa 0b620800 8be20800  .........b......
 03c0 0b406d01 0b407d03 0b408d05 0b409d07  .@m..@}..@...@..
 03d0 2b080501 aba81501 2b15c800 abb5d800  +.......+.......
 03e0 0b03a800 8b83b800 0bc06d01 0bc07d03  ..........m...}.
 03f0 0bc08d05 0bc09d07 2b080501 aba81501  ........+.......
 0400 2b15c800 abb5d800 0b04a800 8b84b800  +...............
 0410 0b650300 8be50300 0b680400 8be80400  .e.......h......
 0420 eff05ff3 0b630800 8be30800 2b082000  .._..c......+. .
 0430 aba83000 2b15c800 abb5d800 0b04a800  ..0.+...........
 0440 8b84b800 2b188300 abb89300 2b05c800  ....+.......+...
 0450 aba5d800 0b030501 8b831501 0b406d05  .............@m.
 0460 0b407d07 0b408d09 0b409d0b 2b080501  .@}..@...@..+...
 0470 aba81501 2b15c800 abb5d800 0b04a800  ....+...........
 0480 8b84b800 0bc06d05 0bc07d07 0bc08d09  ......m...}.....
 0490 0bc09d0b 2b080501 aba81501 2b15c800  ....+.......+...
 04a0 abb5d800 8b0ca800 0b8db800 0b650400  .............e..
 04b0 8be50400 0be80c00 8b680d00 eff09fe9  .........h......
 04c0 0b640800 8be40800 2b084100 aba85100  .d......+.A...Q.
 04d0 2b15c800 abb5d800 8b0ca800 0b8db800  +...............
 04e0 2b189401 abb8a401 2b05c800 aba5d800  +.......+.......
 04f0 0b040501 8b841501 0b406d01 0b407d03  .........@m..@}.
 0500 0b408d09 0b409d0b 2b080501 aba81501  .@...@..+.......
 0510 2b15c800 abb5d800 8b0ca800 0b8db800  +...............
 0520 0bc06d01 0bc07d03 0bc08d09 0bc09d0b  ..m...}.........
 0530 2b080501 aba81501 2b15c800 abb5d800  +.......+.......
 0540 8b0da800 0b8eb800 0be50c00 8b650d00  .............e..
 0550 0be80d00 8b680e00 eff0dfdf 8b6c0800  .....h.......l..
 0560 0bed0800 2b084000 aba85000 2b15c800  ....+.@...P.+...
 0570 abb5d800 8b0da800 0b8eb800 2b98bc01  ............+...
 0580 ab38cd01 2b05c800 aba5d800 8b0d0501  .8..+...........
 0590 0b8e1501 0b406e01 0b407e03 0b680200  .....@n..@~..h..
 05a0 8be80200 eff01fdb 8b6e0800 0bef0800  .........n......
 05b0 2b98dd01 ab38ee01 2b05c800 aba5d800  +....8..+.......
 05c0 8b0c0501 0b8d1501 2b889c01 ab28ad01  ........+....(..
 05d0 2b15c800 abb5d800 8b0ea800 0b8fb800  +...............
 05e0 2b88dc01 ab28ed01 2b15c800 abb5d800  +....(..+.......
 05f0 8b0ca800 0b8db800 2b189101 abb8a101  ........+.......
 0600 2b05c800 aba5d800 8b0e0501 0b8f1501  +...............
 0610 2b089101 aba8a101 2b15c800 abb5d800  +.......+.......
 0620 8b0ca800 0b8db800 0b406e01 0b407e03  .........@n..@~.
 0630 0be80d00 8b680e00 eff0dfd1 8b6d0800  .....h.......m..
 0640 0bee0800 2b084200 aba85200 2b15c800  ....+.B...R.+...
 0650 abb5d800 0b01a800 8b81b800 2b084100  ............+.A.
 0660 aba85100 2b15c800 abb5d800 0b02a800  ..Q.+...........
 0670 8b82b800 2b984d00 ab385e00 2b05c800  ....+.M..8^.+...
 0680 aba5d800 8b0d0501 0b8e1501 2b980d00  ............+...
 0690 ab381e00 2b05c800 aba5d800 8b0d0501  .8..+...........
 06a0 0b8e1501 2b88bd01 ab28ce01 2b15c800  ....+....(..+...
 06b0 abb5d800 0b01a800 8b81b800 2b08b101  ............+...
 06c0 aba8c101 2b15c800 abb5d800 8b0da800  ....+...........
 06d0 0b8eb800 2b080000 aba81000 2b15c800  ....+.......+...
 06e0 abb5d800 0b01a800 8b81b800 2b080100  ............+...
 06f0 aba81100 2b15c800 abb5d800 0b00a800  ....+...........
 0700 8b80b800 2b184000 abb85000 2b05c800  ....+.@...P.+...
 0710 aba5d800 0b000501 8b801501 0b650400  .............e..
 0720 8be50400 0be80d00 8b680e00 eff09fc2  .........h......
 0730 0b610800 8be10800 0b650000 8be50000  .a.......e......
 0740 0be80d00 8b680e00 eff0dfc0 0b620800  .....h.......b..
 0750 8be20800 0be50c00 8b650d00 0be80e00  .........e......
 0760 8b680f00 eff01fbf 8b6d0800 0bee0800  .h.......m......
 0770 2b884d00 ab285e00 2b15c800 abb5d800  +.M..(^.+.......
 0780 8b0da800 0b8eb800 0b650300 8be50300  .........e......
 0790 0be80c00 8b680d00 eff0dfbb 8b6c0800  .....h.......l..
 07a0 0bed0800 2b982c00 ab383d00 2b05c800  ....+.,..8=.+...
 07b0 aba5d800 8b0c0501 0b8d1501 0b650400  .............e..
 07c0 8be50400 0be80e00 8b680f00 eff09fb8  .........h......
 07d0 8b6e0800 0bef0800 0b650300 8be50300  .n.......e......
 07e0 0b680000 8be80000 eff0dfb6 0b610800  .h...........a..
 07f0 8be10800 2b882e00 ab283f00 2b15c800  ....+....(?.+...
 0800 abb5d800 8b0ea800 0b8fb800 67800000  ............g...
 0810 0be50e00 8b650f00 0be80e00 8b680f00  .....e.......h..
 0820 eff05fb3 0be50e00 8b650f00 eff09fb2  .._......e......
 0830 0b650800 8be50800 eff0dfb1 0be50e00  .e..............
 0840 8b650f00 eff01fb1 0b600800 8be00800  .e.......`......
 0850 fb113000 0b650800 8be50800 eff09faf  ..0..e..........
 0860 13000000 0b650000 8be50000 eff09fae  .....e..........
 0870 0b610800 8be10800 7b133000 0b650800  .a......{.0..e..
 0880 8be50800 eff01fad 13000000 0b650100  .............e..
 0890 8be50100 eff01fac 0b620800 8be20800  .........b......
 08a0 7b163000 0b650800 8be50800 eff09faa  {.0..e..........
 08b0 13000000 0b650200 8be50200 eff09fa9  .....e..........
 08c0 7b133000 0b650800 8be50800 eff09fa8  {.0..e..........
 08d0 13000000 0b650100 8be50100 eff09fa7  .....e..........
 08e0 0b610800 8be10800 0b650800 8be50800  .a.......e......
 08f0 eff05fa6 0be50e00 8b650f00 eff09fa5  .._......e......
 0900 0b630800 8be30800 0b650800 8be50800  .c.......e......
 0910 eff05fa4 0be50e00 8b650f00 eff09fa3  .._......e......
 0920 8b640800 0be40800 fb1f3000 0b650800  .d........0..e..
 0930 8be50800 eff01fa2 13000000 0b650300  .............e..
 0940 8be50300 eff01fa1 0b630800 8be30800  .........c......
 0950 fb9f3000 0b650800 8be50800 eff09f9f  ..0..e..........
 0960 13000000 0b650300 8be50300 eff09f9e  .....e..........
 0970 0b630800 8be30800 7b9f3100 0b650800  .c......{.1..e..
 0980 8be50800 eff01f9d 13000000 0b650300  .............e..
 0990 8be50300 eff01f9c fb113000 0b650800  ..........0..e..
 09a0 8be50800 eff01f9b 13000000 0b650000  .............e..
 09b0 8be50000 eff01f9a fb903000 0b650800  ..........0..e..
 09c0 8be50800 eff01f99 13000000 0be50400  ................
 09d0 8b650400 eff01f98 7b1f3100 0b650800  .e......{.1..e..
 09e0 8be50800 eff01f97 13000000 0b650100  .............e..
 09f0 8be50100 eff01f96 7b113000 0b650800  ........{.0..e..
 0a00 8be50800 eff01f95 13000000 0be50e00  ................
 0a10 8b650f00 eff01f94 0b600800 8be00800  .e.......`......
 0a20 0be50c00 8b650d00 eff0df92 8b6c0800  .....e.......l..
 0a30 0bed0800 0be50d00 8b650e00 0b680000  .........e...h..
 0a40 8be80000 eff01f91 8b6d0800 0bee0800  .........m......
 0a50 67800000 fbefff01 370a0000 130a0a1c  g.......7.......
 0a60 13011000 8b402a00 8b402a02 370a0000  .....@*..@*.7...
 0a70 130a0a24 13011000 8b502a00 8b502a02  ...$.....P*..P*.
 0a80 370a0000 130a0a28 1301f001 0b502a00  7......(.....P*.
 0a90 0b502a02 ef00c041 1301b000 b7010000  .P*....A........
 0aa0 9381013c 8bc02100 8bc02102 13012001  ...<..!...!... .
 0ab0 b7010000 93810140 8bc02100 0bc02102  .......@..!...!.
 0ac0 1301d000 37020000 13020204 8b402200  ....7........@".
 0ad0 8b402202 ef00d01f 7b602a01 fbe03a01  .@".....{`*...:.
 0ae0 13010000 b7010000 9381013c 8bd02100  ...........<..!.
 0af0 8bd02102 1301f001 b7010000 93810140  ..!............@
 0b00 0bd02100 0bd02102 73000000 2bc11f00  ..!...!.s...+...
 0b10 abc10f00 fbb13f80 2b15c100 abb5d100  ......?.+.......
 0b20 0b01a100 8b81b100 0b650100 8be50100  .........e......
 0b30 1305a000 9305b000 0b50a908 0b50b90a  .........P...P..
 0b40 13060001 93061001 0b40ca00 0b40da02  .........@...@..
 0b50 eff05f80 0b50c900 0b50d902 0bc0ca00  .._..P...P......
 0b60 0bc0da02 0b650100 8be50100 eff08ffe  .....e..........
 0b70 0b50c904 0b50d906 67800000 130ba000  .P...P..g.......
 0b80 930bb000 130c0001 930c1001 13010000  ................
 0b90 8bc02800 8bc02802 8bc02900 8bc02902  ..(...(...)...).
 0ba0 fbb000c0 7b30f0c1 fbb121c0 7b31f1c1  ....{0....!.{1..
 0bb0 13010000 8b502f0c 8b502f0e 8b502f1c  .....P/..P/..P/.
 0bc0 8b502f1e 13090f00 eff05ff4 b30d0f00  .P/......._.....
 0bd0 330d0f00 eff08ff9 13019001 8b502f10  3............P/.
 0be0 8b502f12 8b502f14 8b502f16 8b502f18  .P/..P/..P/..P/.
 0bf0 8b502f1a 130d0f20 1301e001 2bcf1f00  .P/.... ....+...
 0c00 8b502d04 0b502d00 0b502d02 0b502d06  .P-..P-..P-..P-.
 0c10 0b502d08 0b502d0a 7b104705 b30d0d00  .P-..P-.{.G.....
 0c20 eff0cff4 13019001 8b502d00 8b502d02  .........P-..P-.
 0c30 8b502d04 8b502d06 8b502d08 8b502d0a  .P-..P-..P-..P-.
 0c40 13010000 8b402f0e 0b402f1e 7b641000  .....@/..@/.{d..
 0c50 f321007c 93c1f1ff 93f12100 939d7100  .!.|......!...q.
 0c60 b38ded01 eff09fea eff04ff0 13010000  ..........O.....
 0c70 8b402f0c 8b402f0e 8b402f1c 8b402f1e  .@/..@/..@/..@/.
 0c80 7bc43000 13014000 8b402d00 8b402d02  {.0...@..@-..@-.
 0c90 8b402d04 8b402d06 8b402d08 8b402d0a  .@-..@-..@-..@-.
 0ca0 8b8c4c02 0b0d5d02 8b8d6d02 0b0e7e02  ..L...]...m...~.
 0cb0 8b8e8e02 0b0f9f02 13019001 8b502d00  .............P-.
 0cc0 8b502d02 8b502d04 8b502d06 8b502d08  .P-..P-..P-..P-.
 0cd0 8b502d0a 2b000000 aba01000 2b012100  .P-.+.......+.!.
 0ce0 aba13100 13010000 8b502f0c 8b502f0e  ..1......P/..P/.
 0cf0 8b502f1c 8b502f1e 2bc11f00 abc10f00  .P/..P/.+.......
 0d00 fbb13f80 2b15c100 abb5d100 0b01a100  ..?.+...........
 0d10 8b81b100 13010001 93011001 0b650100  .............e..
 0d20 8be50100 0b402f10 0b403f12 eff08fe2  .....@/..@?.....
 0d30 0b502f10 0b503f12 0b650100 8be50100  .P/..P?..e......
 0d40 0b402f14 0b403f16 eff0cfe0 0b502f14  .@/..@?......P/.
 0d50 0b503f16 0b650100 8be50100 0b402f18  .P?..e.......@/.
 0d60 0b403f1a eff00fdf 0b502f18 0b503f1a  .@?......P/..P?.
 0d70 67800000 fbefff01 1301c000 b7010000  g...............
 0d80 93810108 8bc02100 8bc02102 b70c0000  ......!...!.....
 0d90 938c0c14 930e6000 0bc1dc01 930e7000  ......`.......p.
 0da0 0bc0dc01 7b648400 fbe49400 fbb37f40  ....{d.........@
 0db0 2b97cf00 2bc21f00 0b680200 0b650300  +...+....h...e..
 0dc0 8be50300 eff00fda 8b6c0800 0bed0800  .........l......
 0dd0 0be30c00 8b630d00 0b680200 0b650400  .....c...h...e..
 0de0 8be50400 eff00fd8 8b6d0800 0bee0800  .........m......
 0df0 2b899d01 ab29ae01 0bea0f00 eff04fca  +....)........O.
 0e00 0b10f801 7311007c 13718100 0b90f801  ....s..|.q......
 0e10 f311007c 93f18100 33713100 63140100  ...|....3q1.c...
 0e20 67800000 731000c0 fbefff01 370a0000  g...s.......7...
 0e30 130a0a1c b70a0000 938a0a20 eff09ff3  ........... ....
 0e40 13016000 8b502a00 8b502a02 8bd02a00  ..`..P*..P*...*.
 0e50 8bd02a02 67800000 fbefff01 370a0000  ..*.g.......7...
 0e60 130a0a24 b70a0000 938a0a28 eff09ff0  ...$.......(....
 0e70 13016000 8b502a00 8b502a02 8bd02a00  ..`..P*..P*...*.
 0e80 8bd02a02 67800000 eff01ffa eff0cfa2  ..*.g...........
 0e90 67800000 eff05ffc ef00c011 73000000  g....._.....s...
 0ea0 ef000034 73000000 eff01ffe 73000000  ...4s.......s...
 0eb0 fbefff01 370e0000 130e0e00 371f0000  ....7.......7...
 0ec0 130f0f94 370a0000 130a0a3c b70a0000  ....7......<....
 0ed0 938a0a40 b7080000 93880824 b7090000  ...@.......$....
 0ee0 93890928 1301c000 b7010000 93810104  ...(............
 0ef0 8bc02100 8bc02102 1301a000 b7010000  ..!...!.........
 0f00 93810108 8bc02100 8bc02102 eff01fc7  ......!...!.....
 0f10 1301c000 37020000 13020204 8b402200  ....7........@".
 0f20 8b402202 2bc91f00 abc91f00 2bca1f00  .@".+.......+...
 0f30 eff04fae 0b690800 8be90800 2b942c01  ..O..i......+.,.
 0f40 ab343d01 2b03c400 aba3d400 2b902c01  .4=.+.......+.,.
 0f50 ab303d01 8b0c8300 0b8d9300 13012001  .0=........... .
 0f60 8bd02a00 0bd02a02 eff09f8a 1301c000  ..*...*.........
 0f70 37020000 13020204 8b402200 8b402202  7........@"..@".
 0f80 1301a000 8bc02a00 0bc02a02 0b680000  ......*...*..h..
 0f90 8be80000 eff00fbc 13019001 8b502a00  .............P*.
 0fa0 0b502a02 13010001 8bd02a00 0bd02a02  .P*.......*...*.
 0fb0 67800000 fbefff01 370e0000 130e0e00  g.......7.......
 0fc0 370a0000 130a0a0c b70a0000 938a0a10  7...............
 0fd0 370f0000 130f0f58 b7080000 93880824  7......X.......$
 0fe0 b7090000 93890928 37030000 13030330  .......(7......0
 0ff0 37070000 13070734 b7070000 93870738  7......4.......8
 1000 37020000 1302021c b7020000 93820220  7.............. 
 1010 1301c000 b7010000 93810104 8bc02100  ..............!.
 1020 8bc02102 1301a000 b7010000 93810108  ..!.............
 1030 8bc02100 8bc02102 eff05fb4 eff04ffd  ..!...!..._...O.
 1040 13019001 8b502700 8b502702 1301c000  .....P'..P'.....
 1050 b7010000 93810108 8bc02100 8bc02102  ..........!...!.
 1060 2b97cf00 2bc21f00 1301a000 8bc02800  +...+.........(.
 1070 8bc02802 0b680200 eff0cfae 8b6c0800  ..(..h.......l..
 1080 0bed0800 1301a000 8bc02900 8bc02902  ..........)...).
 1090 0b680200 eff00fad 8b6d0800 0bee0800  .h.......m......
 10a0 1301a000 8b402200 8b402202 0b680200  .....@"..@"..h..
 10b0 eff04fab 0b630800 8be30800 1301a000  ..O..c..........
 10c0 8bc02200 8bc02202 0b680200 eff08fa9  .."..."..h......
 10d0 0b640800 8be40800 1301a000 8b402300  .d...........@#.
 10e0 8b402302 0b680200 eff0cfa7 0b600800  .@#..h.......`..
 10f0 8be00800 2b899d01 ab29ae01 0bea0f00  ....+....)......
 1100 eff00f9a 8b6e0800 0bef0800 ef004037  .....n........@7
 1110 0b610800 8be10800 2b096400 aba97400  .a......+.d...t.
 1120 0bea0f00 eff0cf97 0b650100 8be50100  .........e......
 1130 eff0cfa2 1301a000 8b402700 8b402702  .........@'..@'.
 1140 eff0cfa1 0b620800 8be20800 0b650000  .....b.......e..
 1150 8be50000 0b680100 8be80100 eff00fa0  .....h..........
 1160 ab0d4800 2bae5800 2b95cd00 ab35de00  ..H.+.X.+....5..
 1170 8b8dad00 0b0ebe00 1301b001 8bd02700  ..............'.
 1180 8bd02702 1301d001 8b402700 8b402702  ..'......@'..@'.
 1190 67800000 13016000 8b402500 8b402502  g.....`..@%..@%.
 11a0 8bc02500 8bc02502 2bc51f00 fbe5b500  ..%...%.+.......
 11b0 13016000 7b131000 0b512600 13011100  ..`.{....Q&.....
 11c0 13000000 67800000 13019001 7b131000  ....g.......{...
 11d0 0b512600 13011100 13000000 67800000  .Q&.........g...
 11e0 fbefff01 37030000 13030334 b7030000  ....7......4....
 11f0 93830338 37040000 13040444 b7040000  ...87......D....
 1200 93840430 b7060000 9386063c 37070000  ...0.......<7...
 1210 13070740 1301c000 b7010000 93810108  ...@............
 1220 8bc02100 8bc02102 1301d001 8bc02300  ..!...!.......#.
 1230 8bc02302 0b90df01 0bb0ef01 7321007c  ..#.........s!.|
 1240 13711100 63080122 0b90ce00 0b30df00  .q..c..".....0..
 1250 7321007c 13711100 630e0120 2b97cf00  s!.|.q..c.. +...
 1260 ef000022 0b640800 8be40800 130ba000  ...".d..........
 1270 930bb000 130c0001 930c1001 1301a000  ................
 1280 8b402300 8b402302 0b90af00 0bb0bf00  .@#..@#.........
 1290 7321007c 13711100 630e011c 0b10c500  s!.|.q..c.......
 12a0 0bb0d500 7321007c 13711100 6304011c  ....s!.|.q..c...
 12b0 eff0cf8a 0b610800 8be10800 fbb12180  .....a........!.
 12c0 7b31f181 1301a000 8bc02400 8bc02402  {1........$...$.
 12d0 0b680400 8be80400 eff04f88 0b600800  .h........O..`..
 12e0 8be00800 fbb00080 7b30f081 13010000  ........{0......
 12f0 370d0000 130d0d58 8b502d30 8b502d32  7......X.P-0.P-2
 1300 8b502d34 8b502d36 1301c000 b7010000  .P-4.P-6........
 1310 93810104 8bc02100 8bc02102 370e0000  ......!...!.7...
 1320 130e0e00 fbec9c01 7b6dad01 abcd1f00  ........{m......
 1330 7b6ece01 fbeede01 7b6fef01 37060000  {n......{o..7...
 1340 13060658 eff05fe8 37050000 1305050c  ...X.._.7.......
 1350 b7050000 93850510 eff0dfe3 33850600  ............3...
 1360 b3050700 eff01fe3 370d0000 130d0d58  ........7......X
 1370 930d0d18 130d0d0c efe05fff eff0dfe4  .........._.....
 1380 370d0000 130d0d58 7b102602 13010000  7......X{.&.....
 1390 8b402d30 8b402d32 8b402d34 8b402d36  .@-0.@-2.@-4.@-6
 13a0 2b000000 aba01000 f321007c 93f11100  +........!.|....
 13b0 2b012100 aba13100 7322007c 13721200  +.!...1.s".|.r..
 13c0 13010000 8b502d30 8b502d32 8b502d34  .....P-0.P-2.P-4
 13d0 8b502d36 b3623200 b30d0d00 63860202  .P-6.b2.....c...
 13e0 efe0dff8 13060d00 eff01fde 63960100  ............c...
 13f0 930d0d18 6f004001 63160200 930d0d0c  ....o.@.c.......
 1400 6f008000 930d0d24 efe05ff6 13060d00  o......$.._.....
 1410 eff09fdb 13000000 1301c000 b7010000  ................
 1420 93810104 8bc02100 8bc02102 2b97cf00  ......!...!.+...
 1430 ef000005 0be50c00 8b650d00 efe09ff1  .........e......
 1440 1301c000 b7010000 93810108 8bc02100  ..............!.
 1450 8bc02102 2b12c800 abb2d800 0b024800  ..!.+.........H.
 1460 8b825800 13014000 8b502400 8b502402  ..X...@..P$..P$.
 1470 67800000 731000c0 731000c0 731000c0  g...s...s...s...
 1480 2b412640 abb1f601 fbb12180 7b31f181  +A&@......!.{1..
 1490 2bc81f00 8be80f00 7b10b600 0b650800  +.......{....e..
 14a0 8be50800 efe09feb 2b012100 aba13100  ........+.!...1.
 14b0 7321007c 13711100 63080100 0be50e00  s!.|.q..c.......
 14c0 8b650f00 efe09fe9 13000000 67800000  .e..........g...
 14d0 8b6b0900 0bec0900 8bec0500 0b6d0600  .k...........m..
 14e0 ef008004 8b6d0a00 0bee0a00 0be90b00  .....m..........
 14f0 8b690c00 8be50c00 0b660d00 2bc52f00  .i.......f..+./.
 1500 2b06a620 ab95d500 2b36e600 ef00c001  +.. ....+6......
 1510 0be90b00 8b690c00 0b905f61 0b0aba07  .....i...._a....
 1520 8b8aca07 67800000 abc01f00 2bc11f00  ....g.......+...
 1530 7bf12f7e ab811000 2b222100 7b72f281  {./~....+"!.{r..
 1540 7bf24f7e 7bea2001 fb6a3101 fba24001  {.O~{. ..j1...@.
 1550 7b235101 7beab100 fb6ac200 fbe04001  {#Q.{....j....@.
 1560 7b615101 fba02001 7b213101 fbe21200  {aQ... .{!1.....
 1570 7b632300 fba0b100 7b21c200 fbe21200  {c#.....{!......
 1580 7b632300 7b10b600 fba02101 7b213201  {c#.{.....!.{!2.
 1590 fbe05000 7b616100 fba1b100 7b22c200  ..P.{aa.....{"..
 15a0 fbe03000 7b614100 ab811000 2b222100  ..0.{aA.....+"!.
 15b0 7b72f281 7bf24f7e 7b6a3a00 fbea4a00  {r..{.O~{j:...J.
 15c0 67800000                             g...            
Contents of section .rodata.otbn.data:
 0000 ef2aecd3 edc8852a 9dd12e8a 8d3956c6  .*.....*.....9V.
 0010 5a871350 8f081403 124181fe 6e9c1d18  Z..P.....A..n...
 0020 192df8e3 6b058e98 e4e73ee2 a72f31b3  .-..k.....>../1.
 0030 00000000 00000000 00000000 00000000  ................
 0040 ffffffff 00000000 00000000 ffffffff  ................
 0050 feffffff ffffffff ffffffff ffffffff  ................
 0060 ffffffff ffffffff ffffffff ffffffff  ................
 0070 00000000 00000000 00000000 00000000  ................
 0080 7329c5cc 6a19ecec 7aa7b048 b20d1a58  s)..j...z..H...X
 0090 df2d37f4 814d63c7 ffffffff ffffffff  .-7..Mc.........
 00a0 ffffffff ffffffff ffffffff ffffffff  ................
 00b0 00000000 00000000 00000000 00000000  ................
 00c0 b70a7672 385e543a 6c2955bf 5df20255  ..vr8^T:l)U.]..U
 00d0 382a5482 e041f759 989ba78b 623b1d6e  8*T..A.Y....b;.n
 00e0 74ad20f3 1ec7b18e 37058bbe 22ca87aa  t. .....7..."...
 00f0 00000000 00000000 00000000 00000000  ................
 0100 5f0eea90 7c1d437a 9d817e1d ceb1600a  _...|.Cz..~...`.
 0110 c0b8f0b5 1331dae9 7c149a28 bd1df4f8  .....1..|..(....
 0120 29dc9292 bf989e5d 6f2c2696 4ade1736  )......]o,&.J..6
 0130 00000000 00000000 00000000 00000000  ................
 0140 00000000 00000000 00000000 00000000  ................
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
 0320 00000000 00000000 00000000 00000000  ................
 0330 00000000 00000000 00000000 00000000  ................
 0340 00000000 00000000 00000000 00000000  ................
 0350 00000000 00000000 00000000 00000000  ................
 0360 00000000 00000000 00000000 00000000  ................
 0370 00000000 00000000 00000000 00000000  ................
 0380 00000000 00000000 00000000 00000000  ................
 0390 00000000 00000000 00000000 00000000  ................
 03a0 00000000 00000000 00000000 00000000  ................
 03b0 00000000 00000000 00000000 00000000  ................
 03c0 00000000 00000000 00000000 00000000  ................
 03d0 00000000 00000000 00000000 00000000  ................
 03e0 00000000 00000000 00000000 00000000  ................
 03f0 00000000 00000000 00000000 00000000  ................
 0400 00000000 00000000 00000000 00000000  ................
 0410 00000000 00000000 00000000 00000000  ................
 0420 00000000 00000000 00000000 00000000  ................
 0430 00000000 00000000 00000000 00000000  ................
 0440 00000000 00000000 00000000 00000000  ................
 0450 00000000 00000000 00000000 00000000  ................
 0460 00000000 00000000 00000000 00000000  ................
 0470 00000000 00000000 00000000 00000000  ................

Disassembly of section .rodata.otbn.text:

00000000 <_otbn_local_app_otbn_ecc_p384__imem_start>:
       0:	00000137          	lui	x2,0x0
       4:	18010113          	addi	x2,x2,384 # 180 <_otbn_local_app_otbn_ecc_p384_mode>
       8:	00012103          	lw	x2,0(x2)
       c:	3d400193          	addi	x3,x0,980
      10:	00311463          	bne	x2,x3,18 <_otbn_local_app_otbn_ecc_p384__imem_start+0x18>
      14:	6950006f          	jal	x0,ea8 <_otbn_local_app_otbn_ecc_p384_p384_ecdsa_generate_k>
      18:	15b00193          	addi	x3,x0,347
      1c:	00311463          	bne	x2,x3,24 <_otbn_local_app_otbn_ecc_p384__imem_start+0x24>
      20:	6750006f          	jal	x0,e94 <_otbn_local_app_otbn_ecc_p384_p384_ecdsa_sign>
      24:	72700193          	addi	x3,x0,1831
      28:	00311463          	bne	x2,x3,30 <_otbn_local_app_otbn_ecc_p384__imem_start+0x30>
      2c:	6750006f          	jal	x0,ea0 <_otbn_local_app_otbn_ecc_p384_p384_ecdsa_verify>
      30:	5ec00193          	addi	x3,x0,1516
      34:	00311463          	bne	x2,x3,3c <_otbn_local_app_otbn_ecc_p384__imem_start+0x3c>
      38:	21d0006f          	jal	x0,a54 <_otbn_local_app_otbn_ecc_p384_p384_ecdh_shared_key>
      3c:	c0001073          	unimp

00000040 <_otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic>:
      40:	001fc0ab          	bn.addi        w1, w31, 1
      44:	001fc12b          	bn.addi        w2, w31, 1
      48:	7e2ff17b          	bn.rshi        w2, w31, w2 >> 127
      4c:	001a61fb          	bn.xor         w3, w20, w1
      50:	002ae27b          	bn.xor         w4, w21, w2
      54:	001191ab          	bn.sub         w3, w3, w1
      58:	0022322b          	bn.subb        w4, w4, w2
      5c:	01ff9fab          	bn.sub         w31, w31, w31
      60:	81f2727b          	bn.rshi        w4, w4, w31 >> 129
      64:	7e4ff27b          	bn.rshi        w4, w31, w4 >> 127
      68:	0141e1fb          	bn.xor         w3, w3, w20
      6c:	0152627b          	bn.xor         w4, w4, w21
      70:	00a0e0fb          	bn.xor         w1, w1, w10
      74:	00b1617b          	bn.xor         w2, w2, w11
      78:	001a6a7b          	bn.xor         w20, w20, w1
      7c:	002aeafb          	bn.xor         w21, w21, w2
      80:	001a1a2b          	bn.sub         w20, w20, w1
      84:	002abaab          	bn.subb        w21, w21, w2
      88:	01ff9fab          	bn.sub         w31, w31, w31
      8c:	81fafafb          	bn.rshi        w21, w21, w31 >> 129
      90:	7f5ffafb          	bn.rshi        w21, w31, w21 >> 127
      94:	001fce2b          	bn.addi        w28, w31, 1
      98:	001fceab          	bn.addi        w29, w31, 1
      9c:	014e6a7b          	bn.xor         w20, w28, w20
      a0:	015eeafb          	bn.xor         w21, w29, w21
      a4:	003a6a7b          	bn.xor         w20, w20, w3
      a8:	004aeafb          	bn.xor         w21, w21, w4
      ac:	014e6a7b          	bn.xor         w20, w28, w20
      b0:	015eeafb          	bn.xor         w21, w29, w21
      b4:	00008067          	jalr	x0,0(x1)

000000b8 <_otbn_local_app_otbn_ecc_p384_p384_base_mult>:
      b8:	00000a37          	lui	x20,0x0
      bc:	0c0a0a13          	addi	x20,x20,192 # c0 <_otbn_local_app_otbn_ecc_p384_p384_gx>
      c0:	00000ab7          	lui	x21,0x0
      c4:	100a8a93          	addi	x21,x21,256 # 100 <_otbn_local_app_otbn_ecc_p384_p384_gy>
      c8:	00000e37          	lui	x28,0x0
      cc:	000e0e13          	addi	x28,x28,0 # 0 <_otbn_local_app_otbn_ecc_p384__imem_start>
      d0:	00000f37          	lui	x30,0x0
      d4:	580f0f13          	addi	x30,x30,1408 # 580 <_otbn_local_app_otbn_ecc_p384__dmem_bss_offset+0x100>
      d8:	000008b7          	lui	x17,0x0
      dc:	1c088893          	addi	x17,x17,448 # 1c0 <_otbn_local_app_otbn_ecc_p384_d0>
      e0:	000009b7          	lui	x19,0x0
      e4:	20098993          	addi	x19,x19,512 # 200 <_otbn_local_app_otbn_ecc_p384_d1>
      e8:	00a00113          	addi	x2,x0,10
      ec:	000001b7          	lui	x3,0x0
      f0:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_ecc_p384_p384_n>
      f4:	0021c08b          	bn.lid         x2++, 0(x3)
      f8:	0221c08b          	bn.lid         x2++, 32(x3)
      fc:	000001b7          	lui	x3,0x0
     100:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic>
     104:	0021c08b          	bn.lid         x2++, 0(x3)
     108:	0221c08b          	bn.lid         x2++, 32(x3)
     10c:	01ffeffb          	bn.xor         w31, w31, w31
     110:	26d000ef          	jal	x1,b7c <_otbn_local_app_otbn_ecc_p384_scalar_mult_int_p384>
     114:	6fc000ef          	jal	x1,810 <_otbn_local_app_otbn_ecc_p384_proj_to_affine_p384>
     118:	00000a37          	lui	x20,0x0
     11c:	3c0a0a13          	addi	x20,x20,960 # 3c0 <_otbn_local_app_otbn_ecc_p384_x>
     120:	00000ab7          	lui	x21,0x0
     124:	400a8a93          	addi	x21,x21,1024 # 400 <_otbn_local_app_otbn_ecc_p384_y>
     128:	01900113          	addi	x2,x0,25
     12c:	002a508b          	bn.sid         x2++, 0(x20)
     130:	022a508b          	bn.sid         x2++, 32(x20)
     134:	002ad08b          	bn.sid         x2++, 0(x21)
     138:	022ad08b          	bn.sid         x2++, 32(x21)
     13c:	00008067          	jalr	x0,0(x1)

00000140 <_otbn_local_app_otbn_ecc_p384_mul384>:
     140:	0105103b          	bn.mulqacc.z   w10.0, w16.0, 0
     144:	0905203b          	bn.mulqacc     w10.0, w16.1, 64
     148:	4305293b          	bn.mulqacc.so  w18.l, w10.1, w16.0, 64
     14c:	1105003b          	bn.mulqacc     w10.0, w16.2, 0
     150:	0b05003b          	bn.mulqacc     w10.1, w16.1, 0
     154:	0505003b          	bn.mulqacc     w10.2, w16.0, 0
     158:	1905203b          	bn.mulqacc     w10.0, w16.3, 64
     15c:	1305203b          	bn.mulqacc     w10.1, w16.2, 64
     160:	0d05203b          	bn.mulqacc     w10.2, w16.1, 64
     164:	6705293b          	bn.mulqacc.so  w18.u, w10.3, w16.0, 64
     168:	0115003b          	bn.mulqacc     w10.0, w17.0, 0
     16c:	1b05003b          	bn.mulqacc     w10.1, w16.3, 0
     170:	1505003b          	bn.mulqacc     w10.2, w16.2, 0
     174:	0f05003b          	bn.mulqacc     w10.3, w16.1, 0
     178:	0105803b          	bn.mulqacc     w11.0, w16.0, 0
     17c:	0915203b          	bn.mulqacc     w10.0, w17.1, 64
     180:	0315203b          	bn.mulqacc     w10.1, w17.0, 64
     184:	1d05203b          	bn.mulqacc     w10.2, w16.3, 64
     188:	1705203b          	bn.mulqacc     w10.3, w16.2, 64
     18c:	0905a03b          	bn.mulqacc     w11.0, w16.1, 64
     190:	4305a9bb          	bn.mulqacc.so  w19.l, w11.1, w16.0, 64
     194:	0b15003b          	bn.mulqacc     w10.1, w17.1, 0
     198:	0515003b          	bn.mulqacc     w10.2, w17.0, 0
     19c:	1f05003b          	bn.mulqacc     w10.3, w16.3, 0
     1a0:	1105803b          	bn.mulqacc     w11.0, w16.2, 0
     1a4:	0b05803b          	bn.mulqacc     w11.1, w16.1, 0
     1a8:	0d15203b          	bn.mulqacc     w10.2, w17.1, 64
     1ac:	0715203b          	bn.mulqacc     w10.3, w17.0, 64
     1b0:	1905a03b          	bn.mulqacc     w11.0, w16.3, 64
     1b4:	7305a9bb          	bn.mulqacc.so  w19.u, w11.1, w16.2, 64
     1b8:	0f15003b          	bn.mulqacc     w10.3, w17.1, 0
     1bc:	0115803b          	bn.mulqacc     w11.0, w17.0, 0
     1c0:	1b05803b          	bn.mulqacc     w11.1, w16.3, 0
     1c4:	0915a03b          	bn.mulqacc     w11.0, w17.1, 64
     1c8:	4315aa3b          	bn.mulqacc.so  w20.l, w11.1, w17.0, 64
     1cc:	6b158a3b          	bn.mulqacc.so  w20.u, w11.1, w17.1, 0
     1d0:	00008067          	jalr	x0,0(x1)

000001d4 <_otbn_local_app_otbn_ecc_p384_mul448x128>:
     1d4:	0105103b          	bn.mulqacc.z   w10.0, w16.0, 0
     1d8:	0905203b          	bn.mulqacc     w10.0, w16.1, 64
     1dc:	4305293b          	bn.mulqacc.so  w18.l, w10.1, w16.0, 64
     1e0:	0b05003b          	bn.mulqacc     w10.1, w16.1, 0
     1e4:	0505003b          	bn.mulqacc     w10.2, w16.0, 0
     1e8:	0d05203b          	bn.mulqacc     w10.2, w16.1, 64
     1ec:	6705293b          	bn.mulqacc.so  w18.u, w10.3, w16.0, 64
     1f0:	0f05003b          	bn.mulqacc     w10.3, w16.1, 0
     1f4:	0105803b          	bn.mulqacc     w11.0, w16.0, 0
     1f8:	0305a03b          	bn.mulqacc     w11.1, w16.0, 64
     1fc:	4905a9bb          	bn.mulqacc.so  w19.l, w11.0, w16.1, 64
     200:	0505803b          	bn.mulqacc     w11.2, w16.0, 0
     204:	0b05803b          	bn.mulqacc     w11.1, w16.1, 0
     208:	6d05a9bb          	bn.mulqacc.so  w19.u, w11.2, w16.1, 64
     20c:	21ff8a3b          	bn.mulqacc.wo  w20, w31.0, w31.0, 0
     210:	00008067          	jalr	x0,0(x1)

00000214 <_otbn_local_app_otbn_ecc_p384_p384_reduce_p>:
     214:	813a3afb          	bn.rshi        w21, w20, w19 >> 128
     218:	215a8bab          	bn.add         w23, w21, w21 << 128
     21c:	615fac2b          	bn.addc        w24, w31, w21 >> 128
     220:	195b8bab          	bn.add         w23, w23, w21 << 96
     224:	695c2c2b          	bn.addc        w24, w24, w21 >> 160
     228:	095b9bab          	bn.sub         w23, w23, w21 << 32
     22c:	795c3c2b          	bn.subb        w24, w24, w21 >> 224
     230:	01f05b7b          	bn.not         w22, w31
     234:	6169a9fb          	bn.and         w19, w19, w22 >> 128
     238:	0179092b          	bn.add         w18, w18, w23
     23c:	0189a9ab          	bn.addc        w19, w19, w24
     240:	814fbafb          	bn.rshi        w21, w31, w20 >> 128
     244:	215a8bab          	bn.add         w23, w21, w21 << 128
     248:	615fac2b          	bn.addc        w24, w31, w21 >> 128
     24c:	195b8bab          	bn.add         w23, w23, w21 << 96
     250:	695c2c2b          	bn.addc        w24, w24, w21 >> 160
     254:	095b9bab          	bn.sub         w23, w23, w21 << 32
     258:	795c3c2b          	bn.subb        w24, w24, w21 >> 224
     25c:	017989ab          	bn.add         w19, w19, w23
     260:	018faa2b          	bn.addc        w20, w31, w24
     264:	813a3afb          	bn.rshi        w21, w20, w19 >> 128
     268:	215a8bab          	bn.add         w23, w21, w21 << 128
     26c:	615fac2b          	bn.addc        w24, w31, w21 >> 128
     270:	195b8bab          	bn.add         w23, w23, w21 << 96
     274:	695c2c2b          	bn.addc        w24, w24, w21 >> 160
     278:	095b9bab          	bn.sub         w23, w23, w21 << 32
     27c:	795c3c2b          	bn.subb        w24, w24, w21 >> 224
     280:	6169a9fb          	bn.and         w19, w19, w22 >> 128
     284:	0179092b          	bn.add         w18, w18, w23
     288:	0189a9ab          	bn.addc        w19, w19, w24
     28c:	00c9182b          	bn.sub         w16, w18, w12
     290:	00d9b8ab          	bn.subb        w17, w19, w13
     294:	0109080b          	bn.sel         w16, w18, w16, c
     298:	0119888b          	bn.sel         w17, w19, w17, c
     29c:	00008067          	jalr	x0,0(x1)

000002a0 <_otbn_local_app_otbn_ecc_p384_p384_reduce_n>:
     2a0:	813a3afb          	bn.rshi        w21, w20, w19 >> 128
     2a4:	00ea903b          	bn.mulqacc.z   w21.0, w14.0, 0
     2a8:	08eaa03b          	bn.mulqacc     w21.0, w14.1, 64
     2ac:	42eaabbb          	bn.mulqacc.so  w23.l, w21.1, w14.0, 64
     2b0:	10ea803b          	bn.mulqacc     w21.0, w14.2, 0
     2b4:	0aea803b          	bn.mulqacc     w21.1, w14.1, 0
     2b8:	04ea803b          	bn.mulqacc     w21.2, w14.0, 0
     2bc:	12eaa03b          	bn.mulqacc     w21.1, w14.2, 64
     2c0:	0ceaa03b          	bn.mulqacc     w21.2, w14.1, 64
     2c4:	66eaabbb          	bn.mulqacc.so  w23.u, w21.3, w14.0, 64
     2c8:	14ea803b          	bn.mulqacc     w21.2, w14.2, 0
     2cc:	0eea803b          	bn.mulqacc     w21.3, w14.1, 0
     2d0:	36eaac3b          	bn.mulqacc.wo  w24, w21.3, w14.2, 64
     2d4:	01f05b7b          	bn.not         w22, w31
     2d8:	6169a9fb          	bn.and         w19, w19, w22 >> 128
     2dc:	0179092b          	bn.add         w18, w18, w23
     2e0:	0189a9ab          	bn.addc        w19, w19, w24
     2e4:	814fbafb          	bn.rshi        w21, w31, w20 >> 128
     2e8:	00ea903b          	bn.mulqacc.z   w21.0, w14.0, 0
     2ec:	08eaa03b          	bn.mulqacc     w21.0, w14.1, 64
     2f0:	42eaabbb          	bn.mulqacc.so  w23.l, w21.1, w14.0, 64
     2f4:	10ea803b          	bn.mulqacc     w21.0, w14.2, 0
     2f8:	0aea803b          	bn.mulqacc     w21.1, w14.1, 0
     2fc:	72eaabbb          	bn.mulqacc.so  w23.u, w21.1, w14.2, 64
     300:	21ff8c3b          	bn.mulqacc.wo  w24, w31.0, w31.0, 0
     304:	017989ab          	bn.add         w19, w19, w23
     308:	018faa2b          	bn.addc        w20, w31, w24
     30c:	813a3afb          	bn.rshi        w21, w20, w19 >> 128
     310:	00ea903b          	bn.mulqacc.z   w21.0, w14.0, 0
     314:	08eaa03b          	bn.mulqacc     w21.0, w14.1, 64
     318:	42eaabbb          	bn.mulqacc.so  w23.l, w21.1, w14.0, 64
     31c:	10ea803b          	bn.mulqacc     w21.0, w14.2, 0
     320:	0aea803b          	bn.mulqacc     w21.1, w14.1, 0
     324:	04ea803b          	bn.mulqacc     w21.2, w14.0, 0
     328:	12eaa03b          	bn.mulqacc     w21.1, w14.2, 64
     32c:	6ceaabbb          	bn.mulqacc.so  w23.u, w21.2, w14.1, 64
     330:	34ea8c3b          	bn.mulqacc.wo  w24, w21.2, w14.2, 0
     334:	6169a9fb          	bn.and         w19, w19, w22 >> 128
     338:	0179092b          	bn.add         w18, w18, w23
     33c:	0189a9ab          	bn.addc        w19, w19, w24
     340:	00c9182b          	bn.sub         w16, w18, w12
     344:	00d9b8ab          	bn.subb        w17, w19, w13
     348:	0109080b          	bn.sel         w16, w18, w16, c
     34c:	0119888b          	bn.sel         w17, w19, w17, c
     350:	00008067          	jalr	x0,0(x1)

00000354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>:
     354:	dedff0ef          	jal	x1,140 <_otbn_local_app_otbn_ecc_p384_mul384>
     358:	ebdff06f          	jal	x0,214 <_otbn_local_app_otbn_ecc_p384_p384_reduce_p>

0000035c <_otbn_local_app_otbn_ecc_p384_p384_mulmod_n>:
     35c:	de5ff0ef          	jal	x1,140 <_otbn_local_app_otbn_ecc_p384_mul384>
     360:	f41ff06f          	jal	x0,2a0 <_otbn_local_app_otbn_ecc_p384_p384_reduce_n>

00000364 <_otbn_local_app_otbn_ecc_p384_p384_mulmod448x128_n>:
     364:	e71ff0ef          	jal	x1,1d4 <_otbn_local_app_otbn_ecc_p384_mul448x128>
     368:	f39ff06f          	jal	x0,2a0 <_otbn_local_app_otbn_ecc_p384_p384_reduce_n>

0000036c <_otbn_local_app_otbn_ecc_p384_proj_add_p384>:
     36c:	016d400b          	bn.lid         x22, 0(x26)
     370:	037d400b          	bn.lid         x23, 32(x26)
     374:	018dc00b          	bn.lid         x24, 0(x27)
     378:	039dc00b          	bn.lid         x25, 32(x27)
     37c:	fd9ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     380:	0008600b          	bn.mov         w0, w16
     384:	0008e08b          	bn.mov         w1, w17
     388:	056d400b          	bn.lid         x22, 64(x26)
     38c:	077d400b          	bn.lid         x23, 96(x26)
     390:	058dc00b          	bn.lid         x24, 64(x27)
     394:	079dc00b          	bn.lid         x25, 96(x27)
     398:	fbdff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     39c:	0008610b          	bn.mov         w2, w16
     3a0:	0008e18b          	bn.mov         w3, w17
     3a4:	096d400b          	bn.lid         x22, 128(x26)
     3a8:	0b7d400b          	bn.lid         x23, 160(x26)
     3ac:	098dc00b          	bn.lid         x24, 128(x27)
     3b0:	0b9dc00b          	bn.lid         x25, 160(x27)
     3b4:	fa1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     3b8:	0008620b          	bn.mov         w4, w16
     3bc:	0008e28b          	bn.mov         w5, w17
     3c0:	016d400b          	bn.lid         x22, 0(x26)
     3c4:	037d400b          	bn.lid         x23, 32(x26)
     3c8:	058d400b          	bn.lid         x24, 64(x26)
     3cc:	079d400b          	bn.lid         x25, 96(x26)
     3d0:	0105082b          	bn.add         w16, w10, w16
     3d4:	0115a8ab          	bn.addc        w17, w11, w17
     3d8:	00c8152b          	bn.sub         w10, w16, w12
     3dc:	00d8b5ab          	bn.subb        w11, w17, w13
     3e0:	00a8030b          	bn.sel         w6, w16, w10, c
     3e4:	00b8838b          	bn.sel         w7, w17, w11, c
     3e8:	016dc00b          	bn.lid         x22, 0(x27)
     3ec:	037dc00b          	bn.lid         x23, 32(x27)
     3f0:	058dc00b          	bn.lid         x24, 64(x27)
     3f4:	079dc00b          	bn.lid         x25, 96(x27)
     3f8:	0105082b          	bn.add         w16, w10, w16
     3fc:	0115a8ab          	bn.addc        w17, w11, w17
     400:	00c8152b          	bn.sub         w10, w16, w12
     404:	00d8b5ab          	bn.subb        w11, w17, w13
     408:	00a8040b          	bn.sel         w8, w16, w10, c
     40c:	00b8848b          	bn.sel         w9, w17, w11, c
     410:	0003650b          	bn.mov         w10, w6
     414:	0003e58b          	bn.mov         w11, w7
     418:	0004680b          	bn.mov         w16, w8
     41c:	0004e88b          	bn.mov         w17, w9
     420:	f35ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     424:	0008630b          	bn.mov         w6, w16
     428:	0008e38b          	bn.mov         w7, w17
     42c:	0020082b          	bn.add         w16, w0, w2
     430:	0030a8ab          	bn.addc        w17, w1, w3
     434:	00c8152b          	bn.sub         w10, w16, w12
     438:	00d8b5ab          	bn.subb        w11, w17, w13
     43c:	00a8040b          	bn.sel         w8, w16, w10, c
     440:	00b8848b          	bn.sel         w9, w17, w11, c
     444:	0083182b          	bn.sub         w16, w6, w8
     448:	0093b8ab          	bn.subb        w17, w7, w9
     44c:	00c8052b          	bn.add         w10, w16, w12
     450:	00d8a5ab          	bn.addc        w11, w17, w13
     454:	0105030b          	bn.sel         w6, w10, w16, c
     458:	0115838b          	bn.sel         w7, w11, w17, c
     45c:	056d400b          	bn.lid         x22, 64(x26)
     460:	077d400b          	bn.lid         x23, 96(x26)
     464:	098d400b          	bn.lid         x24, 128(x26)
     468:	0b9d400b          	bn.lid         x25, 160(x26)
     46c:	0105082b          	bn.add         w16, w10, w16
     470:	0115a8ab          	bn.addc        w17, w11, w17
     474:	00c8152b          	bn.sub         w10, w16, w12
     478:	00d8b5ab          	bn.subb        w11, w17, w13
     47c:	00a8040b          	bn.sel         w8, w16, w10, c
     480:	00b8848b          	bn.sel         w9, w17, w11, c
     484:	056dc00b          	bn.lid         x22, 64(x27)
     488:	077dc00b          	bn.lid         x23, 96(x27)
     48c:	098dc00b          	bn.lid         x24, 128(x27)
     490:	0b9dc00b          	bn.lid         x25, 160(x27)
     494:	0105082b          	bn.add         w16, w10, w16
     498:	0115a8ab          	bn.addc        w17, w11, w17
     49c:	00c8152b          	bn.sub         w10, w16, w12
     4a0:	00d8b5ab          	bn.subb        w11, w17, w13
     4a4:	00a80c8b          	bn.sel         w25, w16, w10, c
     4a8:	00b88d0b          	bn.sel         w26, w17, w11, c
     4ac:	0004650b          	bn.mov         w10, w8
     4b0:	0004e58b          	bn.mov         w11, w9
     4b4:	000ce80b          	bn.mov         w16, w25
     4b8:	000d688b          	bn.mov         w17, w26
     4bc:	e99ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     4c0:	0008640b          	bn.mov         w8, w16
     4c4:	0008e48b          	bn.mov         w9, w17
     4c8:	0041082b          	bn.add         w16, w2, w4
     4cc:	0051a8ab          	bn.addc        w17, w3, w5
     4d0:	00c8152b          	bn.sub         w10, w16, w12
     4d4:	00d8b5ab          	bn.subb        w11, w17, w13
     4d8:	00a80c8b          	bn.sel         w25, w16, w10, c
     4dc:	00b88d0b          	bn.sel         w26, w17, w11, c
     4e0:	0194182b          	bn.sub         w16, w8, w25
     4e4:	01a4b8ab          	bn.subb        w17, w9, w26
     4e8:	00c8052b          	bn.add         w10, w16, w12
     4ec:	00d8a5ab          	bn.addc        w11, w17, w13
     4f0:	0105040b          	bn.sel         w8, w10, w16, c
     4f4:	0115848b          	bn.sel         w9, w11, w17, c
     4f8:	016d400b          	bn.lid         x22, 0(x26)
     4fc:	037d400b          	bn.lid         x23, 32(x26)
     500:	098d400b          	bn.lid         x24, 128(x26)
     504:	0b9d400b          	bn.lid         x25, 160(x26)
     508:	0105082b          	bn.add         w16, w10, w16
     50c:	0115a8ab          	bn.addc        w17, w11, w17
     510:	00c8152b          	bn.sub         w10, w16, w12
     514:	00d8b5ab          	bn.subb        w11, w17, w13
     518:	00a80c8b          	bn.sel         w25, w16, w10, c
     51c:	00b88d0b          	bn.sel         w26, w17, w11, c
     520:	016dc00b          	bn.lid         x22, 0(x27)
     524:	037dc00b          	bn.lid         x23, 32(x27)
     528:	098dc00b          	bn.lid         x24, 128(x27)
     52c:	0b9dc00b          	bn.lid         x25, 160(x27)
     530:	0105082b          	bn.add         w16, w10, w16
     534:	0115a8ab          	bn.addc        w17, w11, w17
     538:	00c8152b          	bn.sub         w10, w16, w12
     53c:	00d8b5ab          	bn.subb        w11, w17, w13
     540:	00a80d8b          	bn.sel         w27, w16, w10, c
     544:	00b88e0b          	bn.sel         w28, w17, w11, c
     548:	000ce50b          	bn.mov         w10, w25
     54c:	000d658b          	bn.mov         w11, w26
     550:	000de80b          	bn.mov         w16, w27
     554:	000e688b          	bn.mov         w17, w28
     558:	dfdff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     55c:	00086c8b          	bn.mov         w25, w16
     560:	0008ed0b          	bn.mov         w26, w17
     564:	0040082b          	bn.add         w16, w0, w4
     568:	0050a8ab          	bn.addc        w17, w1, w5
     56c:	00c8152b          	bn.sub         w10, w16, w12
     570:	00d8b5ab          	bn.subb        w11, w17, w13
     574:	00a80d8b          	bn.sel         w27, w16, w10, c
     578:	00b88e0b          	bn.sel         w28, w17, w11, c
     57c:	01bc982b          	bn.sub         w16, w25, w27
     580:	01cd38ab          	bn.subb        w17, w26, w28
     584:	00c8052b          	bn.add         w10, w16, w12
     588:	00d8a5ab          	bn.addc        w11, w17, w13
     58c:	01050d8b          	bn.sel         w27, w10, w16, c
     590:	01158e0b          	bn.sel         w28, w11, w17, c
     594:	016e400b          	bn.lid         x22, 0(x28)
     598:	037e400b          	bn.lid         x23, 32(x28)
     59c:	0002680b          	bn.mov         w16, w4
     5a0:	0002e88b          	bn.mov         w17, w5
     5a4:	db1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     5a8:	00086e8b          	bn.mov         w29, w16
     5ac:	0008ef0b          	bn.mov         w30, w17
     5b0:	01dd982b          	bn.sub         w16, w27, w29
     5b4:	01ee38ab          	bn.subb        w17, w28, w30
     5b8:	00c8052b          	bn.add         w10, w16, w12
     5bc:	00d8a5ab          	bn.addc        w11, w17, w13
     5c0:	01050c8b          	bn.sel         w25, w10, w16, c
     5c4:	01158d0b          	bn.sel         w26, w11, w17, c
     5c8:	019c882b          	bn.add         w16, w25, w25
     5cc:	01ad28ab          	bn.addc        w17, w26, w26
     5d0:	00c8152b          	bn.sub         w10, w16, w12
     5d4:	00d8b5ab          	bn.subb        w11, w17, w13
     5d8:	00a80e8b          	bn.sel         w29, w16, w10, c
     5dc:	00b88f0b          	bn.sel         w30, w17, w11, c
     5e0:	01dc882b          	bn.add         w16, w25, w29
     5e4:	01ed28ab          	bn.addc        w17, w26, w30
     5e8:	00c8152b          	bn.sub         w10, w16, w12
     5ec:	00d8b5ab          	bn.subb        w11, w17, w13
     5f0:	00a80c8b          	bn.sel         w25, w16, w10, c
     5f4:	00b88d0b          	bn.sel         w26, w17, w11, c
     5f8:	0191182b          	bn.sub         w16, w2, w25
     5fc:	01a1b8ab          	bn.subb        w17, w3, w26
     600:	00c8052b          	bn.add         w10, w16, w12
     604:	00d8a5ab          	bn.addc        w11, w17, w13
     608:	01050e8b          	bn.sel         w29, w10, w16, c
     60c:	01158f0b          	bn.sel         w30, w11, w17, c
     610:	0191082b          	bn.add         w16, w2, w25
     614:	01a1a8ab          	bn.addc        w17, w3, w26
     618:	00c8152b          	bn.sub         w10, w16, w12
     61c:	00d8b5ab          	bn.subb        w11, w17, w13
     620:	00a80c8b          	bn.sel         w25, w16, w10, c
     624:	00b88d0b          	bn.sel         w26, w17, w11, c
     628:	016e400b          	bn.lid         x22, 0(x28)
     62c:	037e400b          	bn.lid         x23, 32(x28)
     630:	000de80b          	bn.mov         w16, w27
     634:	000e688b          	bn.mov         w17, w28
     638:	d1dff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     63c:	00086d8b          	bn.mov         w27, w16
     640:	0008ee0b          	bn.mov         w28, w17
     644:	0042082b          	bn.add         w16, w4, w4
     648:	0052a8ab          	bn.addc        w17, w5, w5
     64c:	00c8152b          	bn.sub         w10, w16, w12
     650:	00d8b5ab          	bn.subb        w11, w17, w13
     654:	00a8010b          	bn.sel         w2, w16, w10, c
     658:	00b8818b          	bn.sel         w3, w17, w11, c
     65c:	0041082b          	bn.add         w16, w2, w4
     660:	0051a8ab          	bn.addc        w17, w3, w5
     664:	00c8152b          	bn.sub         w10, w16, w12
     668:	00d8b5ab          	bn.subb        w11, w17, w13
     66c:	00a8020b          	bn.sel         w4, w16, w10, c
     670:	00b8828b          	bn.sel         w5, w17, w11, c
     674:	004d982b          	bn.sub         w16, w27, w4
     678:	005e38ab          	bn.subb        w17, w28, w5
     67c:	00c8052b          	bn.add         w10, w16, w12
     680:	00d8a5ab          	bn.addc        w11, w17, w13
     684:	01050d8b          	bn.sel         w27, w10, w16, c
     688:	01158e0b          	bn.sel         w28, w11, w17, c
     68c:	000d982b          	bn.sub         w16, w27, w0
     690:	001e38ab          	bn.subb        w17, w28, w1
     694:	00c8052b          	bn.add         w10, w16, w12
     698:	00d8a5ab          	bn.addc        w11, w17, w13
     69c:	01050d8b          	bn.sel         w27, w10, w16, c
     6a0:	01158e0b          	bn.sel         w28, w11, w17, c
     6a4:	01bd882b          	bn.add         w16, w27, w27
     6a8:	01ce28ab          	bn.addc        w17, w28, w28
     6ac:	00c8152b          	bn.sub         w10, w16, w12
     6b0:	00d8b5ab          	bn.subb        w11, w17, w13
     6b4:	00a8010b          	bn.sel         w2, w16, w10, c
     6b8:	00b8818b          	bn.sel         w3, w17, w11, c
     6bc:	01b1082b          	bn.add         w16, w2, w27
     6c0:	01c1a8ab          	bn.addc        w17, w3, w28
     6c4:	00c8152b          	bn.sub         w10, w16, w12
     6c8:	00d8b5ab          	bn.subb        w11, w17, w13
     6cc:	00a80d8b          	bn.sel         w27, w16, w10, c
     6d0:	00b88e0b          	bn.sel         w28, w17, w11, c
     6d4:	0000082b          	bn.add         w16, w0, w0
     6d8:	0010a8ab          	bn.addc        w17, w1, w1
     6dc:	00c8152b          	bn.sub         w10, w16, w12
     6e0:	00d8b5ab          	bn.subb        w11, w17, w13
     6e4:	00a8010b          	bn.sel         w2, w16, w10, c
     6e8:	00b8818b          	bn.sel         w3, w17, w11, c
     6ec:	0001082b          	bn.add         w16, w2, w0
     6f0:	0011a8ab          	bn.addc        w17, w3, w1
     6f4:	00c8152b          	bn.sub         w10, w16, w12
     6f8:	00d8b5ab          	bn.subb        w11, w17, w13
     6fc:	00a8000b          	bn.sel         w0, w16, w10, c
     700:	00b8808b          	bn.sel         w1, w17, w11, c
     704:	0040182b          	bn.sub         w16, w0, w4
     708:	0050b8ab          	bn.subb        w17, w1, w5
     70c:	00c8052b          	bn.add         w10, w16, w12
     710:	00d8a5ab          	bn.addc        w11, w17, w13
     714:	0105000b          	bn.sel         w0, w10, w16, c
     718:	0115808b          	bn.sel         w1, w11, w17, c
     71c:	0004650b          	bn.mov         w10, w8
     720:	0004e58b          	bn.mov         w11, w9
     724:	000de80b          	bn.mov         w16, w27
     728:	000e688b          	bn.mov         w17, w28
     72c:	c29ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     730:	0008610b          	bn.mov         w2, w16
     734:	0008e18b          	bn.mov         w3, w17
     738:	0000650b          	bn.mov         w10, w0
     73c:	0000e58b          	bn.mov         w11, w1
     740:	000de80b          	bn.mov         w16, w27
     744:	000e688b          	bn.mov         w17, w28
     748:	c0dff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     74c:	0008620b          	bn.mov         w4, w16
     750:	0008e28b          	bn.mov         w5, w17
     754:	000ce50b          	bn.mov         w10, w25
     758:	000d658b          	bn.mov         w11, w26
     75c:	000ee80b          	bn.mov         w16, w29
     760:	000f688b          	bn.mov         w17, w30
     764:	bf1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     768:	00086d8b          	bn.mov         w27, w16
     76c:	0008ee0b          	bn.mov         w28, w17
     770:	004d882b          	bn.add         w16, w27, w4
     774:	005e28ab          	bn.addc        w17, w28, w5
     778:	00c8152b          	bn.sub         w10, w16, w12
     77c:	00d8b5ab          	bn.subb        w11, w17, w13
     780:	00a80d8b          	bn.sel         w27, w16, w10, c
     784:	00b88e0b          	bn.sel         w28, w17, w11, c
     788:	0003650b          	bn.mov         w10, w6
     78c:	0003e58b          	bn.mov         w11, w7
     790:	000ce80b          	bn.mov         w16, w25
     794:	000d688b          	bn.mov         w17, w26
     798:	bbdff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     79c:	00086c8b          	bn.mov         w25, w16
     7a0:	0008ed0b          	bn.mov         w26, w17
     7a4:	002c982b          	bn.sub         w16, w25, w2
     7a8:	003d38ab          	bn.subb        w17, w26, w3
     7ac:	00c8052b          	bn.add         w10, w16, w12
     7b0:	00d8a5ab          	bn.addc        w11, w17, w13
     7b4:	01050c8b          	bn.sel         w25, w10, w16, c
     7b8:	01158d0b          	bn.sel         w26, w11, w17, c
     7bc:	0004650b          	bn.mov         w10, w8
     7c0:	0004e58b          	bn.mov         w11, w9
     7c4:	000ee80b          	bn.mov         w16, w29
     7c8:	000f688b          	bn.mov         w17, w30
     7cc:	b89ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     7d0:	00086e8b          	bn.mov         w29, w16
     7d4:	0008ef0b          	bn.mov         w30, w17
     7d8:	0003650b          	bn.mov         w10, w6
     7dc:	0003e58b          	bn.mov         w11, w7
     7e0:	0000680b          	bn.mov         w16, w0
     7e4:	0000e88b          	bn.mov         w17, w1
     7e8:	b6dff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     7ec:	0008610b          	bn.mov         w2, w16
     7f0:	0008e18b          	bn.mov         w3, w17
     7f4:	002e882b          	bn.add         w16, w29, w2
     7f8:	003f28ab          	bn.addc        w17, w30, w3
     7fc:	00c8152b          	bn.sub         w10, w16, w12
     800:	00d8b5ab          	bn.subb        w11, w17, w13
     804:	00a80e8b          	bn.sel         w29, w16, w10, c
     808:	00b88f0b          	bn.sel         w30, w17, w11, c
     80c:	00008067          	jalr	x0,0(x1)

00000810 <_otbn_local_app_otbn_ecc_p384_proj_to_affine_p384>:
     810:	000ee50b          	bn.mov         w10, w29
     814:	000f658b          	bn.mov         w11, w30
     818:	000ee80b          	bn.mov         w16, w29
     81c:	000f688b          	bn.mov         w17, w30
     820:	b35ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     824:	000ee50b          	bn.mov         w10, w29
     828:	000f658b          	bn.mov         w11, w30
     82c:	b29ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     830:	0008650b          	bn.mov         w10, w16
     834:	0008e58b          	bn.mov         w11, w17
     838:	b1dff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     83c:	000ee50b          	bn.mov         w10, w29
     840:	000f658b          	bn.mov         w11, w30
     844:	b11ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     848:	0008600b          	bn.mov         w0, w16
     84c:	0008e08b          	bn.mov         w1, w17
     850:	003011fb          	loopi          3, 4
     854:	0008650b          	bn.mov         w10, w16
     858:	0008e58b          	bn.mov         w11, w17
     85c:	af9ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     860:	00000013          	addi	x0,x0,0
     864:	0000650b          	bn.mov         w10, w0
     868:	0000e58b          	bn.mov         w11, w1
     86c:	ae9ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     870:	0008610b          	bn.mov         w2, w16
     874:	0008e18b          	bn.mov         w3, w17
     878:	0030137b          	loopi          6, 4
     87c:	0008650b          	bn.mov         w10, w16
     880:	0008e58b          	bn.mov         w11, w17
     884:	ad1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     888:	00000013          	addi	x0,x0,0
     88c:	0001650b          	bn.mov         w10, w2
     890:	0001e58b          	bn.mov         w11, w3
     894:	ac1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     898:	0008620b          	bn.mov         w4, w16
     89c:	0008e28b          	bn.mov         w5, w17
     8a0:	0030167b          	loopi          12, 4
     8a4:	0008650b          	bn.mov         w10, w16
     8a8:	0008e58b          	bn.mov         w11, w17
     8ac:	aa9ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     8b0:	00000013          	addi	x0,x0,0
     8b4:	0002650b          	bn.mov         w10, w4
     8b8:	0002e58b          	bn.mov         w11, w5
     8bc:	a99ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     8c0:	0030137b          	loopi          6, 4
     8c4:	0008650b          	bn.mov         w10, w16
     8c8:	0008e58b          	bn.mov         w11, w17
     8cc:	a89ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     8d0:	00000013          	addi	x0,x0,0
     8d4:	0001650b          	bn.mov         w10, w2
     8d8:	0001e58b          	bn.mov         w11, w3
     8dc:	a79ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     8e0:	0008610b          	bn.mov         w2, w16
     8e4:	0008e18b          	bn.mov         w3, w17
     8e8:	0008650b          	bn.mov         w10, w16
     8ec:	0008e58b          	bn.mov         w11, w17
     8f0:	a65ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     8f4:	000ee50b          	bn.mov         w10, w29
     8f8:	000f658b          	bn.mov         w11, w30
     8fc:	a59ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     900:	0008630b          	bn.mov         w6, w16
     904:	0008e38b          	bn.mov         w7, w17
     908:	0008650b          	bn.mov         w10, w16
     90c:	0008e58b          	bn.mov         w11, w17
     910:	a45ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     914:	000ee50b          	bn.mov         w10, w29
     918:	000f658b          	bn.mov         w11, w30
     91c:	a39ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     920:	0008648b          	bn.mov         w9, w16
     924:	0008e40b          	bn.mov         w8, w17
     928:	00301ffb          	loopi          31, 4
     92c:	0008650b          	bn.mov         w10, w16
     930:	0008e58b          	bn.mov         w11, w17
     934:	a21ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     938:	00000013          	addi	x0,x0,0
     93c:	0003650b          	bn.mov         w10, w6
     940:	0003e58b          	bn.mov         w11, w7
     944:	a11ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     948:	0008630b          	bn.mov         w6, w16
     94c:	0008e38b          	bn.mov         w7, w17
     950:	00309ffb          	loopi          63, 4
     954:	0008650b          	bn.mov         w10, w16
     958:	0008e58b          	bn.mov         w11, w17
     95c:	9f9ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     960:	00000013          	addi	x0,x0,0
     964:	0003650b          	bn.mov         w10, w6
     968:	0003e58b          	bn.mov         w11, w7
     96c:	9e9ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     970:	0008630b          	bn.mov         w6, w16
     974:	0008e38b          	bn.mov         w7, w17
     978:	00319f7b          	loopi          126, 4
     97c:	0008650b          	bn.mov         w10, w16
     980:	0008e58b          	bn.mov         w11, w17
     984:	9d1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     988:	00000013          	addi	x0,x0,0
     98c:	0003650b          	bn.mov         w10, w6
     990:	0003e58b          	bn.mov         w11, w7
     994:	9c1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     998:	003011fb          	loopi          3, 4
     99c:	0008650b          	bn.mov         w10, w16
     9a0:	0008e58b          	bn.mov         w11, w17
     9a4:	9b1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     9a8:	00000013          	addi	x0,x0,0
     9ac:	0000650b          	bn.mov         w10, w0
     9b0:	0000e58b          	bn.mov         w11, w1
     9b4:	9a1ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     9b8:	003090fb          	loopi          33, 4
     9bc:	0008650b          	bn.mov         w10, w16
     9c0:	0008e58b          	bn.mov         w11, w17
     9c4:	991ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     9c8:	00000013          	addi	x0,x0,0
     9cc:	0004e50b          	bn.mov         w10, w9
     9d0:	0004658b          	bn.mov         w11, w8
     9d4:	981ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     9d8:	00311f7b          	loopi          94, 4
     9dc:	0008650b          	bn.mov         w10, w16
     9e0:	0008e58b          	bn.mov         w11, w17
     9e4:	971ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     9e8:	00000013          	addi	x0,x0,0
     9ec:	0001650b          	bn.mov         w10, w2
     9f0:	0001e58b          	bn.mov         w11, w3
     9f4:	961ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     9f8:	0030117b          	loopi          2, 4
     9fc:	0008650b          	bn.mov         w10, w16
     a00:	0008e58b          	bn.mov         w11, w17
     a04:	951ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     a08:	00000013          	addi	x0,x0,0
     a0c:	000ee50b          	bn.mov         w10, w29
     a10:	000f658b          	bn.mov         w11, w30
     a14:	941ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     a18:	0008600b          	bn.mov         w0, w16
     a1c:	0008e08b          	bn.mov         w1, w17
     a20:	000ce50b          	bn.mov         w10, w25
     a24:	000d658b          	bn.mov         w11, w26
     a28:	92dff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     a2c:	00086c8b          	bn.mov         w25, w16
     a30:	0008ed0b          	bn.mov         w26, w17
     a34:	000de50b          	bn.mov         w10, w27
     a38:	000e658b          	bn.mov         w11, w28
     a3c:	0000680b          	bn.mov         w16, w0
     a40:	0000e88b          	bn.mov         w17, w1
     a44:	911ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     a48:	00086d8b          	bn.mov         w27, w16
     a4c:	0008ee0b          	bn.mov         w28, w17
     a50:	00008067          	jalr	x0,0(x1)

00000a54 <_otbn_local_app_otbn_ecc_p384_p384_ecdh_shared_key>:
     a54:	01ffeffb          	bn.xor         w31, w31, w31
     a58:	00000a37          	lui	x20,0x0
     a5c:	1c0a0a13          	addi	x20,x20,448 # 1c0 <_otbn_local_app_otbn_ecc_p384_d0>
     a60:	00100113          	addi	x2,x0,1
     a64:	002a408b          	bn.lid         x2++, 0(x20)
     a68:	022a408b          	bn.lid         x2++, 32(x20)
     a6c:	00000a37          	lui	x20,0x0
     a70:	240a0a13          	addi	x20,x20,576 # 240 <_otbn_local_app_otbn_ecc_p384_k0>
     a74:	00100113          	addi	x2,x0,1
     a78:	002a508b          	bn.sid         x2++, 0(x20)
     a7c:	022a508b          	bn.sid         x2++, 32(x20)
     a80:	00000a37          	lui	x20,0x0
     a84:	280a0a13          	addi	x20,x20,640 # 280 <_otbn_local_app_otbn_ecc_p384_k1>
     a88:	01f00113          	addi	x2,x0,31
     a8c:	002a500b          	bn.sid         x2, 0(x20)
     a90:	022a500b          	bn.sid         x2, 32(x20)
     a94:	41c000ef          	jal	x1,eb0 <_otbn_local_app_otbn_ecc_p384_p384_scalar_mult>
     a98:	00b00113          	addi	x2,x0,11
     a9c:	000001b7          	lui	x3,0x0
     aa0:	3c018193          	addi	x3,x3,960 # 3c0 <_otbn_local_app_otbn_ecc_p384_x>
     aa4:	0021c08b          	bn.lid         x2++, 0(x3)
     aa8:	0221c08b          	bn.lid         x2++, 32(x3)
     aac:	01200113          	addi	x2,x0,18
     ab0:	000001b7          	lui	x3,0x0
     ab4:	40018193          	addi	x3,x3,1024 # 400 <_otbn_local_app_otbn_ecc_p384_y>
     ab8:	0021c08b          	bn.lid         x2++, 0(x3)
     abc:	0221c00b          	bn.lid         x2, 32(x3)
     ac0:	00d00113          	addi	x2,x0,13
     ac4:	00000237          	lui	x4,0x0
     ac8:	04020213          	addi	x4,x4,64 # 40 <_otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic>
     acc:	0022408b          	bn.lid         x2++, 0(x4)
     ad0:	0222408b          	bn.lid         x2++, 32(x4)
     ad4:	1fd000ef          	jal	x1,14d0 <_otbn_local_app_otbn_ecc_p384_p384_arithmetic_to_boolean_mod>
     ad8:	012a607b          	bn.xor         w0, w20, w18
     adc:	013ae0fb          	bn.xor         w1, w21, w19
     ae0:	00000113          	addi	x2,x0,0
     ae4:	000001b7          	lui	x3,0x0
     ae8:	3c018193          	addi	x3,x3,960 # 3c0 <_otbn_local_app_otbn_ecc_p384_x>
     aec:	0021d08b          	bn.sid         x2++, 0(x3)
     af0:	0221d08b          	bn.sid         x2++, 32(x3)
     af4:	01f00113          	addi	x2,x0,31
     af8:	000001b7          	lui	x3,0x0
     afc:	40018193          	addi	x3,x3,1024 # 400 <_otbn_local_app_otbn_ecc_p384_y>
     b00:	0021d00b          	bn.sid         x2, 0(x3)
     b04:	0221d00b          	bn.sid         x2, 32(x3)
     b08:	00000073          	ecall

00000b0c <_otbn_local_app_otbn_ecc_p384_store_proj_randomize>:
     b0c:	001fc12b          	bn.addi        w2, w31, 1
     b10:	000fc1ab          	bn.addi        w3, w31, 0
     b14:	803fb1fb          	bn.rshi        w3, w31, w3 >> 128
     b18:	00c1152b          	bn.sub         w10, w2, w12
     b1c:	00d1b5ab          	bn.subb        w11, w3, w13
     b20:	00a1010b          	bn.sel         w2, w2, w10, c
     b24:	00b1818b          	bn.sel         w3, w3, w11, c
     b28:	0001650b          	bn.mov         w10, w2
     b2c:	0001e58b          	bn.mov         w11, w3
     b30:	00a00513          	addi	x10,x0,10
     b34:	00b00593          	addi	x11,x0,11
     b38:	08a9500b          	bn.sid         x10, 128(x18)
     b3c:	0ab9500b          	bn.sid         x11, 160(x18)
     b40:	01000613          	addi	x12,x0,16
     b44:	01100693          	addi	x13,x0,17
     b48:	00ca400b          	bn.lid         x12, 0(x20)
     b4c:	02da400b          	bn.lid         x13, 32(x20)
     b50:	805ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     b54:	00c9500b          	bn.sid         x12, 0(x18)
     b58:	02d9500b          	bn.sid         x13, 32(x18)
     b5c:	00cac00b          	bn.lid         x12, 0(x21)
     b60:	02dac00b          	bn.lid         x13, 32(x21)
     b64:	0001650b          	bn.mov         w10, w2
     b68:	0001e58b          	bn.mov         w11, w3
     b6c:	fe8ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     b70:	04c9500b          	bn.sid         x12, 64(x18)
     b74:	06d9500b          	bn.sid         x13, 96(x18)
     b78:	00008067          	jalr	x0,0(x1)

00000b7c <_otbn_local_app_otbn_ecc_p384_scalar_mult_int_p384>:
     b7c:	00a00b13          	addi	x22,x0,10
     b80:	00b00b93          	addi	x23,x0,11
     b84:	01000c13          	addi	x24,x0,16
     b88:	01100c93          	addi	x25,x0,17
     b8c:	00000113          	addi	x2,x0,0
     b90:	0028c08b          	bn.lid         x2++, 0(x17)
     b94:	0228c08b          	bn.lid         x2++, 32(x17)
     b98:	0029c08b          	bn.lid         x2++, 0(x19)
     b9c:	0229c08b          	bn.lid         x2++, 32(x19)
     ba0:	c000b0fb          	bn.rshi        w1, w1, w0 >> 192
     ba4:	c1f0307b          	bn.rshi        w0, w0, w31 >> 192
     ba8:	c021b1fb          	bn.rshi        w3, w3, w2 >> 192
     bac:	c1f1317b          	bn.rshi        w2, w2, w31 >> 192
     bb0:	00000113          	addi	x2,x0,0
     bb4:	0c2f508b          	bn.sid         x2++, 192(x30)
     bb8:	0e2f508b          	bn.sid         x2++, 224(x30)
     bbc:	1c2f508b          	bn.sid         x2++, 448(x30)
     bc0:	1e2f508b          	bn.sid         x2++, 480(x30)
     bc4:	000f0913          	addi	x18,x30,0
     bc8:	f45ff0ef          	jal	x1,b0c <_otbn_local_app_otbn_ecc_p384_store_proj_randomize>
     bcc:	000f0db3          	add	x27,x30,x0
     bd0:	000f0d33          	add	x26,x30,x0
     bd4:	f98ff0ef          	jal	x1,36c <_otbn_local_app_otbn_ecc_p384_proj_add_p384>
     bd8:	01900113          	addi	x2,x0,25
     bdc:	102f508b          	bn.sid         x2++, 256(x30)
     be0:	122f508b          	bn.sid         x2++, 288(x30)
     be4:	142f508b          	bn.sid         x2++, 320(x30)
     be8:	162f508b          	bn.sid         x2++, 352(x30)
     bec:	182f508b          	bn.sid         x2++, 384(x30)
     bf0:	1a2f508b          	bn.sid         x2++, 416(x30)
     bf4:	200f0d13          	addi	x26,x30,512
     bf8:	01e00113          	addi	x2,x0,30
     bfc:	001fcf2b          	bn.addi        w30, w31, 1
     c00:	042d508b          	bn.sid         x2++, 64(x26)
     c04:	002d500b          	bn.sid         x2, 0(x26)
     c08:	022d500b          	bn.sid         x2, 32(x26)
     c0c:	062d500b          	bn.sid         x2, 96(x26)
     c10:	082d500b          	bn.sid         x2, 128(x26)
     c14:	0a2d500b          	bn.sid         x2, 160(x26)
     c18:	0547107b          	loopi          448, 85
     c1c:	000d0db3          	add	x27,x26,x0
     c20:	f4cff0ef          	jal	x1,36c <_otbn_local_app_otbn_ecc_p384_proj_add_p384>
     c24:	01900113          	addi	x2,x0,25
     c28:	002d508b          	bn.sid         x2++, 0(x26)
     c2c:	022d508b          	bn.sid         x2++, 32(x26)
     c30:	042d508b          	bn.sid         x2++, 64(x26)
     c34:	062d508b          	bn.sid         x2++, 96(x26)
     c38:	082d508b          	bn.sid         x2++, 128(x26)
     c3c:	0a2d508b          	bn.sid         x2++, 160(x26)
     c40:	00000113          	addi	x2,x0,0
     c44:	0e2f408b          	bn.lid         x2++, 224(x30)
     c48:	1e2f400b          	bn.lid         x2, 480(x30)
     c4c:	0010647b          	bn.xor         w8, w0, w1
     c50:	7c0021f3          	csrrs	x3,0x7c0,x0
     c54:	fff1c193          	xori	x3,x3,-1
     c58:	0021f193          	andi	x3,x3,2
     c5c:	00719d93          	slli	x27,x3,0x7
     c60:	01ed8db3          	add	x27,x27,x30
     c64:	ea9ff0ef          	jal	x1,b0c <_otbn_local_app_otbn_ecc_p384_store_proj_randomize>
     c68:	f04ff0ef          	jal	x1,36c <_otbn_local_app_otbn_ecc_p384_proj_add_p384>
     c6c:	00000113          	addi	x2,x0,0
     c70:	0c2f408b          	bn.lid         x2++, 192(x30)
     c74:	0e2f408b          	bn.lid         x2++, 224(x30)
     c78:	1c2f408b          	bn.lid         x2++, 448(x30)
     c7c:	1e2f408b          	bn.lid         x2++, 480(x30)
     c80:	0030c47b          	bn.or          w8, w1, w3
     c84:	00400113          	addi	x2,x0,4
     c88:	002d408b          	bn.lid         x2++, 0(x26)
     c8c:	022d408b          	bn.lid         x2++, 32(x26)
     c90:	042d408b          	bn.lid         x2++, 64(x26)
     c94:	062d408b          	bn.lid         x2++, 96(x26)
     c98:	082d408b          	bn.lid         x2++, 128(x26)
     c9c:	0a2d408b          	bn.lid         x2++, 160(x26)
     ca0:	024c8c8b          	bn.sel         w25, w25, w4, m
     ca4:	025d0d0b          	bn.sel         w26, w26, w5, m
     ca8:	026d8d8b          	bn.sel         w27, w27, w6, m
     cac:	027e0e0b          	bn.sel         w28, w28, w7, m
     cb0:	028e8e8b          	bn.sel         w29, w29, w8, m
     cb4:	029f0f0b          	bn.sel         w30, w30, w9, m
     cb8:	01900113          	addi	x2,x0,25
     cbc:	002d508b          	bn.sid         x2++, 0(x26)
     cc0:	022d508b          	bn.sid         x2++, 32(x26)
     cc4:	042d508b          	bn.sid         x2++, 64(x26)
     cc8:	062d508b          	bn.sid         x2++, 96(x26)
     ccc:	082d508b          	bn.sid         x2++, 128(x26)
     cd0:	0a2d508b          	bn.sid         x2++, 160(x26)
     cd4:	0000002b          	bn.add         w0, w0, w0
     cd8:	0010a0ab          	bn.addc        w1, w1, w1
     cdc:	0021012b          	bn.add         w2, w2, w2
     ce0:	0031a1ab          	bn.addc        w3, w3, w3
     ce4:	00000113          	addi	x2,x0,0
     ce8:	0c2f508b          	bn.sid         x2++, 192(x30)
     cec:	0e2f508b          	bn.sid         x2++, 224(x30)
     cf0:	1c2f508b          	bn.sid         x2++, 448(x30)
     cf4:	1e2f508b          	bn.sid         x2++, 480(x30)
     cf8:	001fc12b          	bn.addi        w2, w31, 1
     cfc:	000fc1ab          	bn.addi        w3, w31, 0
     d00:	803fb1fb          	bn.rshi        w3, w31, w3 >> 128
     d04:	00c1152b          	bn.sub         w10, w2, w12
     d08:	00d1b5ab          	bn.subb        w11, w3, w13
     d0c:	00a1010b          	bn.sel         w2, w2, w10, c
     d10:	00b1818b          	bn.sel         w3, w3, w11, c
     d14:	01000113          	addi	x2,x0,16
     d18:	01100193          	addi	x3,x0,17
     d1c:	0001650b          	bn.mov         w10, w2
     d20:	0001e58b          	bn.mov         w11, w3
     d24:	102f400b          	bn.lid         x2, 256(x30)
     d28:	123f400b          	bn.lid         x3, 288(x30)
     d2c:	e28ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     d30:	102f500b          	bn.sid         x2, 256(x30)
     d34:	123f500b          	bn.sid         x3, 288(x30)
     d38:	0001650b          	bn.mov         w10, w2
     d3c:	0001e58b          	bn.mov         w11, w3
     d40:	142f400b          	bn.lid         x2, 320(x30)
     d44:	163f400b          	bn.lid         x3, 352(x30)
     d48:	e0cff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     d4c:	142f500b          	bn.sid         x2, 320(x30)
     d50:	163f500b          	bn.sid         x3, 352(x30)
     d54:	0001650b          	bn.mov         w10, w2
     d58:	0001e58b          	bn.mov         w11, w3
     d5c:	182f400b          	bn.lid         x2, 384(x30)
     d60:	1a3f400b          	bn.lid         x3, 416(x30)
     d64:	df0ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     d68:	182f500b          	bn.sid         x2, 384(x30)
     d6c:	1a3f500b          	bn.sid         x3, 416(x30)
     d70:	00008067          	jalr	x0,0(x1)

00000d74 <_otbn_local_app_otbn_ecc_p384_p384_random_scalar>:
     d74:	01ffeffb          	bn.xor         w31, w31, w31
     d78:	00c00113          	addi	x2,x0,12
     d7c:	000001b7          	lui	x3,0x0
     d80:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_ecc_p384_p384_n>
     d84:	0021c08b          	bn.lid         x2++, 0(x3)
     d88:	0221c08b          	bn.lid         x2++, 32(x3)

00000d8c <_otbn_local_app_otbn_ecc_p384_random_scalar_retry>:
     d8c:	00000cb7          	lui	x25,0x0
     d90:	140c8c93          	addi	x25,x25,320 # 140 <_otbn_local_app_otbn_ecc_p384_mul384>
     d94:	00600e93          	addi	x29,x0,6
     d98:	01dcc10b          	bn.lid         x29, 0(x25++)
     d9c:	00700e93          	addi	x29,x0,7
     da0:	01dcc00b          	bn.lid         x29, 0(x25)
     da4:	0084647b          	bn.xor         w8, w8, w8
     da8:	0094e4fb          	bn.xor         w9, w9, w9
     dac:	407fb3fb          	bn.rshi        w7, w31, w7 >> 64
     db0:	00cf972b          	bn.sub         w14, w31, w12
     db4:	001fc22b          	bn.addi        w4, w31, 1
     db8:	0002680b          	bn.mov         w16, w4
     dbc:	0003650b          	bn.mov         w10, w6
     dc0:	0003e58b          	bn.mov         w11, w7
     dc4:	da0ff0ef          	jal	x1,364 <_otbn_local_app_otbn_ecc_p384_p384_mulmod448x128_n>
     dc8:	00086c8b          	bn.mov         w25, w16
     dcc:	0008ed0b          	bn.mov         w26, w17
     dd0:	000ce30b          	bn.mov         w6, w25
     dd4:	000d638b          	bn.mov         w7, w26
     dd8:	0002680b          	bn.mov         w16, w4
     ddc:	0004650b          	bn.mov         w10, w8
     de0:	0004e58b          	bn.mov         w11, w9
     de4:	d80ff0ef          	jal	x1,364 <_otbn_local_app_otbn_ecc_p384_p384_mulmod448x128_n>
     de8:	00086d8b          	bn.mov         w27, w16
     dec:	0008ee0b          	bn.mov         w28, w17
     df0:	019d892b          	bn.add         w18, w27, w25
     df4:	01ae29ab          	bn.addc        w19, w28, w26
     df8:	000fea0b          	bn.mov         w20, w31
     dfc:	ca4ff0ef          	jal	x1,2a0 <_otbn_local_app_otbn_ecc_p384_p384_reduce_n>
     e00:	01f8100b          	bn.cmp         w16, w31
     e04:	7c001173          	csrrw	x2,0x7c0,x0
     e08:	00817113          	andi	x2,x2,8
     e0c:	01f8900b          	bn.cmp         w17, w31
     e10:	7c0011f3          	csrrw	x3,0x7c0,x0
     e14:	0081f193          	andi	x3,x3,8
     e18:	00317133          	and	x2,x2,x3
     e1c:	00011463          	bne	x2,x0,e24 <_otbn_local_app_otbn_ecc_p384_trigger_scalar_fault>
     e20:	00008067          	jalr	x0,0(x1)

00000e24 <_otbn_local_app_otbn_ecc_p384_trigger_scalar_fault>:
     e24:	c0001073          	unimp

00000e28 <_otbn_local_app_otbn_ecc_p384_p384_generate_random_key>:
     e28:	01ffeffb          	bn.xor         w31, w31, w31
     e2c:	00000a37          	lui	x20,0x0
     e30:	1c0a0a13          	addi	x20,x20,448 # 1c0 <_otbn_local_app_otbn_ecc_p384_d0>
     e34:	00000ab7          	lui	x21,0x0
     e38:	200a8a93          	addi	x21,x21,512 # 200 <_otbn_local_app_otbn_ecc_p384_d1>
     e3c:	f39ff0ef          	jal	x1,d74 <_otbn_local_app_otbn_ecc_p384_p384_random_scalar>
     e40:	00600113          	addi	x2,x0,6
     e44:	002a508b          	bn.sid         x2++, 0(x20)
     e48:	022a508b          	bn.sid         x2++, 32(x20)
     e4c:	002ad08b          	bn.sid         x2++, 0(x21)
     e50:	022ad08b          	bn.sid         x2++, 32(x21)
     e54:	00008067          	jalr	x0,0(x1)

00000e58 <_otbn_local_app_otbn_ecc_p384_p384_generate_k>:
     e58:	01ffeffb          	bn.xor         w31, w31, w31
     e5c:	00000a37          	lui	x20,0x0
     e60:	240a0a13          	addi	x20,x20,576 # 240 <_otbn_local_app_otbn_ecc_p384_k0>
     e64:	00000ab7          	lui	x21,0x0
     e68:	280a8a93          	addi	x21,x21,640 # 280 <_otbn_local_app_otbn_ecc_p384_k1>
     e6c:	f09ff0ef          	jal	x1,d74 <_otbn_local_app_otbn_ecc_p384_p384_random_scalar>
     e70:	00600113          	addi	x2,x0,6
     e74:	002a508b          	bn.sid         x2++, 0(x20)
     e78:	022a508b          	bn.sid         x2++, 32(x20)
     e7c:	002ad08b          	bn.sid         x2++, 0(x21)
     e80:	022ad08b          	bn.sid         x2++, 32(x21)
     e84:	00008067          	jalr	x0,0(x1)

00000e88 <_otbn_local_app_otbn_ecc_p384_keypair_random>:
     e88:	fa1ff0ef          	jal	x1,e28 <_otbn_local_app_otbn_ecc_p384_p384_generate_random_key>
     e8c:	a2cff0ef          	jal	x1,b8 <_otbn_local_app_otbn_ecc_p384_p384_base_mult>
     e90:	00008067          	jalr	x0,0(x1)

00000e94 <_otbn_local_app_otbn_ecc_p384_p384_ecdsa_sign>:
     e94:	fc5ff0ef          	jal	x1,e58 <_otbn_local_app_otbn_ecc_p384_p384_generate_k>
     e98:	11c000ef          	jal	x1,fb4 <_otbn_local_app_otbn_ecc_p384_p384_sign>
     e9c:	00000073          	ecall

00000ea0 <_otbn_local_app_otbn_ecc_p384_p384_ecdsa_verify>:
     ea0:	340000ef          	jal	x1,11e0 <_otbn_local_app_otbn_ecc_p384_p384_verify>
     ea4:	00000073          	ecall

00000ea8 <_otbn_local_app_otbn_ecc_p384_p384_ecdsa_generate_k>:
     ea8:	fe1ff0ef          	jal	x1,e88 <_otbn_local_app_otbn_ecc_p384_keypair_random>
     eac:	00000073          	ecall

00000eb0 <_otbn_local_app_otbn_ecc_p384_p384_scalar_mult>:
     eb0:	01ffeffb          	bn.xor         w31, w31, w31
     eb4:	00000e37          	lui	x28,0x0
     eb8:	000e0e13          	addi	x28,x28,0 # 0 <_otbn_local_app_otbn_ecc_p384__imem_start>
     ebc:	00001f37          	lui	x30,0x1
     ec0:	940f0f13          	addi	x30,x30,-1728 # 940 <_otbn_local_app_otbn_ecc_p384_proj_to_affine_p384+0x130>
     ec4:	00000a37          	lui	x20,0x0
     ec8:	3c0a0a13          	addi	x20,x20,960 # 3c0 <_otbn_local_app_otbn_ecc_p384_x>
     ecc:	00000ab7          	lui	x21,0x0
     ed0:	400a8a93          	addi	x21,x21,1024 # 400 <_otbn_local_app_otbn_ecc_p384_y>
     ed4:	000008b7          	lui	x17,0x0
     ed8:	24088893          	addi	x17,x17,576 # 240 <_otbn_local_app_otbn_ecc_p384_k0>
     edc:	000009b7          	lui	x19,0x0
     ee0:	28098993          	addi	x19,x19,640 # 280 <_otbn_local_app_otbn_ecc_p384_k1>
     ee4:	00c00113          	addi	x2,x0,12
     ee8:	000001b7          	lui	x3,0x0
     eec:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic>
     ef0:	0021c08b          	bn.lid         x2++, 0(x3)
     ef4:	0221c08b          	bn.lid         x2++, 32(x3)
     ef8:	00a00113          	addi	x2,x0,10
     efc:	000001b7          	lui	x3,0x0
     f00:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_ecc_p384_p384_n>
     f04:	0021c08b          	bn.lid         x2++, 0(x3)
     f08:	0221c08b          	bn.lid         x2++, 32(x3)
     f0c:	c71ff0ef          	jal	x1,b7c <_otbn_local_app_otbn_ecc_p384_scalar_mult_int_p384>
     f10:	00c00113          	addi	x2,x0,12
     f14:	00000237          	lui	x4,0x0
     f18:	04020213          	addi	x4,x4,64 # 40 <_otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic>
     f1c:	0022408b          	bn.lid         x2++, 0(x4)
     f20:	0222408b          	bn.lid         x2++, 32(x4)
     f24:	001fc92b          	bn.addi        w18, w31, 1
     f28:	001fc9ab          	bn.addi        w19, w31, 1
     f2c:	001fca2b          	bn.addi        w20, w31, 1
     f30:	ae4ff0ef          	jal	x1,214 <_otbn_local_app_otbn_ecc_p384_p384_reduce_p>
     f34:	0008690b          	bn.mov         w18, w16
     f38:	0008e98b          	bn.mov         w19, w17
     f3c:	012c942b          	bn.sub         w8, w25, w18
     f40:	013d34ab          	bn.subb        w9, w26, w19
     f44:	00c4032b          	bn.add         w6, w8, w12
     f48:	00d4a3ab          	bn.addc        w7, w9, w13
     f4c:	012c902b          	bn.sub         w0, w25, w18
     f50:	013d30ab          	bn.subb        w1, w26, w19
     f54:	00830c8b          	bn.sel         w25, w6, w8, c
     f58:	00938d0b          	bn.sel         w26, w7, w9, c
     f5c:	01200113          	addi	x2,x0,18
     f60:	002ad08b          	bn.sid         x2++, 0(x21)
     f64:	022ad00b          	bn.sid         x2, 32(x21)
     f68:	8a9ff0ef          	jal	x1,810 <_otbn_local_app_otbn_ecc_p384_proj_to_affine_p384>
     f6c:	00c00113          	addi	x2,x0,12
     f70:	00000237          	lui	x4,0x0
     f74:	04020213          	addi	x4,x4,64 # 40 <_otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic>
     f78:	0022408b          	bn.lid         x2++, 0(x4)
     f7c:	0222408b          	bn.lid         x2++, 32(x4)
     f80:	00a00113          	addi	x2,x0,10
     f84:	002ac08b          	bn.lid         x2++, 0(x21)
     f88:	022ac00b          	bn.lid         x2, 32(x21)
     f8c:	0000680b          	bn.mov         w16, w0
     f90:	0000e88b          	bn.mov         w17, w1
     f94:	bc0ff0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
     f98:	01900113          	addi	x2,x0,25
     f9c:	002a508b          	bn.sid         x2++, 0(x20)
     fa0:	022a500b          	bn.sid         x2, 32(x20)
     fa4:	01000113          	addi	x2,x0,16
     fa8:	002ad08b          	bn.sid         x2++, 0(x21)
     fac:	022ad00b          	bn.sid         x2, 32(x21)
     fb0:	00008067          	jalr	x0,0(x1)

00000fb4 <_otbn_local_app_otbn_ecc_p384_p384_sign>:
     fb4:	01ffeffb          	bn.xor         w31, w31, w31
     fb8:	00000e37          	lui	x28,0x0
     fbc:	000e0e13          	addi	x28,x28,0 # 0 <_otbn_local_app_otbn_ecc_p384__imem_start>
     fc0:	00000a37          	lui	x20,0x0
     fc4:	0c0a0a13          	addi	x20,x20,192 # c0 <_otbn_local_app_otbn_ecc_p384_p384_gx>
     fc8:	00000ab7          	lui	x21,0x0
     fcc:	100a8a93          	addi	x21,x21,256 # 100 <_otbn_local_app_otbn_ecc_p384_p384_gy>
     fd0:	00000f37          	lui	x30,0x0
     fd4:	580f0f13          	addi	x30,x30,1408 # 580 <_otbn_local_app_otbn_ecc_p384__dmem_bss_offset+0x100>
     fd8:	000008b7          	lui	x17,0x0
     fdc:	24088893          	addi	x17,x17,576 # 240 <_otbn_local_app_otbn_ecc_p384_k0>
     fe0:	000009b7          	lui	x19,0x0
     fe4:	28098993          	addi	x19,x19,640 # 280 <_otbn_local_app_otbn_ecc_p384_k1>
     fe8:	00000337          	lui	x6,0x0
     fec:	30030313          	addi	x6,x6,768 # 300 <_otbn_local_app_otbn_ecc_p384_msg>
     ff0:	00000737          	lui	x14,0x0
     ff4:	34070713          	addi	x14,x14,832 # 340 <_otbn_local_app_otbn_ecc_p384_r>
     ff8:	000007b7          	lui	x15,0x0
     ffc:	38078793          	addi	x15,x15,896 # 380 <_otbn_local_app_otbn_ecc_p384_s>
    1000:	00000237          	lui	x4,0x0
    1004:	1c020213          	addi	x4,x4,448 # 1c0 <_otbn_local_app_otbn_ecc_p384_d0>
    1008:	000002b7          	lui	x5,0x0
    100c:	20028293          	addi	x5,x5,512 # 200 <_otbn_local_app_otbn_ecc_p384_d1>
    1010:	00c00113          	addi	x2,x0,12
    1014:	000001b7          	lui	x3,0x0
    1018:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic>
    101c:	0021c08b          	bn.lid         x2++, 0(x3)
    1020:	0221c08b          	bn.lid         x2++, 32(x3)
    1024:	00a00113          	addi	x2,x0,10
    1028:	000001b7          	lui	x3,0x0
    102c:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_ecc_p384_p384_n>
    1030:	0021c08b          	bn.lid         x2++, 0(x3)
    1034:	0221c08b          	bn.lid         x2++, 32(x3)
    1038:	b45ff0ef          	jal	x1,b7c <_otbn_local_app_otbn_ecc_p384_scalar_mult_int_p384>
    103c:	fd4ff0ef          	jal	x1,810 <_otbn_local_app_otbn_ecc_p384_proj_to_affine_p384>
    1040:	01900113          	addi	x2,x0,25
    1044:	0027508b          	bn.sid         x2++, 0(x14)
    1048:	0227508b          	bn.sid         x2++, 32(x14)
    104c:	00c00113          	addi	x2,x0,12
    1050:	000001b7          	lui	x3,0x0
    1054:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_ecc_p384_p384_n>
    1058:	0021c08b          	bn.lid         x2++, 0(x3)
    105c:	0221c08b          	bn.lid         x2++, 32(x3)
    1060:	00cf972b          	bn.sub         w14, w31, w12
    1064:	001fc22b          	bn.addi        w4, w31, 1
    1068:	00a00113          	addi	x2,x0,10
    106c:	0028c08b          	bn.lid         x2++, 0(x17)
    1070:	0228c08b          	bn.lid         x2++, 32(x17)
    1074:	0002680b          	bn.mov         w16, w4
    1078:	aecff0ef          	jal	x1,364 <_otbn_local_app_otbn_ecc_p384_p384_mulmod448x128_n>
    107c:	00086c8b          	bn.mov         w25, w16
    1080:	0008ed0b          	bn.mov         w26, w17
    1084:	00a00113          	addi	x2,x0,10
    1088:	0029c08b          	bn.lid         x2++, 0(x19)
    108c:	0229c08b          	bn.lid         x2++, 32(x19)
    1090:	0002680b          	bn.mov         w16, w4
    1094:	ad0ff0ef          	jal	x1,364 <_otbn_local_app_otbn_ecc_p384_p384_mulmod448x128_n>
    1098:	00086d8b          	bn.mov         w27, w16
    109c:	0008ee0b          	bn.mov         w28, w17
    10a0:	00a00113          	addi	x2,x0,10
    10a4:	0022408b          	bn.lid         x2++, 0(x4)
    10a8:	0222408b          	bn.lid         x2++, 32(x4)
    10ac:	0002680b          	bn.mov         w16, w4
    10b0:	ab4ff0ef          	jal	x1,364 <_otbn_local_app_otbn_ecc_p384_p384_mulmod448x128_n>
    10b4:	0008630b          	bn.mov         w6, w16
    10b8:	0008e38b          	bn.mov         w7, w17
    10bc:	00a00113          	addi	x2,x0,10
    10c0:	0022c08b          	bn.lid         x2++, 0(x5)
    10c4:	0222c08b          	bn.lid         x2++, 32(x5)
    10c8:	0002680b          	bn.mov         w16, w4
    10cc:	a98ff0ef          	jal	x1,364 <_otbn_local_app_otbn_ecc_p384_p384_mulmod448x128_n>
    10d0:	0008640b          	bn.mov         w8, w16
    10d4:	0008e48b          	bn.mov         w9, w17
    10d8:	00a00113          	addi	x2,x0,10
    10dc:	0023408b          	bn.lid         x2++, 0(x6)
    10e0:	0223408b          	bn.lid         x2++, 32(x6)
    10e4:	0002680b          	bn.mov         w16, w4
    10e8:	a7cff0ef          	jal	x1,364 <_otbn_local_app_otbn_ecc_p384_p384_mulmod448x128_n>
    10ec:	0008600b          	bn.mov         w0, w16
    10f0:	0008e08b          	bn.mov         w1, w17
    10f4:	019d892b          	bn.add         w18, w27, w25
    10f8:	01ae29ab          	bn.addc        w19, w28, w26
    10fc:	000fea0b          	bn.mov         w20, w31
    1100:	9a0ff0ef          	jal	x1,2a0 <_otbn_local_app_otbn_ecc_p384_p384_reduce_n>
    1104:	00086e8b          	bn.mov         w29, w16
    1108:	0008ef0b          	bn.mov         w30, w17
    110c:	374000ef          	jal	x1,1480 <_otbn_local_app_otbn_ecc_p384_mod_inv_n_p384>
    1110:	0008610b          	bn.mov         w2, w16
    1114:	0008e18b          	bn.mov         w3, w17
    1118:	0064092b          	bn.add         w18, w8, w6
    111c:	0074a9ab          	bn.addc        w19, w9, w7
    1120:	000fea0b          	bn.mov         w20, w31
    1124:	97cff0ef          	jal	x1,2a0 <_otbn_local_app_otbn_ecc_p384_p384_reduce_n>
    1128:	0001650b          	bn.mov         w10, w2
    112c:	0001e58b          	bn.mov         w11, w3
    1130:	a2cff0ef          	jal	x1,35c <_otbn_local_app_otbn_ecc_p384_p384_mulmod_n>
    1134:	00a00113          	addi	x2,x0,10
    1138:	0027408b          	bn.lid         x2++, 0(x14)
    113c:	0227408b          	bn.lid         x2++, 32(x14)
    1140:	a1cff0ef          	jal	x1,35c <_otbn_local_app_otbn_ecc_p384_p384_mulmod_n>
    1144:	0008620b          	bn.mov         w4, w16
    1148:	0008e28b          	bn.mov         w5, w17
    114c:	0000650b          	bn.mov         w10, w0
    1150:	0000e58b          	bn.mov         w11, w1
    1154:	0001680b          	bn.mov         w16, w2
    1158:	0001e88b          	bn.mov         w17, w3
    115c:	a00ff0ef          	jal	x1,35c <_otbn_local_app_otbn_ecc_p384_p384_mulmod_n>
    1160:	00480dab          	bn.add         w27, w16, w4
    1164:	0058ae2b          	bn.addc        w28, w17, w5
    1168:	00cd952b          	bn.sub         w10, w27, w12
    116c:	00de35ab          	bn.subb        w11, w28, w13
    1170:	00ad8d8b          	bn.sel         w27, w27, w10, c
    1174:	00be0e0b          	bn.sel         w28, w28, w11, c
    1178:	01b00113          	addi	x2,x0,27
    117c:	0027d08b          	bn.sid         x2++, 0(x15)
    1180:	0227d08b          	bn.sid         x2++, 32(x15)
    1184:	01d00113          	addi	x2,x0,29
    1188:	0027408b          	bn.lid         x2++, 0(x14)
    118c:	0227408b          	bn.lid         x2++, 32(x14)
    1190:	00008067          	jalr	x0,0(x1)

00001194 <_otbn_local_app_otbn_ecc_p384_store_aff_proj>:
    1194:	00600113          	addi	x2,x0,6
    1198:	0025408b          	bn.lid         x2++, 0(x10)
    119c:	0225408b          	bn.lid         x2++, 32(x10)
    11a0:	0025c08b          	bn.lid         x2++, 0(x11)
    11a4:	0225c08b          	bn.lid         x2++, 32(x11)
    11a8:	001fc52b          	bn.addi        w10, w31, 1
    11ac:	00b5e5fb          	bn.xor         w11, w11, w11
    11b0:	00600113          	addi	x2,x0,6
    11b4:	0010137b          	loopi          6, 2
    11b8:	0026510b          	bn.sid         x2, 0(x12++)
    11bc:	00110113          	addi	x2,x2,1
    11c0:	00000013          	addi	x0,x0,0
    11c4:	00008067          	jalr	x0,0(x1)

000011c8 <_otbn_local_app_otbn_ecc_p384_store_proj>:
    11c8:	01900113          	addi	x2,x0,25
    11cc:	0010137b          	loopi          6, 2
    11d0:	0026510b          	bn.sid         x2, 0(x12++)
    11d4:	00110113          	addi	x2,x2,1
    11d8:	00000013          	addi	x0,x0,0
    11dc:	00008067          	jalr	x0,0(x1)

000011e0 <_otbn_local_app_otbn_ecc_p384_p384_verify>:
    11e0:	01ffeffb          	bn.xor         w31, w31, w31
    11e4:	00000337          	lui	x6,0x0
    11e8:	34030313          	addi	x6,x6,832 # 340 <_otbn_local_app_otbn_ecc_p384_r>
    11ec:	000003b7          	lui	x7,0x0
    11f0:	38038393          	addi	x7,x7,896 # 380 <_otbn_local_app_otbn_ecc_p384_s>
    11f4:	00000437          	lui	x8,0x0
    11f8:	44040413          	addi	x8,x8,1088 # 440 <_otbn_local_app_otbn_ecc_p384_x_r>
    11fc:	000004b7          	lui	x9,0x0
    1200:	30048493          	addi	x9,x9,768 # 300 <_otbn_local_app_otbn_ecc_p384_msg>
    1204:	000006b7          	lui	x13,0x0
    1208:	3c068693          	addi	x13,x13,960 # 3c0 <_otbn_local_app_otbn_ecc_p384_x>
    120c:	00000737          	lui	x14,0x0
    1210:	40070713          	addi	x14,x14,1024 # 400 <_otbn_local_app_otbn_ecc_p384_y>
    1214:	00c00113          	addi	x2,x0,12
    1218:	000001b7          	lui	x3,0x0
    121c:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_ecc_p384_p384_n>
    1220:	0021c08b          	bn.lid         x2++, 0(x3)
    1224:	0221c08b          	bn.lid         x2++, 32(x3)
    1228:	01d00113          	addi	x2,x0,29
    122c:	0023c08b          	bn.lid         x2++, 0(x7)
    1230:	0223c08b          	bn.lid         x2++, 32(x7)
    1234:	01df900b          	bn.cmp         w31, w29
    1238:	01efb00b          	bn.cmpb        w31, w30
    123c:	7c002173          	csrrs	x2,0x7c0,x0
    1240:	00117113          	andi	x2,x2,1
    1244:	22010863          	beq	x2,x0,1474 <_otbn_local_app_otbn_ecc_p384_fail>
    1248:	00ce900b          	bn.cmp         w29, w12
    124c:	00df300b          	bn.cmpb        w30, w13
    1250:	7c002173          	csrrs	x2,0x7c0,x0
    1254:	00117113          	andi	x2,x2,1
    1258:	20010e63          	beq	x2,x0,1474 <_otbn_local_app_otbn_ecc_p384_fail>
    125c:	00cf972b          	bn.sub         w14, w31, w12
    1260:	220000ef          	jal	x1,1480 <_otbn_local_app_otbn_ecc_p384_mod_inv_n_p384>
    1264:	0008640b          	bn.mov         w8, w16
    1268:	0008e48b          	bn.mov         w9, w17
    126c:	00a00b13          	addi	x22,x0,10
    1270:	00b00b93          	addi	x23,x0,11
    1274:	01000c13          	addi	x24,x0,16
    1278:	01100c93          	addi	x25,x0,17
    127c:	00a00113          	addi	x2,x0,10
    1280:	0023408b          	bn.lid         x2++, 0(x6)
    1284:	0223408b          	bn.lid         x2++, 32(x6)
    1288:	00af900b          	bn.cmp         w31, w10
    128c:	00bfb00b          	bn.cmpb        w31, w11
    1290:	7c002173          	csrrs	x2,0x7c0,x0
    1294:	00117113          	andi	x2,x2,1
    1298:	1c010e63          	beq	x2,x0,1474 <_otbn_local_app_otbn_ecc_p384_fail>
    129c:	00c5100b          	bn.cmp         w10, w12
    12a0:	00d5b00b          	bn.cmpb        w11, w13
    12a4:	7c002173          	csrrs	x2,0x7c0,x0
    12a8:	00117113          	andi	x2,x2,1
    12ac:	1c010463          	beq	x2,x0,1474 <_otbn_local_app_otbn_ecc_p384_fail>
    12b0:	8acff0ef          	jal	x1,35c <_otbn_local_app_otbn_ecc_p384_p384_mulmod_n>
    12b4:	0008610b          	bn.mov         w2, w16
    12b8:	0008e18b          	bn.mov         w3, w17
    12bc:	8021b1fb          	bn.rshi        w3, w3, w2 >> 128
    12c0:	81f1317b          	bn.rshi        w2, w2, w31 >> 128
    12c4:	00a00113          	addi	x2,x0,10
    12c8:	0024c08b          	bn.lid         x2++, 0(x9)
    12cc:	0224c08b          	bn.lid         x2++, 32(x9)
    12d0:	0004680b          	bn.mov         w16, w8
    12d4:	0004e88b          	bn.mov         w17, w9
    12d8:	884ff0ef          	jal	x1,35c <_otbn_local_app_otbn_ecc_p384_p384_mulmod_n>
    12dc:	0008600b          	bn.mov         w0, w16
    12e0:	0008e08b          	bn.mov         w1, w17
    12e4:	8000b0fb          	bn.rshi        w1, w1, w0 >> 128
    12e8:	81f0307b          	bn.rshi        w0, w0, w31 >> 128
    12ec:	00000113          	addi	x2,x0,0
    12f0:	00000d37          	lui	x26,0x0
    12f4:	580d0d13          	addi	x26,x26,1408 # 580 <_otbn_local_app_otbn_ecc_p384__dmem_bss_offset+0x100>
    12f8:	302d508b          	bn.sid         x2++, 768(x26)
    12fc:	322d508b          	bn.sid         x2++, 800(x26)
    1300:	342d508b          	bn.sid         x2++, 832(x26)
    1304:	362d508b          	bn.sid         x2++, 864(x26)
    1308:	00c00113          	addi	x2,x0,12
    130c:	000001b7          	lui	x3,0x0
    1310:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic>
    1314:	0021c08b          	bn.lid         x2++, 0(x3)
    1318:	0221c08b          	bn.lid         x2++, 32(x3)
    131c:	00000e37          	lui	x28,0x0
    1320:	000e0e13          	addi	x28,x28,0 # 0 <_otbn_local_app_otbn_ecc_p384__imem_start>
    1324:	019cecfb          	bn.xor         w25, w25, w25
    1328:	01ad6d7b          	bn.xor         w26, w26, w26
    132c:	001fcdab          	bn.addi        w27, w31, 1
    1330:	01ce6e7b          	bn.xor         w28, w28, w28
    1334:	01deeefb          	bn.xor         w29, w29, w29
    1338:	01ef6f7b          	bn.xor         w30, w30, w30
    133c:	00000637          	lui	x12,0x0
    1340:	58060613          	addi	x12,x12,1408 # 580 <_otbn_local_app_otbn_ecc_p384__dmem_bss_offset+0x100>
    1344:	e85ff0ef          	jal	x1,11c8 <_otbn_local_app_otbn_ecc_p384_store_proj>
    1348:	00000537          	lui	x10,0x0
    134c:	0c050513          	addi	x10,x10,192 # c0 <_otbn_local_app_otbn_ecc_p384_p384_gx>
    1350:	000005b7          	lui	x11,0x0
    1354:	10058593          	addi	x11,x11,256 # 100 <_otbn_local_app_otbn_ecc_p384_p384_gy>
    1358:	e3dff0ef          	jal	x1,1194 <_otbn_local_app_otbn_ecc_p384_store_aff_proj>
    135c:	00068533          	add	x10,x13,x0
    1360:	000705b3          	add	x11,x14,x0
    1364:	e31ff0ef          	jal	x1,1194 <_otbn_local_app_otbn_ecc_p384_store_aff_proj>
    1368:	00000d37          	lui	x26,0x0
    136c:	580d0d13          	addi	x26,x26,1408 # 580 <_otbn_local_app_otbn_ecc_p384__dmem_bss_offset+0x100>
    1370:	180d0d93          	addi	x27,x26,384
    1374:	0c0d0d13          	addi	x26,x26,192
    1378:	ff5fe0ef          	jal	x1,36c <_otbn_local_app_otbn_ecc_p384_proj_add_p384>
    137c:	e4dff0ef          	jal	x1,11c8 <_otbn_local_app_otbn_ecc_p384_store_proj>
    1380:	00000d37          	lui	x26,0x0
    1384:	580d0d13          	addi	x26,x26,1408 # 580 <_otbn_local_app_otbn_ecc_p384__dmem_bss_offset+0x100>
    1388:	0226107b          	loopi          384, 35
    138c:	00000113          	addi	x2,x0,0
    1390:	302d408b          	bn.lid         x2++, 768(x26)
    1394:	322d408b          	bn.lid         x2++, 800(x26)
    1398:	342d408b          	bn.lid         x2++, 832(x26)
    139c:	362d408b          	bn.lid         x2++, 864(x26)
    13a0:	0000002b          	bn.add         w0, w0, w0
    13a4:	0010a0ab          	bn.addc        w1, w1, w1
    13a8:	7c0021f3          	csrrs	x3,0x7c0,x0
    13ac:	0011f193          	andi	x3,x3,1
    13b0:	0021012b          	bn.add         w2, w2, w2
    13b4:	0031a1ab          	bn.addc        w3, w3, w3
    13b8:	7c002273          	csrrs	x4,0x7c0,x0
    13bc:	00127213          	andi	x4,x4,1
    13c0:	00000113          	addi	x2,x0,0
    13c4:	302d508b          	bn.sid         x2++, 768(x26)
    13c8:	322d508b          	bn.sid         x2++, 800(x26)
    13cc:	342d508b          	bn.sid         x2++, 832(x26)
    13d0:	362d508b          	bn.sid         x2++, 864(x26)
    13d4:	003262b3          	or	x5,x4,x3
    13d8:	000d0db3          	add	x27,x26,x0
    13dc:	02028663          	beq	x5,x0,1408 <_otbn_local_app_otbn_ecc_p384_ver_end_loop>
    13e0:	f8dfe0ef          	jal	x1,36c <_otbn_local_app_otbn_ecc_p384_proj_add_p384>
    13e4:	000d0613          	addi	x12,x26,0
    13e8:	de1ff0ef          	jal	x1,11c8 <_otbn_local_app_otbn_ecc_p384_store_proj>
    13ec:	00019663          	bne	x3,x0,13f8 <_otbn_local_app_otbn_ecc_p384_u1_set>
    13f0:	180d0d93          	addi	x27,x26,384
    13f4:	0140006f          	jal	x0,1408 <_otbn_local_app_otbn_ecc_p384_ver_end_loop>

000013f8 <_otbn_local_app_otbn_ecc_p384_u1_set>:
    13f8:	00021663          	bne	x4,x0,1404 <_otbn_local_app_otbn_ecc_p384_both>
    13fc:	0c0d0d93          	addi	x27,x26,192
    1400:	0080006f          	jal	x0,1408 <_otbn_local_app_otbn_ecc_p384_ver_end_loop>

00001404 <_otbn_local_app_otbn_ecc_p384_both>:
    1404:	240d0d93          	addi	x27,x26,576

00001408 <_otbn_local_app_otbn_ecc_p384_ver_end_loop>:
    1408:	f65fe0ef          	jal	x1,36c <_otbn_local_app_otbn_ecc_p384_proj_add_p384>
    140c:	000d0613          	addi	x12,x26,0
    1410:	db9ff0ef          	jal	x1,11c8 <_otbn_local_app_otbn_ecc_p384_store_proj>
    1414:	00000013          	addi	x0,x0,0
    1418:	00c00113          	addi	x2,x0,12
    141c:	000001b7          	lui	x3,0x0
    1420:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_otbn_ecc_p384_p384_boolean_to_arithmetic>
    1424:	0021c08b          	bn.lid         x2++, 0(x3)
    1428:	0221c08b          	bn.lid         x2++, 32(x3)
    142c:	00cf972b          	bn.sub         w14, w31, w12
    1430:	050000ef          	jal	x1,1480 <_otbn_local_app_otbn_ecc_p384_mod_inv_n_p384>
    1434:	000ce50b          	bn.mov         w10, w25
    1438:	000d658b          	bn.mov         w11, w26
    143c:	f19fe0ef          	jal	x1,354 <_otbn_local_app_otbn_ecc_p384_p384_mulmod_p>
    1440:	00c00113          	addi	x2,x0,12
    1444:	000001b7          	lui	x3,0x0
    1448:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_otbn_ecc_p384_p384_n>
    144c:	0021c08b          	bn.lid         x2++, 0(x3)
    1450:	0221c08b          	bn.lid         x2++, 32(x3)
    1454:	00c8122b          	bn.sub         w4, w16, w12
    1458:	00d8b2ab          	bn.subb        w5, w17, w13
    145c:	0048020b          	bn.sel         w4, w16, w4, c
    1460:	0058828b          	bn.sel         w5, w17, w5, c
    1464:	00400113          	addi	x2,x0,4
    1468:	0024508b          	bn.sid         x2++, 0(x8)
    146c:	0224508b          	bn.sid         x2++, 32(x8)
    1470:	00008067          	jalr	x0,0(x1)

00001474 <_otbn_local_app_otbn_ecc_p384_fail>:
    1474:	c0001073          	unimp
    1478:	c0001073          	unimp
    147c:	c0001073          	unimp

00001480 <_otbn_local_app_otbn_ecc_p384_mod_inv_n_p384>:
    1480:	4026412b          	bn.subi        w2, w12, 2
    1484:	01f6b1ab          	bn.subb        w3, w13, w31
    1488:	8021b1fb          	bn.rshi        w3, w3, w2 >> 128
    148c:	81f1317b          	bn.rshi        w2, w2, w31 >> 128
    1490:	001fc82b          	bn.addi        w16, w31, 1
    1494:	000fe88b          	bn.mov         w17, w31
    1498:	00b6107b          	loopi          384, 12
    149c:	0008650b          	bn.mov         w10, w16
    14a0:	0008e58b          	bn.mov         w11, w17
    14a4:	eb9fe0ef          	jal	x1,35c <_otbn_local_app_otbn_ecc_p384_p384_mulmod_n>
    14a8:	0021012b          	bn.add         w2, w2, w2
    14ac:	0031a1ab          	bn.addc        w3, w3, w3
    14b0:	7c002173          	csrrs	x2,0x7c0,x0
    14b4:	00117113          	andi	x2,x2,1
    14b8:	00010863          	beq	x2,x0,14c8 <_otbn_local_app_otbn_ecc_p384_nomul>
    14bc:	000ee50b          	bn.mov         w10, w29
    14c0:	000f658b          	bn.mov         w11, w30
    14c4:	e99fe0ef          	jal	x1,35c <_otbn_local_app_otbn_ecc_p384_p384_mulmod_n>

000014c8 <_otbn_local_app_otbn_ecc_p384_nomul>:
    14c8:	00000013          	addi	x0,x0,0
    14cc:	00008067          	jalr	x0,0(x1)

000014d0 <_otbn_local_app_otbn_ecc_p384_p384_arithmetic_to_boolean_mod>:
    14d0:	00096b8b          	bn.mov         w23, w18
    14d4:	0009ec0b          	bn.mov         w24, w19
    14d8:	0005ec8b          	bn.mov         w25, w11
    14dc:	00066d0b          	bn.mov         w26, w12
    14e0:	048000ef          	jal	x1,1528 <_otbn_local_app_otbn_ecc_p384_p384_arithmetic_to_boolean>
    14e4:	000a6d8b          	bn.mov         w27, w20
    14e8:	000aee0b          	bn.mov         w28, w21
    14ec:	000be90b          	bn.mov         w18, w23
    14f0:	000c698b          	bn.mov         w19, w24
    14f4:	000ce58b          	bn.mov         w11, w25
    14f8:	000d660b          	bn.mov         w12, w26
    14fc:	002fc52b          	bn.addi        w10, w31, 2
    1500:	20a6062b          	bn.add         w12, w12, w10 << 128
    1504:	00d595ab          	bn.sub         w11, w11, w13
    1508:	00e6362b          	bn.subb        w12, w12, w14
    150c:	01c000ef          	jal	x1,1528 <_otbn_local_app_otbn_ecc_p384_p384_arithmetic_to_boolean>
    1510:	000be90b          	bn.mov         w18, w23
    1514:	000c698b          	bn.mov         w19, w24
    1518:	615f900b          	bn.cmp         w31, w21 >> 128
    151c:	07ba0a0b          	bn.sel         w20, w20, w27, z
    1520:	07ca8a8b          	bn.sel         w21, w21, w28, z
    1524:	00008067          	jalr	x0,0(x1)

00001528 <_otbn_local_app_otbn_ecc_p384_p384_arithmetic_to_boolean>:
    1528:	001fc0ab          	bn.addi        w1, w31, 1
    152c:	001fc12b          	bn.addi        w2, w31, 1
    1530:	7e2ff17b          	bn.rshi        w2, w31, w2 >> 127
    1534:	001081ab          	bn.add         w3, w1, w1
    1538:	0021222b          	bn.addc        w4, w2, w2
    153c:	81f2727b          	bn.rshi        w4, w4, w31 >> 129
    1540:	7e4ff27b          	bn.rshi        w4, w31, w4 >> 127
    1544:	0120ea7b          	bn.xor         w20, w1, w18
    1548:	01316afb          	bn.xor         w21, w2, w19
    154c:	0140a2fb          	bn.and         w5, w1, w20
    1550:	0151237b          	bn.and         w6, w2, w21
    1554:	00b1ea7b          	bn.xor         w20, w3, w11
    1558:	00c26afb          	bn.xor         w21, w4, w12
    155c:	0140e0fb          	bn.xor         w1, w1, w20
    1560:	0151617b          	bn.xor         w2, w2, w21
    1564:	0120a0fb          	bn.and         w1, w1, w18
    1568:	0131217b          	bn.and         w2, w2, w19
    156c:	0012e2fb          	bn.xor         w5, w5, w1
    1570:	0023637b          	bn.xor         w6, w6, w2
    1574:	00b1a0fb          	bn.and         w1, w3, w11
    1578:	00c2217b          	bn.and         w2, w4, w12
    157c:	0012e2fb          	bn.xor         w5, w5, w1
    1580:	0023637b          	bn.xor         w6, w6, w2
    1584:	00b6107b          	loopi          384, 12
    1588:	0121a0fb          	bn.and         w1, w3, w18
    158c:	0132217b          	bn.and         w2, w4, w19
    1590:	0050e0fb          	bn.xor         w1, w1, w5
    1594:	0061617b          	bn.xor         w2, w2, w6
    1598:	00b1a1fb          	bn.and         w3, w3, w11
    159c:	00c2227b          	bn.and         w4, w4, w12
    15a0:	0030e0fb          	bn.xor         w1, w1, w3
    15a4:	0041617b          	bn.xor         w2, w2, w4
    15a8:	001081ab          	bn.add         w3, w1, w1
    15ac:	0021222b          	bn.addc        w4, w2, w2
    15b0:	81f2727b          	bn.rshi        w4, w4, w31 >> 129
    15b4:	7e4ff27b          	bn.rshi        w4, w31, w4 >> 127
    15b8:	003a6a7b          	bn.xor         w20, w20, w3
    15bc:	004aeafb          	bn.xor         w21, w21, w4
    15c0:	00008067          	jalr	x0,0(x1)

Disassembly of section .rodata.otbn.data:

00000000 <_otbn_local_app_otbn_ecc_p384__dmem_data_start>:
   0:	d3ec2aef          	jal	x21,fffc253e <_otbn_remote_app_otbn_ecc_p384__checksum+0xe4b379d2>
   4:	c8ed                	c.beqz	x9,f6 <_otbn_local_app_otbn_ecc_p384_p384_gx+0x36>
   6:	2a85                	c.jal	176 <_otbn_local_app_otbn_ecc_p384_MODE_SIGN+0x1b>
   8:	d19d                	c.beqz	x11,ffffff2e <_otbn_remote_app_otbn_ecc_p384__checksum+0xe4b753c2>
   a:	8a2e                	c.mv	x20,x11
   c:	398d                	c.jal	fffffc7e <_otbn_remote_app_otbn_ecc_p384__checksum+0xe4b75112>
   e:	c656                	c.swsp	x21,12(x2)
  10:	875a                	c.mv	x14,x22
  12:	088f5013          	unshfli	x0,x30,0x8
  16:	0314                	c.addi4spn	x13,x2,384
  18:	4112                	c.lwsp	x2,4(x2)
  1a:	fe81                	c.bnez	x13,ffffff32 <_otbn_remote_app_otbn_ecc_p384__checksum+0xe4b753c6>
  1c:	9c6e                	c.add	x24,x27
  1e:	181d                	c.addi	x16,-25
  20:	2d19                	c.jal	636 <_otbn_local_app_otbn_ecc_p384_MODE_SHARED_KEY+0x4a>
  22:	e3f8                	c.fsw	f14,68(x15)
  24:	988e056b          	0x988e056b
  28:	e7e4                	c.fsw	f9,76(x15)
  2a:	e23e                	c.fswsp	f15,4(x2)
  2c:	b3312fa7          	fsw	f19,-1217(x2)
	...

00000040 <_otbn_local_app_otbn_ecc_p384_p384_p>:
  40:	ffff                	0xffff
  42:	ffff                	0xffff
	...
  4c:	ffff                	0xffff
  4e:	ffff                	0xffff
  50:	fffe                	c.fswsp	f31,252(x2)
  52:	ffff                	0xffff
  54:	ffff                	0xffff
  56:	ffff                	0xffff
  58:	ffff                	0xffff
  5a:	ffff                	0xffff
  5c:	ffff                	0xffff
  5e:	ffff                	0xffff
  60:	ffff                	0xffff
  62:	ffff                	0xffff
  64:	ffff                	0xffff
  66:	ffff                	0xffff
  68:	ffff                	0xffff
  6a:	ffff                	0xffff
  6c:	ffff                	0xffff
  6e:	ffff                	0xffff
	...

00000080 <_otbn_local_app_otbn_ecc_p384_p384_n>:
  80:	ccc52973          	csrrs	x18,0xccc,x10
  84:	196a                	c.slli	x18,0x3a
  86:	ecec                	c.fsw	f11,92(x9)
  88:	a77a                	c.fsdsp	f30,392(x2)
  8a:	48b0                	c.lw	x12,80(x9)
  8c:	0db2                	c.slli	x27,0xc
  8e:	581a                	c.lwsp	x16,164(x2)
  90:	2ddf f437 4d81      	0x4d81f4372ddf
  96:	ffffc763          	blt	x31,x31,fffff884 <_otbn_remote_app_otbn_ecc_p384__checksum+0xe4b74d18>
  9a:	ffff                	0xffff
  9c:	ffff                	0xffff
  9e:	ffff                	0xffff
  a0:	ffff                	0xffff
  a2:	ffff                	0xffff
  a4:	ffff                	0xffff
  a6:	ffff                	0xffff
  a8:	ffff                	0xffff
  aa:	ffff                	0xffff
  ac:	ffff                	0xffff
  ae:	ffff                	0xffff
	...

000000c0 <_otbn_local_app_otbn_ecc_p384_p384_gx>:
  c0:	72760ab7          	lui	x21,0x72760
  c4:	5e38                	c.lw	x14,120(x12)
  c6:	3a54                	c.fld	f13,176(x12)
  c8:	296c                	c.fld	f11,208(x10)
  ca:	bf55                	c.j	7e <_otbn_local_app_otbn_ecc_p384_p384_p+0x3e>
  cc:	f25d                	c.bnez	x12,72 <_otbn_local_app_otbn_ecc_p384_p384_p+0x32>
  ce:	5502                	c.lwsp	x10,32(x2)
  d0:	2a38                	c.fld	f14,80(x12)
  d2:	8254                	0x8254
  d4:	41e0                	c.lw	x8,68(x11)
  d6:	9b9859f7          	0x9b9859f7
  da:	3b628ba7          	0x3b628ba7
  de:	6e1d                	c.lui	x28,0x7
  e0:	ad74                	c.fsd	f13,216(x10)
  e2:	f320                	c.fsw	f8,96(x14)
  e4:	c71e                	c.swsp	x7,140(x2)
  e6:	8eb1                	c.xor	x13,x12
  e8:	be8b0537          	lui	x10,0xbe8b0
  ec:	ca22                	c.swsp	x8,20(x2)
  ee:	0000aa87          	flw	f21,0(x1)
	...

00000100 <_otbn_local_app_otbn_ecc_p384_p384_gy>:
 100:	0e5f 90ea 1d7c      	0x1d7c90ea0e5f
 106:	819d7a43          	fmadd.s	f20,f26,f25,f16
 10a:	1d7e                	c.slli	x26,0x3f
 10c:	b1ce                	c.fsdsp	f19,224(x2)
 10e:	0a60                	c.addi4spn	x8,x2,284
 110:	b8c0                	c.fsd	f8,176(x9)
 112:	b5f0                	c.fsd	f12,232(x11)
 114:	e9da3113          	sltiu	x2,x20,-355
 118:	147c                	c.addi4spn	x15,x2,556
 11a:	289a                	c.fldsp	f17,384(x2)
 11c:	1dbd                	c.addi	x27,-17
 11e:	f8f4                	c.fsw	f13,116(x9)
 120:	dc29                	c.beqz	x8,7a <_otbn_local_app_otbn_ecc_p384_p384_p+0x3a>
 122:	9292                	c.add	x5,x4
 124:	5d9e98bf 96262c6f 	0x96262c6f5d9e98bf
 12c:	de4a                	c.swsp	x18,60(x2)
 12e:	00003617          	auipc	x12,0x3
	...

00000140 <_otbn_local_app_otbn_ecc_p384_random_seed>:
	...

00000180 <_otbn_local_app_otbn_ecc_p384_mode>:
	...

000001c0 <_otbn_local_app_otbn_ecc_p384_d0>:
	...

00000200 <_otbn_local_app_otbn_ecc_p384_d1>:
	...

00000240 <_otbn_local_app_otbn_ecc_p384_k0>:
	...

00000280 <_otbn_local_app_otbn_ecc_p384_k1>:
	...

000002c0 <_otbn_local_app_otbn_ecc_p384_rnd>:
	...

00000300 <_otbn_local_app_otbn_ecc_p384_msg>:
	...

00000340 <_otbn_local_app_otbn_ecc_p384_r>:
	...

00000380 <_otbn_local_app_otbn_ecc_p384_s>:
	...

000003c0 <_otbn_local_app_otbn_ecc_p384_x>:
	...

00000400 <_otbn_local_app_otbn_ecc_p384_y>:
	...

00000440 <_otbn_local_app_otbn_ecc_p384_x_r>:
	...

