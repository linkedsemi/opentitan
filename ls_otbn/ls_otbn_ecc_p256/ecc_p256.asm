tool_env_var = %s RV32_TOOL_OBJDUMP
configured_tool_path = %s RV32_TOOL_OBJDUMP
objdump = %s /home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump
In archive ls_otbn_ecc_p256/ecc_p256.rv32embed.a:
rw-r--r-- 0/0  19816 Jan  1 08:00 1970 ecc_p256.rv32embed.o
architecture: riscv:rv32, flags 0x00000110:
HAS_SYMS, D_PAGED
start address 0x00000000

Program Header:
    LOAD off    0x00001000 vaddr 0x00000000 paddr 0x00004000 align 2**12
         filesz 0x000010c8 memsz 0x000010c8 flags r-x
    LOAD off    0x00003000 vaddr 0x00000000 paddr 0x00008000 align 2**12
         filesz 0x000000e0 memsz 0x000000e0 flags rw-
Sections:
Idx Name          Size      VMA       LMA       File off  Algn
  0 .rodata.otbn.text 000010c8  00000000  00004000  00001000  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  1 .rodata.otbn.data 000000e0  00000000  00008000  00003000  2**5
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
SYMBOL TABLE:
00000000 l    d  .rodata.otbn.text	00000000 .rodata.otbn.text
00000000 l    d  .rodata.otbn.data	00000000 .rodata.otbn.data
00000000 l    df *ABS*	00000000 _otbn_local_app_ecc_p256_ls_otbn_ecc_p256/src/p256_main.s
00000739 l       *ABS*	00000000 _otbn_local_app_ecc_p256_HARDENED_BOOL_TRUE
000001d4 l       *ABS*	00000000 _otbn_local_app_ecc_p256_HARDENED_BOOL_FALSE
00000038 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_random_keygen
00000044 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_ecdsa_sign
00000050 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_ecdsa_verify
0000005c l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_shared_key
00000000 l    df *ABS*	00000000 _otbn_local_app_ecc_p256_ls_otbn_ecc_p256/src/p256_base.s
00000098 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_reduce
000005e0 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_nomul
000005e8 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_fetch_proj_randomize
00000610 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_proj_double
00000774 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_random_scalar
0000079c l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_random_scalar_retry
00000864 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_boolean_to_arithmetic
00000000 l    df *ABS*	00000000 _otbn_local_app_ecc_p256_ls_otbn_ecc_p256/src/p256_isoncurve.s
00000739 l       *ABS*	00000000 _otbn_local_app_ecc_p256_HARDENED_BOOL_TRUE
000001d4 l       *ABS*	00000000 _otbn_local_app_ecc_p256_HARDENED_BOOL_FALSE
00000a10 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256__x_valid
00000a38 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256__y_valid
00000a5c l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256__xy_on_curve
00000000 l    df *ABS*	00000000 _otbn_local_app_ecc_p256_ls_otbn_ecc_p256/src/p256_shared_key.s
00000000 l    df *ABS*	00000000 _otbn_local_app_ecc_p256_ls_otbn_ecc_p256/src/p256_sign.s
00000000 l    df *ABS*	00000000 _otbn_local_app_ecc_p256_ls_otbn_ecc_p256/src/p256_verify.s
00000639 l       *ABS*	00000000 _otbn_local_app_ecc_p256_HARDENED_BOOL_TRUE_XOR_COUNTER
000001d4 l       *ABS*	00000000 _otbn_local_app_ecc_p256_HARDENED_BOOL_FALSE
00000ff0 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_mod_inv_var
00000f48 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_no_both
00000f94 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_no_q
00000f70 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_no_g
00001018 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_ebgcd_loop
00001054 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_ebgcd_u_odd
00001044 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_ebgcd_r_odd
00001090 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_ebgcd_uv_odd
00001080 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_ebgcd_s_odd
000010ac l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_ebgcd_v_gte_u
00000dc4 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_verify
00000a60 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_invalid_input
00000828 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_generate_k
00000040 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p256_p256_r448
000002cc g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_proj_add
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p256__dmem_data_start
000010c8 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256__imem_end
00000727 g       *ABS*	00000000 _otbn_local_app_ecc_p256_MODE_VERIFY
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256__imem_start
00000080 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p256_p256_u_n
000003d4 g       *ABS*	00000000 _otbn_local_app_ecc_p256_MODE_KEYGEN
00000a74 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_shared_key
000001cc g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_mul_modp
00000708 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_base_mult
000008f0 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_key_from_seed
00000060 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p256_p256_n
00000078 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_trigger_fault_if_fg0_z
00000020 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p256_p256_p
000007ec g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_generate_random_key
00000dbc g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_end_flag
00000afc g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_arithmetic_to_boolean_mod
00000620 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_scalar_mult_int
0000096c g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_isoncurve
000000c0 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p256_p256_gy
00000bfc g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_sign
00000154 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_mod_mul_256x256
000000e0 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p256__dmem_data_end
0000019c g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_mod_mul_320x128
0000059c g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_mod_inv
000000a0 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p256_p256_gx
000009d4 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_p256_check_public_key
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p256_p256_b
00000b50 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_arithmetic_to_boolean
0000015b g       *ABS*	00000000 _otbn_local_app_ecc_p256_MODE_SIGN
000002a0 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_setup_modp
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_start
000005ec g       *ABS*	00000000 _otbn_local_app_ecc_p256_MODE_SHARED_KEY
0000040c g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p256_proj_to_affine
000000e0 g       *ABS*	00000000 _otbn_local_app_ecc_p256__dmem_bss_offset
00000dc4 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_verify
00000a60 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_invalid_input
00000828 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_generate_k
00000040 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_r448
000002cc g       *ABS*	00000000 _otbn_remote_app_ecc_p256_proj_add
00000000 g       *ABS*	00000000 _otbn_remote_app_ecc_p256__dmem_data_start
00000180 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_x
00000240 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_x_r
000010c8 g       *ABS*	00000000 _otbn_remote_app_ecc_p256__imem_end
00000727 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_MODE_VERIFY
00000000 g       *ABS*	00000000 _otbn_remote_app_ecc_p256__imem_start
00000200 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_d1
00000080 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_u_n
000003d4 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_MODE_KEYGEN
00000a74 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_shared_key
000001cc g       *ABS*	00000000 _otbn_remote_app_ecc_p256_mul_modp
00000120 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_msg
00000708 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_base_mult
000008f0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_key_from_seed
00000140 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_r
00000060 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_n
00000078 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_trigger_fault_if_fg0_z
00000100 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_mode
00000020 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_p
000007ec g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_generate_random_key
00000dbc g       *ABS*	00000000 _otbn_remote_app_ecc_p256_end_flag
00000afc g       *ABS*	00000000 _otbn_remote_app_ecc_p256_arithmetic_to_boolean_mod
00000620 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_scalar_mult_int
000001c0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_d0
0000096c g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_isoncurve
000000c0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_gy
000000e0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256__dmem_bss_start
00000bfc g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_sign
000001a0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_y
00000154 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_mod_mul_256x256
000000e0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256__dmem_data_end
0000019c g       *ABS*	00000000 _otbn_remote_app_ecc_p256_mod_mul_320x128
0000059c g       *ABS*	00000000 _otbn_remote_app_ecc_p256_mod_inv
000000a0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_gx
00000104 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_ok
00000160 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_s
000009d4 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_check_public_key
00000000 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_p256_b
00000b50 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_arithmetic_to_boolean
0000015b g       *ABS*	00000000 _otbn_remote_app_ecc_p256_MODE_SIGN
000002a0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_setup_modp
00000000 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_start
000005ec g       *ABS*	00000000 _otbn_remote_app_ecc_p256_MODE_SHARED_KEY
000000e0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256_random_seed
00000260 g       *ABS*	00000000 _otbn_remote_app_ecc_p256__dmem_bss_end
0000040c g       *ABS*	00000000 _otbn_remote_app_ecc_p256_proj_to_affine
000000e0 g       *ABS*	00000000 _otbn_remote_app_ecc_p256__dmem_bss_offset
da4a1454 g       *ABS*	00000000 _otbn_remote_app_ecc_p256__checksum


Contents of section .rodata.otbn.text:
 0000 37010000 13010110 03210100 9301403d  7........!....@=
 0010 63043102 9301b015 63063102 93017072  c.1.....c.1...pr
 0020 63083102 9301c05e 630a3102 731000c0  c.1....^c.1.s...
 0030 731000c0 731000c0 ef00407b ef00c06c  s...s.....@{...l
 0040 73000000 ef00407e ef00503b 73000000  s.....@~..P;s...
 0050 ef005018 ef001057 73000000 ef009017  ..P....Ws.......
 0060 37010000 13014110 93019073 23203100  7.....A....s# 1.
 0070 ef005020 73000000 7311007c 13718100  ..P s...s..|.q..
 0080 13513100 33012040 9301f001 0b403100  .Q1.3. @.....@1.
 0090 fbefff01 67800000 fb7a3aff 3b90ca01  ....g....z:.;...
 00a0 3ba0ca03 bbabca49 3b80ca05 3b80ca0b  ;......I;...;...
 00b0 3b80ca11 3ba0ca07 3ba0ca0d 3ba0ca13  ;...;...;...;...
 00c0 bbabca79 3b80ca0f 3b80ca15 3b80ca1b  ...y;...;...;...
 00d0 3ba0ca17 3bacca5d 3b8cca7f 2b0afa01  ;...;..];...+...
 00e0 fbfc4fff 2b0c5c01 abacfc01 2b0c6c01  ..O.+.\.....+.l.
 00f0 abacfc01 fbfa8c01 3b905e01 3ba05e03  ........;.^.;.^.
 0100 3bab5e49 3b805e05 3b805e0b 3b805e11  ;.^I;.^.;.^.;.^.
 0110 3ba05e07 3ba05e0d 3ba05e13 3bab5e79  ;.^.;.^.;.^.;.^y
 0120 3b805e0f 3b805e15 3b805e1b 3ba05e17  ;.^.;.^.;.^.;.^.
 0130 bbab5e5d bb8b5e7f ab8bfb01 2b9b6901  ..^]..^.....+.i.
 0140 2b3a7a01 8b8afe05 ab1a5b01 abd9fa01  +:z.......[.....
 0150 67800000 3b109c01 3b209c03 bb299c49  g...;...; ...).I
 0160 3b009c05 3b009c0b 3b009c11 3b209c07  ;...;...;...; ..
 0170 3b209c0d 3b209c13 bb299c79 3b009c0f  ; ..; ...).y;...
 0180 3b009c15 3b009c1b 3b209c17 3b2a9c5d  ;...;...; ..;*.]
 0190 3b0a9c7f 0b0bfe03 6ff01ff0 3b10ac01  ;.......o...;...
 01a0 3b20ac09 bb29ac43 3b00ac0b 3b00ac05  ; ...).C;...;...
 01b0 3b20ac0d bb29ac67 3b00ac0f 3b80ac01  ; ...).g;...;...
 01c0 3baaac29 0b0bfe03 6ff01fed 3b309c19  ;..)....o...;0..
 01d0 3b209c13 3b209c0d 3b2a9c67 3b009c1b  ; ..; ..;*.g;...
 01e0 3b009c15 3b009c0f 3b209c1d 3b209c17  ;...;...; ..; ..
 01f0 bb499c3f 3b109c01 3b003e01 3b803e19  .I.?;...;.>.;.>.
 0200 3b209c09 3b209c03 3b203e03 3baa3e5b  ; ..; ..; >.;.>[
 0210 3b009c11 3b009c0b 3b009c05 3b003e05  ;...;...;...;.>.
 0220 3b803e1d 3b203e07 bbaa3e3f 7bbb5a81  ;.>.; >...>?{.Z.
 0230 2b5afa01 ab5afb01 ab5a5a01 7b7cfb21  +Z...Z...ZZ.{|.!
 0240 ab1c8c49 ab9c8c61 abdc9c01 abdc5c01  ...I...a......\.
 0250 3b1a3e29 bb1a3e31 2b8b4a21 2b0b6b09  ;.>)..>1+.J!+.k.
 0260 ab0b5a01 2b0c5a11 2b0c5c11 2b0c8c09  ..Z.+.Z.+.\.+...
 0270 2b0a7b39 abaa7f49 2b1a8a09 abbafa01  +.{9...I+.......
 0280 2b5b5a01 7bfcfa21 ab1b8c49 ab9b8b61  +[Z.{..!...I...a
 0290 abdb7b01 abdb6b01 abd97c41 67800000  ..{...k...|Ag...
 02a0 1301d001 b7010000 93810102 0bc02100  ..............!.
 02b0 0bf00e80 2b9edf01 1301d001 b7010000  ....+...........
 02c0 93810104 0bc02100 67800000 0bec0500  ......!.g.......
 02d0 8b6c0400 eff09fef 0be70900 0b6c0600  .l...........l..
 02e0 8bec0400 eff09fee 8be70900 0bec0600  ................
 02f0 8b6c0500 eff09fed 0be80900 abd8c500  .l..............
 0300 2b599400 0bec0800 8b6c0900 eff01fec  +Y.......l......
 0310 2b59f700 abd82941 2b59d600 abd9a400  +Y....)A+Y......
 0320 0b6c0900 8bec0900 eff05fea 0be90900  .l........_.....
 0330 abd90701 2b593941 abd9d500 2b56a400  ....+Y9A....+V..
 0340 0bec0900 8b6c0600 eff05fe8 8be50900  .....l...._.....
 0350 2b560701 2bd6c540 0bec0d00 8b6c0800  +V..+..@.....l..
 0360 eff0dfe6 ab553641 abd6b500 abd5d500  .....U6A........
 0370 abd6b740 abd5b700 0bec0d00 8b6c0600  ...@.........l..
 0380 eff0dfe4 ab570801 2bd80701 2bd60941  .....W..+...+..A
 0390 2b56e640 ab57c600 2bd6c700 ab57e700  +V.@.W..+....W..
 03a0 2bd7e700 2b570741 0b6c0900 8b6c0600  +...+W.A.l...l..
 03b0 eff0dfe1 8be70900 0b6c0700 8b6c0600  .........l...l..
 03c0 eff0dfe0 0be80900 0bec0500 8bec0600  ................
 03d0 eff0dfdf 2bd60901 0bec0800 8bec0500  ....+...........
 03e0 eff0dfde abd5f940 0b6c0900 8bec0600  .......@.l......
 03f0 eff0dfdd 8be60900 0bec0800 8b6c0700  .............l..
 0400 eff0dfdc abd63601 67800000 2b55f501  ......6.g...+U..
 0410 0b6c0500 8b6c0500 eff05fdb 0bec0900  .l...l...._.....
 0420 8b6c0500 eff09fda 0be60900 0bec0900  .l..............
 0430 8bec0900 eff09fd9 0bec0900 8b6c0500  .............l..
 0440 eff0dfd8 8be60900 0bec0900 fb112000  .............. .
 0450 8bec0900 eff09fd7 0bec0900 8bec0600  ................
 0460 eff0dfd6 0be70900 0bec0900 7b132000  ............{. .
 0470 8bec0900 eff09fd5 0bec0900 8b6c0700  .............l..
 0480 eff0dfd4 8be70900 0bec0900 fb112000  .............. .
 0490 8bec0900 eff09fd3 0bec0900 8bec0600  ................
 04a0 eff0dfd2 0be80900 0bec0900 fb172000  .............. .
 04b0 8bec0900 eff09fd1 0bec0900 8b6c0800  .............l..
 04c0 eff0dfd0 8be80900 0bec0900 7b112000  ............{. .
 04d0 8bec0900 eff09fcf 0bec0900 8b6c0600  .............l..
 04e0 eff0dfce 0be90900 0bec0900 7b902000  ............{. .
 04f0 8bec0900 eff09fcd 0bec0900 8b6c0500  .............l..
 0500 eff0dfcc 0bec0900 7b102200 8bec0900  ........{.".....
 0510 eff0dfcb 0bec0900 8b6c0900 eff01fcb  .........l......
 0520 0bec0900 7b902000 8bec0900 eff01fca  ....{. .........
 0530 0bec0900 8b6c0900 eff05fc9 0bec0900  .....l...._.....
 0540 7b1f2000 8bec0900 eff05fc8 0bec0900  {. ......._.....
 0550 8bec0800 eff09fc7 0bec0900 7b112000  ............{. .
 0560 8bec0900 eff09fc6 0bec0900 8b6c0500  .............l..
 0570 eff0dfc5 0be70900 0b6c0400 8b6c0700  .........l...l..
 0580 eff0dfc4 8be50900 0bec0400 8b6c0700  .............l..
 0590 eff0dfc3 0be60900 67800000 0b710000  ........g....q..
 05a0 2b412140 abc01f00 7b10d400 0bec0000  +A!@....{.......
 05b0 8bec0000 eff01fba 8be10900 2b012100  ............+.!.
 05c0 8b803000 7321007c 13711100 630a0100  ..0.s!.|.q..c...
 05d0 0bec0100 8b6c0000 eff0dfb7 8be00900  .....l..........
 05e0 13000000 67800000 2bc81f00 0bc0aa00  ....g...+.......
 05f0 8b6c0800 eff09fbd 0be70900 0b40ab00  .l...........@..
 0600 8b6c0800 eff09fbc 8be70900 67800000  .l..........g...
 0610 8b650400 0be60400 8b660500 6ff01fcb  .e.......f..o...
 0620 eff01fc8 1301b001 b7010000 93810100  ................
 0630 0bc02100 13058001 eff01ffb 0b640700  ..!..........d..
 0640 8be40700 0b650800 eff09ffc 0be20500  .....e..........
 0650 8b620600 0be30600 0be40f00 abc41f00  .b..............
 0660 0be50f00 fbb00040 7b30f041 fbb12140  .......@{0.A..!@
 0670 7b31f141 7b101502 eff09ff9 eff0dff6  {1.A{...........
 0680 7bea3000 0b044702 8b845702 0b056802  {.0...G...W...h.
 0690 8be30500 0b6d0600 0bef0600 eff01fc3  .....m..........
 06a0 7bca3000 0b847502 8b04a603 0b85e603  {.0...u.........
 06b0 fbf000fe 7b70f0ff fbf121fe 7b71f1ff  ....{p....!.{q..
 06c0 8be50f00 0be60f00 8be60f00 abc31f00  ................
 06d0 0b6c0200 8bec0300 eff05faf 0be20900  .l........_.....
 06e0 0bec0200 8bec0300 eff05fae 8be20900  .........._.....
 06f0 0b6c0300 8bec0300 eff05fad 0be30900  .l........_.....
 0700 0b10f501 6ff05f97 fbefff01 37080000  ....o._.....7...
 0710 1308081c 13010000 0b412800 13011000  .........A(.....
 0720 0b402800 37080000 13080820 13012000  .@(.7...... .. .
 0730 0b412800 13013000 0b402800 b70a0000  .A(...0..@(.....
 0740 938a0a0a 370b0000 130b0b0c eff05fed  ....7........._.
 0750 eff0dfcb 1301b000 b70a0000 938a0a18  ................
 0760 8bd02a00 370b0000 130b0b1a 0b502b00  ..*.7........P+.
 0770 67800000 fbefff01 1301d001 b7010000  g...............
 0780 93810106 0bc02100 0bf00e80 1301c001  ......!.........
 0790 b7010000 93810108 0bc02100 2bc71f00  ..........!.+...
 07a0 1301f000 b7010000 9381010e 0bc02100  ..............!.
 07b0 abc70700 0bd02100 7b680801 0bec0700  ......!.{h......
 07c0 8b6c0800 0b6d0700 eff05f9d 0be60900  .l...m...._.....
 07d0 fbe81801 7b692901 8be60f00 2b56d600  ....{i).....+V..
 07e0 0b10f601 6ff05f89 67800000 fbefff01  ....o._.g.......
 07f0 eff05ff8 370a0000 130a0a1c 1301f000  .._.7...........
 0800 0b512a00 13010001 0b502a00 370a0000  .Q*......P*.7...
 0810 130a0a20 13011001 0b512a00 13012001  ... .....Q*... .
 0820 0b502a00 67800000 fbefff01 eff09ff4  .P*.g...........
 0830 371a0000 130a0ac0 1301f000 0b512a00  7............Q*.
 0840 13010001 0b502a00 371a0000 130a0ac4  .....P*.7.......
 0850 13011001 0b512a00 13012001 0b502a00  .....Q*... ..P*.
 0860 67800000 fbbafa41 fbba5fc1 fbbfffc1  g......A.._.....
 0870 fbb5f541 fbb5bfc0 abc01f00 2bc11f00  ...A........+...
 0880 7bf12fbe fb611a00 7be22a00 ab911100  {./..a..{.*.....
 0890 2b322200 ab9fff01 7b72f241 7bf24fbe  +2".....{r.A{.O.
 08a0 fbe14101 7b625201 fbe0a000 7b61b100  ..A.{bR.....{a..
 08b0 7b6a1a00 fbea2a00 2b1a1a00 abba2a00  {j....*.+.....*.
 08c0 ab9fff01 fbfafa41 fbfa5fbf 2bce0f00  .......A.._.+...
 08d0 abce0f00 7b6a4e01 fbea5e01 7b6a3a00  ....{jN...^.{j:.
 08e0 fbea4a00 7b6a4e01 fbea5e01 67800000  ..J.{jN...^.g...
 08f0 eff05ff7 1301d001 b7010000 93810106  .._.............
 0900 0bc02100 7bbefec1 fbbedfc1 2b1cc501  ..!.{.......+...
 0910 abbcd501 0b058501 8b859501 fbbc5f41  .............._A
 0920 fbbcfcc1 fbea9a01 2b1dca01 abbdda01  ........+.......
 0930 0b0aaa01 8b8aba01 2b9dcf01 abbddc01  ........+.......
 0940 0b8caf01 8b8cbc01 2b0aca01 abaada01  ........+.......
 0950 2b1a8a01 abba9a01 2b1dca01 abbdda01  +.......+.......
 0960 0b0aaa01 8b8aba01 67800000 eff05f93  ........g....._.
 0970 1301b001 b7010000 93810100 0bc02100  ..............!.
 0980 b7010000 93810118 1301a001 0bc02100  ..............!.
 0990 8b6c0d00 0b6c0d00 eff05f83 8bec0900  .l...l...._.....
 09a0 0b6c0d00 eff09f82 abd9a941 abd9a941  .l.........A...A
 09b0 abd9a941 2bd9b901 b7010000 9381011a  ...A+...........
 09c0 13018001 0bc02100 8b6c0c00 eff01f80  ......!..l......
 09d0 67800000 fbefff01 1301d001 b7010000  g...............
 09e0 93810102 0bc02100 13012000 b7010000  ......!... .....
 09f0 93810118 0bc02100 0b10d101 7321007c  ......!.....s!.|
 0a00 13711100 63160100 6f008005 731000c0  .q..c...o...s...
 0a10 13012000 b7010000 9381011a 0bc02100  .. ...........!.
 0a20 0b10d101 7321007c 13711100 63160100  ....s!.|.q..c...
 0a30 6f000003 731000c0 eff05ff3 0b103901  o...s....._...9.
 0a40 7321007c 13718100 631a0100 6f004001  s!.|.q..c...o.@.
 0a50 731000c0 731000c0 731000c0 67800000  s...s...s...g...
 0a60 37010000 13014110 9301401d 23203100  7.....A...@.# 1.
 0a70 73000000 fbefff01 37080000 1308081c  s.......7.......
 0a80 13010000 0b412800 13011000 0b402800  .....A(......@(.
 0a90 37080000 13080820 13012000 0b412800  7...... .. ..A(.
 0aa0 13013000 0b402800 b70a0000 938a0a18  ..0..@(.........
 0ab0 370b0000 130b0b1a eff09fb6 2bc11f00  7...........+...
 0ac0 2b542440 eff09f94 1301b000 0bd02a00  +T$@..........*.
 0ad0 8b6c0700 0b6c0100 eff04fef 13013001  .l...l....O...0.
 0ae0 0b502b00 ef008001 93014001 37020000  .P+.......@.7...
 0af0 13020218 0b503200 67800000 0bec0900  .....P2.g.......
 0b00 8bec0500 0be90900 8be90f00 0be60f00  ................
 0b10 ef000004 0b6d0a00 8bed0a00 0b690c00  .....m.......i..
 0b20 8be90f00 8be50c00 0be60f00 8b7e0000  .............~..
 0b30 2b462600 ab95d501 2b36f601 ef004001  +F&.....+6....@.
 0b40 8b690c00 0b90fa01 0b0aaa07 67800000  .i..........g...
 0b50 fbf9f901 fbf93fff 7b76f601 7bf6cffe  ......?.{v..{...
 0b60 abc01f00 2bc11f00 7bf12ffe ab811000  ....+...{./.....
 0b70 2b222100 7b72f201 7bf24ffe 7bea2001  +"!.{r..{.O.{. .
 0b80 fb6a3101 fba24001 7b235101 7beab100  .j1...@.{#Q.{...
 0b90 fb6ac200 fbe04001 7b615101 fba02001  .j....@.{aQ... .
 0ba0 7b213101 fbe21200 7b632300 fba0b100  {!1.....{c#.....
 0bb0 7b21c200 fbe21200 7b632300 7b10b400  {!......{c#.{...
 0bc0 fba02101 7b213201 fbe05000 7b616100  ..!.{!2...P.{aa.
 0bd0 fba1b100 7b22c200 fbe03000 7b614100  ....{"....0.{aA.
 0be0 ab811000 2b222100 7b72f201 7bf24ffe  ....+"!.{r..{.O.
 0bf0 7b6a3a00 fbea4a00 67800000 fbefff01  {j:...J.g.......
 0c00 37180000 130808c0 13010000 0b412800  7............A(.
 0c10 13011000 0b402800 37180000 130808c4  .....@(.7.......
 0c20 13012000 0b412800 13013000 0b402800  .. ..A(...0..@(.
 0c30 1301d001 b7010000 93810106 0bc02100  ..............!.
 0c40 0bf00e80 1301c001 b7010000 93810108  ................
 0c50 0bc02100 b70a0000 938a0a0a 370b0000  ..!.........7...
 0c60 130b0b0c eff0df9b eff04ffa 1301d001  ..........O.....
 0c70 b7010000 93810106 0bc02100 0bf00e80  ..........!.....
 0c80 1301c001 b7010000 93810108 0bc02100  ..............!.
 0c90 37180000 130808c0 13010000 0b412800  7............A(.
 0ca0 13011000 0b402800 37180000 130808c4  .....@(.7.......
 0cb0 13012000 0b412800 13013000 0b402800  .. ..A(...0..@(.
 0cc0 2bc20f00 7bf24f80 2b421200 0b6c0000  +...{.O.+B...l..
 0cd0 8bec0000 0b6d0200 eff04fcc 0be00900  .....m....O.....
 0ce0 0b6c0100 8bec0100 eff04fcb 2b503001  .l........O.+P0.
 0cf0 eff0df8a 37080000 1308081c 13012000  ....7......... .
 0d00 0b412800 13013000 0b402800 37080000  .A(...0..@(.7...
 0d10 13080820 13015000 0b412800 13016000  ... ..P..A(...`.
 0d20 0b402800 0b6c0100 8bec0100 0b6d0200  .@(..l.......m..
 0d30 eff0cfc6 0be00900 0bec0200 8b6c0300  .............l..
 0d40 0b6d0200 eff08fc5 2b503001 0b10f001  .m......+P0.....
 0d50 eff08fb2 2bdcf501 b7090000 93890914  ....+...........
 0d60 13018001 0bd02900 8b6c0000 eff08fbe  ......)..l......
 0d70 0bec0000 8bec0900 eff0cfbd 0be00900  ................
 0d80 37090000 13090912 13018001 0b402900  7............@).
 0d90 8b6c0200 eff00fbc 0bec0000 8bec0900  .l..............
 0da0 eff04fbb 2b503001 370a0000 130a0a16  ..O.+P0.7.......
 0db0 13010000 0b502a00 67800000 2bcb5f05  .....P*.g...+._.
 0dc0 73000000 fbefff01 1301b001 b7010000  s...............
 0dd0 93810100 0bc02100 1301d001 b7010000  ......!.........
 0de0 93810106 0bc02100 0bf00e80 1301c001  ......!.........
 0df0 b7010000 93810108 0bc02100 370a0000  ..........!.7...
 0e00 130a0a16 0b400a00 0b10f001 7321007c  .....@......s!.|
 0e10 13718100 63040100 6ff09fc4 0b10d001  .q..c...o.......
 0e20 7321007c 13711100 63140100 6ff05fc3  s!.|.q..c...o._.
 0e30 ef00001c b7090000 93890914 13018001  ................
 0e40 0bc02900 0b10fc01 7321007c 13718100  ..).....s!.|.q..
 0e50 63040100 6ff0dfc0 0b10dc01 7321007c  c...o.......s!.|
 0e60 13711100 63140100 6ff09fbf 8bec0000  .q..c...o.......
 0e70 eff04fae 0be00900 37090000 13090912  ..O.....7.......
 0e80 13018001 0b402900 8bec0000 eff08fac  .....@).........
 0e90 8be00900 eff0cfc0 1301b000 b70a0000  ................
 0ea0 938a0a18 8bc02a00 370b0000 130b0b1a  ......*.7.......
 0eb0 0b402b00 abc61f00 93068000 b70b0000  .@+.............
 0ec0 938b0b0a 0bc0db00 13079000 370c0000  ............7...
 0ed0 130c0c0c 0b40ec00 2bc51f00 eff00fbf  .....@..+.......
 0ee0 8be10500 0b620600 8be20600 7b211000  .....b......{!..
 0ef0 8be50f00 2bc61f00 8be60f00 13060000  ....+...........
 0f00 93051000 7b105402 0be40500 8b640600  ....{.T......d..
 0f10 0be50600 eff08fbb 2b012100 7321007c  ........+.!.s!.|
 0f20 13711100 63020102 b3f52500 0be40100  .q..c.....%.....
 0f30 8b640200 0be50200 eff04fb9 6f008005  .d........O.o...
 0f40 731000c0 731000c0 b3d52500 2b030000  s...s.....%.+...
 0f50 7321007c 13711100 630c0100 b3f52500  s!.|.q..c.....%.
 0f60 0bc0da00 0b40eb00 2bc51f00 eff00fb6  .....@..+.......
 0f70 2b831000 7321007c 13711100 630c0100  +...s!.|.q..c...
 0f80 b3f52500 0bc0db00 0b40ec00 2bc51f00  ..%......@..+...
 0f90 eff0cfb3 2b000000 ab801000 3306b600  ....+.......3...
 0fa0 0be00600 ef00c004 0bec0000 8bec0500  ................
 0fb0 eff0cfa1 b7010000 93810106 0bc00100  ................
 0fc0 0b700080 2bdcf901 37010000 13014110  .p..+...7.....A.
 0fd0 93019063 b3c1c100 23203100 b7080000  ...c....# 1.....
 0fe0 93880824 13018001 0bd02800 67800000  ...$......(.g...
 0ff0 0b10f001 7321007c 13718100 63040100  ....s!.|.q..c...
 1000 6ff01fa6 0be10f00 abc11f00 0b720000  o............r..
 1010 8b730000 8b620000 7b424200 7321007c  .s...b..{BB.s!.|
 1020 13714100 63180102 7bf24f00 7b412100  .qA.c...{.O.{A!.
 1030 7321007c 13714100 63160100 7bf12f00  s!.|.qA.c...{./.
 1040 6ff09ffd 2b812300 2ba3ff01 7b712300  o...+.#.+...{q#.
 1050 6ff09ffc fbc25200 7321007c 13714100  o.....R.s!.|.qA.
 1060 63180102 fbf25f00 fbc13100 7321007c  c....._...1.s!.|
 1070 13714100 63160100 fbf13f00 6ff0dff9  .qA.c.....?.o...
 1080 ab813300 2ba3ff01 fb713300 6ff0dff8  ..3.+....q3.o...
 1090 0b904200 7321007c 13711100 63080100  ..B.s!.|.q..c...
 10a0 2b513140 2b125200 6ff01ff7 abd12140  +Q1@+.R.o.....!@
 10b0 ab924200 7321007c 13718100 e30e01f4  ..B.s!.|.q......
 10c0 ab50f101 67800000                    .P..g...        
Contents of section .rodata.otbn.data:
 0000 4b60d227 3e3cce3b f6b053cc b0061d65  K`.'><.;..S....e
 0010 bc869876 55bdebb3 e7933aaa d835c65a  ...vU.....:..5.Z
 0020 ffffffff ffffffff ffffffff 00000000  ................
 0030 00000000 00000000 01000000 ffffffff  ................
 0040 ffffffff feffffff feffffff ffffffff  ................
 0050 00000000 02000000 03000000 00000000  ................
 0060 512563fc c2cab9f3 849e17a7 adfae6bc  Q%c.............
 0070 ffffffff ffffffff 00000000 ffffffff  ................
 0080 fe9bdfee 85fd2f01 216c1adf 52051943  ....../.!l..R..C
 0090 ffffffff feffffff ffffffff 00000000  ................
 00a0 96c298d8 4539a1f4 a033eb2d 817d0377  ....E9...3.-.}.w
 00b0 f240a463 e5e6bcf8 47422ce1 f2d1176b  .@.c....GB,....k
 00c0 f551bf37 6840b6cb ce5e316b 5733ce2b  .Q.7h@...^1kW3.+
 00d0 169e0f7c 4aebe78e 9b7f1afe e242e34f  ...|J........B.O

Disassembly of section .rodata.otbn.text:

00000000 <_otbn_local_app_ecc_p256__imem_start>:
       0:	00000137          	lui	x2,0x0
       4:	10010113          	addi	x2,x2,256 # 100 <_otbn_remote_app_ecc_p256_mode>
       8:	00012103          	lw	x2,0(x2)
       c:	3d400193          	addi	x3,x0,980
      10:	02310463          	beq	x2,x3,38 <_otbn_local_app_ecc_p256_random_keygen>
      14:	15b00193          	addi	x3,x0,347
      18:	02310663          	beq	x2,x3,44 <_otbn_local_app_ecc_p256_ecdsa_sign>
      1c:	72700193          	addi	x3,x0,1831
      20:	02310863          	beq	x2,x3,50 <_otbn_local_app_ecc_p256_ecdsa_verify>
      24:	5ec00193          	addi	x3,x0,1516
      28:	02310a63          	beq	x2,x3,5c <_otbn_local_app_ecc_p256_shared_key>
      2c:	c0001073          	unimp
      30:	c0001073          	unimp
      34:	c0001073          	unimp

00000038 <_otbn_local_app_ecc_p256_random_keygen>:
      38:	7b4000ef          	jal	x1,7ec <_otbn_local_app_ecc_p256_p256_generate_random_key>
      3c:	6cc000ef          	jal	x1,708 <_otbn_local_app_ecc_p256_p256_base_mult>
      40:	00000073          	ecall

00000044 <_otbn_local_app_ecc_p256_ecdsa_sign>:
      44:	7e4000ef          	jal	x1,828 <_otbn_local_app_ecc_p256_p256_generate_k>
      48:	3b5000ef          	jal	x1,bfc <_otbn_local_app_ecc_p256_p256_sign>
      4c:	00000073          	ecall

00000050 <_otbn_local_app_ecc_p256_ecdsa_verify>:
      50:	185000ef          	jal	x1,9d4 <_otbn_local_app_ecc_p256_p256_check_public_key>
      54:	571000ef          	jal	x1,dc4 <_otbn_local_app_ecc_p256_p256_verify>
      58:	00000073          	ecall

0000005c <_otbn_local_app_ecc_p256_shared_key>:
      5c:	179000ef          	jal	x1,9d4 <_otbn_local_app_ecc_p256_p256_check_public_key>
      60:	00000137          	lui	x2,0x0
      64:	10410113          	addi	x2,x2,260 # 104 <_otbn_remote_app_ecc_p256_ok>
      68:	73900193          	addi	x3,x0,1849
      6c:	00312023          	sw	x3,0(x2)
      70:	205000ef          	jal	x1,a74 <_otbn_local_app_ecc_p256_p256_shared_key>
      74:	00000073          	ecall

00000078 <_otbn_local_app_ecc_p256_trigger_fault_if_fg0_z>:
      78:	7c001173          	csrrw	x2,0x7c0,x0
      7c:	00817113          	andi	x2,x2,8
      80:	00315113          	srli	x2,x2,0x3
      84:	40200133          	sub	x2,x0,x2
      88:	01f00193          	addi	x3,x0,31
      8c:	0031400b          	bn.lid         x3, 0(x2)
      90:	01ffeffb          	bn.xor         w31, w31, w31
      94:	00008067          	jalr	x0,0(x1)

00000098 <_otbn_local_app_ecc_p256_p256_reduce>:
      98:	ff3a7afb          	bn.rshi        w21, w20, w19 >> 255
      9c:	01ca903b          	bn.mulqacc.z   w21.0, w28.0, 0
      a0:	03caa03b          	bn.mulqacc     w21.1, w28.0, 64
      a4:	49caabbb          	bn.mulqacc.so  w23.l, w21.0, w28.1, 64
      a8:	05ca803b          	bn.mulqacc     w21.2, w28.0, 0
      ac:	0bca803b          	bn.mulqacc     w21.1, w28.1, 0
      b0:	11ca803b          	bn.mulqacc     w21.0, w28.2, 0
      b4:	07caa03b          	bn.mulqacc     w21.3, w28.0, 64
      b8:	0dcaa03b          	bn.mulqacc     w21.2, w28.1, 64
      bc:	13caa03b          	bn.mulqacc     w21.1, w28.2, 64
      c0:	79caabbb          	bn.mulqacc.so  w23.u, w21.0, w28.3, 64
      c4:	0fca803b          	bn.mulqacc     w21.3, w28.1, 0
      c8:	15ca803b          	bn.mulqacc     w21.2, w28.2, 0
      cc:	1bca803b          	bn.mulqacc     w21.1, w28.3, 0
      d0:	17caa03b          	bn.mulqacc     w21.3, w28.2, 64
      d4:	5dcaac3b          	bn.mulqacc.so  w24.l, w21.2, w28.3, 64
      d8:	7fca8c3b          	bn.mulqacc.so  w24.u, w21.3, w28.3, 0
      dc:	01fa0a2b          	bn.add         w20, w20, w31
      e0:	ff4ffcfb          	bn.rshi        w25, w31, w20 >> 255
      e4:	015c0c2b          	bn.add         w24, w24, w21
      e8:	01fcacab          	bn.addc        w25, w25, w31
      ec:	016c0c2b          	bn.add         w24, w24, w22
      f0:	01fcacab          	bn.addc        w25, w25, w31
      f4:	018cfafb          	bn.rshi        w21, w25, w24 >> 1
      f8:	015e903b          	bn.mulqacc.z   w29.0, w21.0, 0
      fc:	035ea03b          	bn.mulqacc     w29.1, w21.0, 64
     100:	495eab3b          	bn.mulqacc.so  w22.l, w29.0, w21.1, 64
     104:	055e803b          	bn.mulqacc     w29.2, w21.0, 0
     108:	0b5e803b          	bn.mulqacc     w29.1, w21.1, 0
     10c:	115e803b          	bn.mulqacc     w29.0, w21.2, 0
     110:	075ea03b          	bn.mulqacc     w29.3, w21.0, 64
     114:	0d5ea03b          	bn.mulqacc     w29.2, w21.1, 64
     118:	135ea03b          	bn.mulqacc     w29.1, w21.2, 64
     11c:	795eab3b          	bn.mulqacc.so  w22.u, w29.0, w21.3, 64
     120:	0f5e803b          	bn.mulqacc     w29.3, w21.1, 0
     124:	155e803b          	bn.mulqacc     w29.2, w21.2, 0
     128:	1b5e803b          	bn.mulqacc     w29.1, w21.3, 0
     12c:	175ea03b          	bn.mulqacc     w29.3, w21.2, 64
     130:	5d5eabbb          	bn.mulqacc.so  w23.l, w29.2, w21.3, 64
     134:	7f5e8bbb          	bn.mulqacc.so  w23.u, w29.3, w21.3, 0
     138:	01fb8bab          	bn.add         w23, w23, w31
     13c:	01699b2b          	bn.sub         w22, w19, w22
     140:	017a3a2b          	bn.subb        w20, w20, w23
     144:	05fe8a8b          	bn.sel         w21, w29, w31, l
     148:	015b1aab          	bn.sub         w21, w22, w21
     14c:	01fad9ab          	bn.addm        w19, w21, w31
     150:	00008067          	jalr	x0,0(x1)

00000154 <_otbn_local_app_ecc_p256_mod_mul_256x256>:
     154:	019c103b          	bn.mulqacc.z   w24.0, w25.0, 0
     158:	039c203b          	bn.mulqacc     w24.1, w25.0, 64
     15c:	499c29bb          	bn.mulqacc.so  w19.l, w24.0, w25.1, 64
     160:	059c003b          	bn.mulqacc     w24.2, w25.0, 0
     164:	0b9c003b          	bn.mulqacc     w24.1, w25.1, 0
     168:	119c003b          	bn.mulqacc     w24.0, w25.2, 0
     16c:	079c203b          	bn.mulqacc     w24.3, w25.0, 64
     170:	0d9c203b          	bn.mulqacc     w24.2, w25.1, 64
     174:	139c203b          	bn.mulqacc     w24.1, w25.2, 64
     178:	799c29bb          	bn.mulqacc.so  w19.u, w24.0, w25.3, 64
     17c:	0f9c003b          	bn.mulqacc     w24.3, w25.1, 0
     180:	159c003b          	bn.mulqacc     w24.2, w25.2, 0
     184:	1b9c003b          	bn.mulqacc     w24.1, w25.3, 0
     188:	179c203b          	bn.mulqacc     w24.3, w25.2, 64
     18c:	5d9c2a3b          	bn.mulqacc.so  w20.l, w24.2, w25.3, 64
     190:	7f9c0a3b          	bn.mulqacc.so  w20.u, w24.3, w25.3, 0
     194:	03fe0b0b          	bn.sel         w22, w28, w31, m
     198:	f01ff06f          	jal	x0,98 <_otbn_local_app_ecc_p256_p256_reduce>

0000019c <_otbn_local_app_ecc_p256_mod_mul_320x128>:
     19c:	01ac103b          	bn.mulqacc.z   w24.0, w26.0, 0
     1a0:	09ac203b          	bn.mulqacc     w24.0, w26.1, 64
     1a4:	43ac29bb          	bn.mulqacc.so  w19.l, w24.1, w26.0, 64
     1a8:	0bac003b          	bn.mulqacc     w24.1, w26.1, 0
     1ac:	05ac003b          	bn.mulqacc     w24.2, w26.0, 0
     1b0:	0dac203b          	bn.mulqacc     w24.2, w26.1, 64
     1b4:	67ac29bb          	bn.mulqacc.so  w19.u, w24.3, w26.0, 64
     1b8:	0fac003b          	bn.mulqacc     w24.3, w26.1, 0
     1bc:	01ac803b          	bn.mulqacc     w25.0, w26.0, 0
     1c0:	29acaa3b          	bn.mulqacc.wo  w20, w25.0, w26.1, 64
     1c4:	03fe0b0b          	bn.sel         w22, w28, w31, m
     1c8:	ed1ff06f          	jal	x0,98 <_otbn_local_app_ecc_p256_p256_reduce>

000001cc <_otbn_local_app_ecc_p256_mul_modp>:
     1cc:	199c303b          	bn.mulqacc.z   w24.0, w25.3, 64
     1d0:	139c203b          	bn.mulqacc     w24.1, w25.2, 64
     1d4:	0d9c203b          	bn.mulqacc     w24.2, w25.1, 64
     1d8:	679c2a3b          	bn.mulqacc.so  w20.u, w24.3, w25.0, 64
     1dc:	1b9c003b          	bn.mulqacc     w24.1, w25.3, 0
     1e0:	159c003b          	bn.mulqacc     w24.2, w25.2, 0
     1e4:	0f9c003b          	bn.mulqacc     w24.3, w25.1, 0
     1e8:	1d9c203b          	bn.mulqacc     w24.2, w25.3, 64
     1ec:	179c203b          	bn.mulqacc     w24.3, w25.2, 64
     1f0:	3f9c49bb          	bn.mulqacc.wo  w19, w24.3, w25.3, 128
     1f4:	019c103b          	bn.mulqacc.z   w24.0, w25.0, 0
     1f8:	013e003b          	bn.mulqacc     w28.0, w19.0, 0
     1fc:	193e803b          	bn.mulqacc     w29.0, w19.3, 0
     200:	099c203b          	bn.mulqacc     w24.0, w25.1, 64
     204:	039c203b          	bn.mulqacc     w24.1, w25.0, 64
     208:	033e203b          	bn.mulqacc     w28.1, w19.0, 64
     20c:	5b3eaa3b          	bn.mulqacc.so  w20.l, w29.1, w19.3, 64
     210:	119c003b          	bn.mulqacc     w24.0, w25.2, 0
     214:	0b9c003b          	bn.mulqacc     w24.1, w25.1, 0
     218:	059c003b          	bn.mulqacc     w24.2, w25.0, 0
     21c:	053e003b          	bn.mulqacc     w28.2, w19.0, 0
     220:	1d3e803b          	bn.mulqacc     w29.2, w19.3, 0
     224:	073e203b          	bn.mulqacc     w28.3, w19.0, 64
     228:	3f3eaabb          	bn.mulqacc.wo  w21, w29.3, w19.3, 64
     22c:	815abb7b          	bn.rshi        w22, w21, w21 >> 128
     230:	01fa5a2b          	bn.addm        w20, w20, w31
     234:	01fb5aab          	bn.addm        w21, w22, w31
     238:	015a5aab          	bn.addm        w21, w20, w21
     23c:	21fb7c7b          	bn.rshi        w24, w22, w31 >> 33
     240:	498c1cab          	bn.sub         w25, w24, w24 >> 32
     244:	618c9cab          	bn.sub         w25, w25, w24 >> 128
     248:	019cdcab          	bn.addm        w25, w25, w25
     24c:	015cdcab          	bn.addm        w25, w25, w21
     250:	293e1a3b          	bn.mulqacc.wo.z w20, w28.0, w19.1, 0
     254:	313e1abb          	bn.mulqacc.wo.z w21, w28.0, w19.2, 0
     258:	214a8b2b          	bn.add         w22, w21, w20 << 128
     25c:	096b0b2b          	bn.add         w22, w22, w22 << 32
     260:	015a0bab          	bn.add         w23, w20, w21
     264:	115a0c2b          	bn.add         w24, w20, w21 << 64
     268:	115c0c2b          	bn.add         w24, w24, w21 << 64
     26c:	098c0c2b          	bn.add         w24, w24, w24 << 32
     270:	397b0a2b          	bn.add         w20, w22, w23 << 224
     274:	497faaab          	bn.addc        w21, w31, w23 >> 32
     278:	098a1a2b          	bn.sub         w20, w20, w24 << 32
     27c:	01fabaab          	bn.subb        w21, w21, w31
     280:	015a5b2b          	bn.addm        w22, w20, w21
     284:	21fafc7b          	bn.rshi        w24, w21, w31 >> 33
     288:	498c1bab          	bn.sub         w23, w24, w24 >> 32
     28c:	618b9bab          	bn.sub         w23, w23, w24 >> 128
     290:	017bdbab          	bn.addm        w23, w23, w23
     294:	016bdbab          	bn.addm        w23, w23, w22
     298:	417cd9ab          	bn.subm        w19, w25, w23
     29c:	00008067          	jalr	x0,0(x1)

000002a0 <_otbn_local_app_ecc_p256_setup_modp>:
     2a0:	01d00113          	addi	x2,x0,29
     2a4:	000001b7          	lui	x3,0x0
     2a8:	02018193          	addi	x3,x3,32 # 20 <_otbn_local_app_ecc_p256_p256_p>
     2ac:	0021c00b          	bn.lid         x2, 0(x3)
     2b0:	800ef00b          	bn.wsrw        mod, w29
     2b4:	01df9e2b          	bn.sub         w28, w31, w29
     2b8:	01d00113          	addi	x2,x0,29
     2bc:	000001b7          	lui	x3,0x0
     2c0:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_ecc_p256_p256_r448>
     2c4:	0021c00b          	bn.lid         x2, 0(x3)
     2c8:	00008067          	jalr	x0,0(x1)

000002cc <_otbn_local_app_ecc_p256_proj_add>:
     2cc:	0005ec0b          	bn.mov         w24, w11
     2d0:	00046c8b          	bn.mov         w25, w8
     2d4:	ef9ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     2d8:	0009e70b          	bn.mov         w14, w19
     2dc:	00066c0b          	bn.mov         w24, w12
     2e0:	0004ec8b          	bn.mov         w25, w9
     2e4:	ee9ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     2e8:	0009e78b          	bn.mov         w15, w19
     2ec:	0006ec0b          	bn.mov         w24, w13
     2f0:	00056c8b          	bn.mov         w25, w10
     2f4:	ed9ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     2f8:	0009e80b          	bn.mov         w16, w19
     2fc:	00c5d8ab          	bn.addm        w17, w11, w12
     300:	0094592b          	bn.addm        w18, w8, w9
     304:	0008ec0b          	bn.mov         w24, w17
     308:	00096c8b          	bn.mov         w25, w18
     30c:	ec1ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     310:	00f7592b          	bn.addm        w18, w14, w15
     314:	4129d8ab          	bn.subm        w17, w19, w18
     318:	00d6592b          	bn.addm        w18, w12, w13
     31c:	00a4d9ab          	bn.addm        w19, w9, w10
     320:	00096c0b          	bn.mov         w24, w18
     324:	0009ec8b          	bn.mov         w25, w19
     328:	ea5ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     32c:	0009e90b          	bn.mov         w18, w19
     330:	0107d9ab          	bn.addm        w19, w15, w16
     334:	4139592b          	bn.subm        w18, w18, w19
     338:	00d5d9ab          	bn.addm        w19, w11, w13
     33c:	00a4562b          	bn.addm        w12, w8, w10
     340:	0009ec0b          	bn.mov         w24, w19
     344:	00066c8b          	bn.mov         w25, w12
     348:	e85ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     34c:	0009e58b          	bn.mov         w11, w19
     350:	0107562b          	bn.addm        w12, w14, w16
     354:	40c5d62b          	bn.subm        w12, w11, w12
     358:	000dec0b          	bn.mov         w24, w27
     35c:	00086c8b          	bn.mov         w25, w16
     360:	e6dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     364:	413655ab          	bn.subm        w11, w12, w19
     368:	00b5d6ab          	bn.addm        w13, w11, w11
     36c:	00d5d5ab          	bn.addm        w11, w11, w13
     370:	40b7d6ab          	bn.subm        w13, w15, w11
     374:	00b7d5ab          	bn.addm        w11, w15, w11
     378:	000dec0b          	bn.mov         w24, w27
     37c:	00066c8b          	bn.mov         w25, w12
     380:	e4dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     384:	010857ab          	bn.addm        w15, w16, w16
     388:	0107d82b          	bn.addm        w16, w15, w16
     38c:	4109d62b          	bn.subm        w12, w19, w16
     390:	40e6562b          	bn.subm        w12, w12, w14
     394:	00c657ab          	bn.addm        w15, w12, w12
     398:	00c7d62b          	bn.addm        w12, w15, w12
     39c:	00e757ab          	bn.addm        w15, w14, w14
     3a0:	00e7d72b          	bn.addm        w14, w15, w14
     3a4:	4107572b          	bn.subm        w14, w14, w16
     3a8:	00096c0b          	bn.mov         w24, w18
     3ac:	00066c8b          	bn.mov         w25, w12
     3b0:	e1dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     3b4:	0009e78b          	bn.mov         w15, w19
     3b8:	00076c0b          	bn.mov         w24, w14
     3bc:	00066c8b          	bn.mov         w25, w12
     3c0:	e0dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     3c4:	0009e80b          	bn.mov         w16, w19
     3c8:	0005ec0b          	bn.mov         w24, w11
     3cc:	0006ec8b          	bn.mov         w25, w13
     3d0:	dfdff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     3d4:	0109d62b          	bn.addm        w12, w19, w16
     3d8:	0008ec0b          	bn.mov         w24, w17
     3dc:	0005ec8b          	bn.mov         w25, w11
     3e0:	dedff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     3e4:	40f9d5ab          	bn.subm        w11, w19, w15
     3e8:	00096c0b          	bn.mov         w24, w18
     3ec:	0006ec8b          	bn.mov         w25, w13
     3f0:	dddff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     3f4:	0009e68b          	bn.mov         w13, w19
     3f8:	0008ec0b          	bn.mov         w24, w17
     3fc:	00076c8b          	bn.mov         w25, w14
     400:	dcdff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     404:	0136d6ab          	bn.addm        w13, w13, w19
     408:	00008067          	jalr	x0,0(x1)

0000040c <_otbn_local_app_ecc_p256_proj_to_affine>:
     40c:	01f5552b          	bn.addm        w10, w10, w31
     410:	00056c0b          	bn.mov         w24, w10
     414:	00056c8b          	bn.mov         w25, w10
     418:	db5ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     41c:	0009ec0b          	bn.mov         w24, w19
     420:	00056c8b          	bn.mov         w25, w10
     424:	da9ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     428:	0009e60b          	bn.mov         w12, w19
     42c:	0009ec0b          	bn.mov         w24, w19
     430:	0009ec8b          	bn.mov         w25, w19
     434:	d99ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     438:	0009ec0b          	bn.mov         w24, w19
     43c:	00056c8b          	bn.mov         w25, w10
     440:	d8dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     444:	0009e68b          	bn.mov         w13, w19
     448:	0009ec0b          	bn.mov         w24, w19
     44c:	002011fb          	loopi          3, 3
     450:	0009ec8b          	bn.mov         w25, w19
     454:	d79ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     458:	0009ec0b          	bn.mov         w24, w19
     45c:	0006ec8b          	bn.mov         w25, w13
     460:	d6dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     464:	0009e70b          	bn.mov         w14, w19
     468:	0009ec0b          	bn.mov         w24, w19
     46c:	0020137b          	loopi          6, 3
     470:	0009ec8b          	bn.mov         w25, w19
     474:	d59ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     478:	0009ec0b          	bn.mov         w24, w19
     47c:	00076c8b          	bn.mov         w25, w14
     480:	d4dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     484:	0009e78b          	bn.mov         w15, w19
     488:	0009ec0b          	bn.mov         w24, w19
     48c:	002011fb          	loopi          3, 3
     490:	0009ec8b          	bn.mov         w25, w19
     494:	d39ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     498:	0009ec0b          	bn.mov         w24, w19
     49c:	0006ec8b          	bn.mov         w25, w13
     4a0:	d2dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     4a4:	0009e80b          	bn.mov         w16, w19
     4a8:	0009ec0b          	bn.mov         w24, w19
     4ac:	002017fb          	loopi          15, 3
     4b0:	0009ec8b          	bn.mov         w25, w19
     4b4:	d19ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     4b8:	0009ec0b          	bn.mov         w24, w19
     4bc:	00086c8b          	bn.mov         w25, w16
     4c0:	d0dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     4c4:	0009e88b          	bn.mov         w17, w19
     4c8:	0009ec0b          	bn.mov         w24, w19
     4cc:	0020117b          	loopi          2, 3
     4d0:	0009ec8b          	bn.mov         w25, w19
     4d4:	cf9ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     4d8:	0009ec0b          	bn.mov         w24, w19
     4dc:	00066c8b          	bn.mov         w25, w12
     4e0:	cedff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     4e4:	0009e90b          	bn.mov         w18, w19
     4e8:	0009ec0b          	bn.mov         w24, w19
     4ec:	0020907b          	loopi          32, 3
     4f0:	0009ec8b          	bn.mov         w25, w19
     4f4:	cd9ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     4f8:	0009ec0b          	bn.mov         w24, w19
     4fc:	00056c8b          	bn.mov         w25, w10
     500:	ccdff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     504:	0009ec0b          	bn.mov         w24, w19
     508:	0022107b          	loopi          128, 3
     50c:	0009ec8b          	bn.mov         w25, w19
     510:	cbdff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     514:	0009ec0b          	bn.mov         w24, w19
     518:	00096c8b          	bn.mov         w25, w18
     51c:	cb1ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     520:	0009ec0b          	bn.mov         w24, w19
     524:	0020907b          	loopi          32, 3
     528:	0009ec8b          	bn.mov         w25, w19
     52c:	ca1ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     530:	0009ec0b          	bn.mov         w24, w19
     534:	00096c8b          	bn.mov         w25, w18
     538:	c95ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     53c:	0009ec0b          	bn.mov         w24, w19
     540:	00201f7b          	loopi          30, 3
     544:	0009ec8b          	bn.mov         w25, w19
     548:	c85ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     54c:	0009ec0b          	bn.mov         w24, w19
     550:	0008ec8b          	bn.mov         w25, w17
     554:	c79ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     558:	0009ec0b          	bn.mov         w24, w19
     55c:	0020117b          	loopi          2, 3
     560:	0009ec8b          	bn.mov         w25, w19
     564:	c69ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     568:	0009ec0b          	bn.mov         w24, w19
     56c:	00056c8b          	bn.mov         w25, w10
     570:	c5dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     574:	0009e70b          	bn.mov         w14, w19
     578:	00046c0b          	bn.mov         w24, w8
     57c:	00076c8b          	bn.mov         w25, w14
     580:	c4dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     584:	0009e58b          	bn.mov         w11, w19
     588:	0004ec0b          	bn.mov         w24, w9
     58c:	00076c8b          	bn.mov         w25, w14
     590:	c3dff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     594:	0009e60b          	bn.mov         w12, w19
     598:	00008067          	jalr	x0,0(x1)

0000059c <_otbn_local_app_ecc_p256_mod_inv>:
     59c:	0000710b          	bn.wsrr        w2, mod
     5a0:	4021412b          	bn.subi        w2, w2, 2
     5a4:	001fc0ab          	bn.addi        w1, w31, 1
     5a8:	00d4107b          	loopi          256, 14
     5ac:	0000ec0b          	bn.mov         w24, w1
     5b0:	0000ec8b          	bn.mov         w25, w1
     5b4:	ba1ff0ef          	jal	x1,154 <_otbn_local_app_ecc_p256_mod_mul_256x256>
     5b8:	0009e18b          	bn.mov         w3, w19
     5bc:	0021012b          	bn.add         w2, w2, w2
     5c0:	0030808b          	bn.sel         w1, w1, w3, c
     5c4:	7c002173          	csrrs	x2,0x7c0,x0
     5c8:	00117113          	andi	x2,x2,1
     5cc:	00010a63          	beq	x2,x0,5e0 <_otbn_local_app_ecc_p256_nomul>
     5d0:	0001ec0b          	bn.mov         w24, w3
     5d4:	00006c8b          	bn.mov         w25, w0
     5d8:	b7dff0ef          	jal	x1,154 <_otbn_local_app_ecc_p256_mod_mul_256x256>
     5dc:	0009e08b          	bn.mov         w1, w19

000005e0 <_otbn_local_app_ecc_p256_nomul>:
     5e0:	00000013          	addi	x0,x0,0
     5e4:	00008067          	jalr	x0,0(x1)

000005e8 <_otbn_local_app_ecc_p256_fetch_proj_randomize>:
     5e8:	001fc82b          	bn.addi        w16, w31, 1
     5ec:	00aac00b          	bn.lid         x10, 0(x21)
     5f0:	00086c8b          	bn.mov         w25, w16
     5f4:	bd9ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     5f8:	0009e70b          	bn.mov         w14, w19
     5fc:	00ab400b          	bn.lid         x10, 0(x22)
     600:	00086c8b          	bn.mov         w25, w16
     604:	bc9ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     608:	0009e78b          	bn.mov         w15, w19
     60c:	00008067          	jalr	x0,0(x1)

00000610 <_otbn_local_app_ecc_p256_proj_double>:
     610:	0004658b          	bn.mov         w11, w8
     614:	0004e60b          	bn.mov         w12, w9
     618:	0005668b          	bn.mov         w13, w10
     61c:	cb1ff06f          	jal	x0,2cc <_otbn_local_app_ecc_p256_proj_add>

00000620 <_otbn_local_app_ecc_p256_scalar_mult_int>:
     620:	c81ff0ef          	jal	x1,2a0 <_otbn_local_app_ecc_p256_setup_modp>
     624:	01b00113          	addi	x2,x0,27
     628:	000001b7          	lui	x3,0x0
     62c:	00018193          	addi	x3,x3,0 # 0 <_otbn_local_app_ecc_p256__imem_start>
     630:	0021c00b          	bn.lid         x2, 0(x3)
     634:	01800513          	addi	x10,x0,24
     638:	fb1ff0ef          	jal	x1,5e8 <_otbn_local_app_ecc_p256_fetch_proj_randomize>
     63c:	0007640b          	bn.mov         w8, w14
     640:	0007e48b          	bn.mov         w9, w15
     644:	0008650b          	bn.mov         w10, w16
     648:	fc9ff0ef          	jal	x1,610 <_otbn_local_app_ecc_p256_proj_double>
     64c:	0005e20b          	bn.mov         w4, w11
     650:	0006628b          	bn.mov         w5, w12
     654:	0006e30b          	bn.mov         w6, w13
     658:	000fe40b          	bn.mov         w8, w31
     65c:	001fc4ab          	bn.addi        w9, w31, 1
     660:	000fe50b          	bn.mov         w10, w31
     664:	4000b0fb          	bn.rshi        w1, w1, w0 >> 64
     668:	41f0307b          	bn.rshi        w0, w0, w31 >> 64
     66c:	4021b1fb          	bn.rshi        w3, w3, w2 >> 64
     670:	41f1317b          	bn.rshi        w2, w2, w31 >> 64
     674:	0215107b          	loopi          320, 34
     678:	f99ff0ef          	jal	x1,610 <_otbn_local_app_ecc_p256_proj_double>
     67c:	f6dff0ef          	jal	x1,5e8 <_otbn_local_app_ecc_p256_fetch_proj_randomize>
     680:	0030ea7b          	bn.xor         w20, w1, w3
     684:	0247040b          	bn.sel         w8, w14, w4, m
     688:	0257848b          	bn.sel         w9, w15, w5, m
     68c:	0268050b          	bn.sel         w10, w16, w6, m
     690:	0005e38b          	bn.mov         w7, w11
     694:	00066d0b          	bn.mov         w26, w12
     698:	0006ef0b          	bn.mov         w30, w13
     69c:	c31ff0ef          	jal	x1,2cc <_otbn_local_app_ecc_p256_proj_add>
     6a0:	0030ca7b          	bn.or          w20, w1, w3
     6a4:	0275840b          	bn.sel         w8, w11, w7, m
     6a8:	03a6048b          	bn.sel         w9, w12, w26, m
     6ac:	03e6850b          	bn.sel         w10, w13, w30, m
     6b0:	fe00f0fb          	bn.rshi        w1, w1, w0 >> 255
     6b4:	fff0707b          	bn.rshi        w0, w0, w31 >> 255
     6b8:	fe21f1fb          	bn.rshi        w3, w3, w2 >> 255
     6bc:	fff1717b          	bn.rshi        w2, w2, w31 >> 255
     6c0:	000fe58b          	bn.mov         w11, w31
     6c4:	000fe60b          	bn.mov         w12, w31
     6c8:	000fe68b          	bn.mov         w13, w31
     6cc:	001fc3ab          	bn.addi        w7, w31, 1
     6d0:	00026c0b          	bn.mov         w24, w4
     6d4:	0003ec8b          	bn.mov         w25, w7
     6d8:	af5ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     6dc:	0009e20b          	bn.mov         w4, w19
     6e0:	0002ec0b          	bn.mov         w24, w5
     6e4:	0003ec8b          	bn.mov         w25, w7
     6e8:	ae5ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     6ec:	0009e28b          	bn.mov         w5, w19
     6f0:	00036c0b          	bn.mov         w24, w6
     6f4:	0003ec8b          	bn.mov         w25, w7
     6f8:	ad5ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     6fc:	0009e30b          	bn.mov         w6, w19
     700:	01f5100b          	bn.cmp         w10, w31
     704:	975ff06f          	jal	x0,78 <_otbn_local_app_ecc_p256_trigger_fault_if_fg0_z>

00000708 <_otbn_local_app_ecc_p256_p256_base_mult>:
     708:	01ffeffb          	bn.xor         w31, w31, w31
     70c:	00000837          	lui	x16,0x0
     710:	1c080813          	addi	x16,x16,448 # 1c0 <_otbn_remote_app_ecc_p256_d0>
     714:	00000113          	addi	x2,x0,0
     718:	0028410b          	bn.lid         x2, 0(x16++)
     71c:	00100113          	addi	x2,x0,1
     720:	0028400b          	bn.lid         x2, 0(x16)
     724:	00000837          	lui	x16,0x0
     728:	20080813          	addi	x16,x16,512 # 200 <_otbn_remote_app_ecc_p256_d1>
     72c:	00200113          	addi	x2,x0,2
     730:	0028410b          	bn.lid         x2, 0(x16++)
     734:	00300113          	addi	x2,x0,3
     738:	0028400b          	bn.lid         x2, 0(x16)
     73c:	00000ab7          	lui	x21,0x0
     740:	0a0a8a93          	addi	x21,x21,160 # a0 <_otbn_local_app_ecc_p256_p256_gx>
     744:	00000b37          	lui	x22,0x0
     748:	0c0b0b13          	addi	x22,x22,192 # c0 <_otbn_local_app_ecc_p256_p256_gy>
     74c:	ed5ff0ef          	jal	x1,620 <_otbn_local_app_ecc_p256_scalar_mult_int>
     750:	cbdff0ef          	jal	x1,40c <_otbn_local_app_ecc_p256_proj_to_affine>
     754:	00b00113          	addi	x2,x0,11
     758:	00000ab7          	lui	x21,0x0
     75c:	180a8a93          	addi	x21,x21,384 # 180 <_otbn_remote_app_ecc_p256_x>
     760:	002ad08b          	bn.sid         x2++, 0(x21)
     764:	00000b37          	lui	x22,0x0
     768:	1a0b0b13          	addi	x22,x22,416 # 1a0 <_otbn_remote_app_ecc_p256_y>
     76c:	002b500b          	bn.sid         x2, 0(x22)
     770:	00008067          	jalr	x0,0(x1)

00000774 <_otbn_local_app_ecc_p256_p256_random_scalar>:
     774:	01ffeffb          	bn.xor         w31, w31, w31
     778:	01d00113          	addi	x2,x0,29
     77c:	000001b7          	lui	x3,0x0
     780:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_ecc_p256_p256_n>
     784:	0021c00b          	bn.lid         x2, 0(x3)
     788:	800ef00b          	bn.wsrw        mod, w29
     78c:	01c00113          	addi	x2,x0,28
     790:	000001b7          	lui	x3,0x0
     794:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_ecc_p256_p256_u_n>
     798:	0021c00b          	bn.lid         x2, 0(x3)

0000079c <_otbn_local_app_ecc_p256_random_scalar_retry>:
     79c:	001fc72b          	bn.addi        w14, w31, 1
     7a0:	00f00113          	addi	x2,x0,15
     7a4:	000001b7          	lui	x3,0x0
     7a8:	0e018193          	addi	x3,x3,224 # e0 <_otbn_local_app_ecc_p256__dmem_bss_offset>
     7ac:	0021c00b          	bn.lid         x2, 0(x3)
     7b0:	0007c7ab          	bn.addi        w15, w15, 0
     7b4:	0021d00b          	bn.sid         x2, 0(x3)
     7b8:	0108687b          	bn.xor         w16, w16, w16
     7bc:	0007ec0b          	bn.mov         w24, w15
     7c0:	00086c8b          	bn.mov         w25, w16
     7c4:	00076d0b          	bn.mov         w26, w14
     7c8:	9d5ff0ef          	jal	x1,19c <_otbn_local_app_ecc_p256_mod_mul_320x128>
     7cc:	0009e60b          	bn.mov         w12, w19
     7d0:	0118e8fb          	bn.xor         w17, w17, w17
     7d4:	0129697b          	bn.xor         w18, w18, w18
     7d8:	000fe68b          	bn.mov         w13, w31
     7dc:	00d6562b          	bn.addm        w12, w12, w13
     7e0:	01f6100b          	bn.cmp         w12, w31
     7e4:	895ff06f          	jal	x0,78 <_otbn_local_app_ecc_p256_trigger_fault_if_fg0_z>
     7e8:	00008067          	jalr	x0,0(x1)

000007ec <_otbn_local_app_ecc_p256_p256_generate_random_key>:
     7ec:	01ffeffb          	bn.xor         w31, w31, w31
     7f0:	f85ff0ef          	jal	x1,774 <_otbn_local_app_ecc_p256_p256_random_scalar>
     7f4:	00000a37          	lui	x20,0x0
     7f8:	1c0a0a13          	addi	x20,x20,448 # 1c0 <_otbn_remote_app_ecc_p256_d0>
     7fc:	00f00113          	addi	x2,x0,15
     800:	002a510b          	bn.sid         x2, 0(x20++)
     804:	01000113          	addi	x2,x0,16
     808:	002a500b          	bn.sid         x2, 0(x20)
     80c:	00000a37          	lui	x20,0x0
     810:	200a0a13          	addi	x20,x20,512 # 200 <_otbn_remote_app_ecc_p256_d1>
     814:	01100113          	addi	x2,x0,17
     818:	002a510b          	bn.sid         x2, 0(x20++)
     81c:	01200113          	addi	x2,x0,18
     820:	002a500b          	bn.sid         x2, 0(x20)
     824:	00008067          	jalr	x0,0(x1)

00000828 <_otbn_local_app_ecc_p256_p256_generate_k>:
     828:	01ffeffb          	bn.xor         w31, w31, w31
     82c:	f49ff0ef          	jal	x1,774 <_otbn_local_app_ecc_p256_p256_random_scalar>
     830:	00001a37          	lui	x20,0x1
     834:	c00a0a13          	addi	x20,x20,-1024 # c00 <_otbn_local_app_ecc_p256_p256_sign+0x4>
     838:	00f00113          	addi	x2,x0,15
     83c:	002a510b          	bn.sid         x2, 0(x20++)
     840:	01000113          	addi	x2,x0,16
     844:	002a500b          	bn.sid         x2, 0(x20)
     848:	00001a37          	lui	x20,0x1
     84c:	c40a0a13          	addi	x20,x20,-960 # c40 <_otbn_local_app_ecc_p256_p256_sign+0x44>
     850:	01100113          	addi	x2,x0,17
     854:	002a510b          	bn.sid         x2, 0(x20++)
     858:	01200113          	addi	x2,x0,18
     85c:	002a500b          	bn.sid         x2, 0(x20)
     860:	00008067          	jalr	x0,0(x1)

00000864 <_otbn_local_app_ecc_p256_boolean_to_arithmetic>:
     864:	41fabafb          	bn.rshi        w21, w21, w31 >> 64
     868:	c15fbafb          	bn.rshi        w21, w31, w21 >> 192
     86c:	c1ffbffb          	bn.rshi        w31, w31, w31 >> 192
     870:	41f5b5fb          	bn.rshi        w11, w11, w31 >> 64
     874:	c0bfb5fb          	bn.rshi        w11, w31, w11 >> 192
     878:	001fc0ab          	bn.addi        w1, w31, 1
     87c:	001fc12b          	bn.addi        w2, w31, 1
     880:	be2ff17b          	bn.rshi        w2, w31, w2 >> 191
     884:	001a61fb          	bn.xor         w3, w20, w1
     888:	002ae27b          	bn.xor         w4, w21, w2
     88c:	001191ab          	bn.sub         w3, w3, w1
     890:	0022322b          	bn.subb        w4, w4, w2
     894:	01ff9fab          	bn.sub         w31, w31, w31
     898:	41f2727b          	bn.rshi        w4, w4, w31 >> 65
     89c:	be4ff27b          	bn.rshi        w4, w31, w4 >> 191
     8a0:	0141e1fb          	bn.xor         w3, w3, w20
     8a4:	0152627b          	bn.xor         w4, w4, w21
     8a8:	00a0e0fb          	bn.xor         w1, w1, w10
     8ac:	00b1617b          	bn.xor         w2, w2, w11
     8b0:	001a6a7b          	bn.xor         w20, w20, w1
     8b4:	002aeafb          	bn.xor         w21, w21, w2
     8b8:	001a1a2b          	bn.sub         w20, w20, w1
     8bc:	002abaab          	bn.subb        w21, w21, w2
     8c0:	01ff9fab          	bn.sub         w31, w31, w31
     8c4:	41fafafb          	bn.rshi        w21, w21, w31 >> 65
     8c8:	bf5ffafb          	bn.rshi        w21, w31, w21 >> 191
     8cc:	000fce2b          	bn.addi        w28, w31, 0
     8d0:	000fceab          	bn.addi        w29, w31, 0
     8d4:	014e6a7b          	bn.xor         w20, w28, w20
     8d8:	015eeafb          	bn.xor         w21, w29, w21
     8dc:	003a6a7b          	bn.xor         w20, w20, w3
     8e0:	004aeafb          	bn.xor         w21, w21, w4
     8e4:	014e6a7b          	bn.xor         w20, w28, w20
     8e8:	015eeafb          	bn.xor         w21, w29, w21
     8ec:	00008067          	jalr	x0,0(x1)

000008f0 <_otbn_local_app_ecc_p256_p256_key_from_seed>:
     8f0:	f75ff0ef          	jal	x1,864 <_otbn_local_app_ecc_p256_boolean_to_arithmetic>
     8f4:	01d00113          	addi	x2,x0,29
     8f8:	000001b7          	lui	x3,0x0
     8fc:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_ecc_p256_p256_n>
     900:	0021c00b          	bn.lid         x2, 0(x3)
     904:	c1febe7b          	bn.rshi        w28, w29, w31 >> 192
     908:	c1dfbefb          	bn.rshi        w29, w31, w29 >> 192
     90c:	01c51c2b          	bn.sub         w24, w10, w28
     910:	01d5bcab          	bn.subb        w25, w11, w29
     914:	0185050b          	bn.sel         w10, w10, w24, c
     918:	0195858b          	bn.sel         w11, w11, w25, c
     91c:	415fbcfb          	bn.rshi        w25, w31, w21 >> 64
     920:	c1fcbcfb          	bn.rshi        w25, w25, w31 >> 192
     924:	019aeafb          	bn.xor         w21, w21, w25
     928:	01ca1d2b          	bn.sub         w26, w20, w28
     92c:	01dabdab          	bn.subb        w27, w21, w29
     930:	01aa0a0b          	bn.sel         w20, w20, w26, c
     934:	01ba8a8b          	bn.sel         w21, w21, w27, c
     938:	01cf9d2b          	bn.sub         w26, w31, w28
     93c:	01dcbdab          	bn.subb        w27, w25, w29
     940:	01af8c0b          	bn.sel         w24, w31, w26, c
     944:	01bc8c8b          	bn.sel         w25, w25, w27, c
     948:	01ca0a2b          	bn.add         w20, w20, w28
     94c:	01daaaab          	bn.addc        w21, w21, w29
     950:	018a1a2b          	bn.sub         w20, w20, w24
     954:	019abaab          	bn.subb        w21, w21, w25
     958:	01ca1d2b          	bn.sub         w26, w20, w28
     95c:	01dabdab          	bn.subb        w27, w21, w29
     960:	01aa0a0b          	bn.sel         w20, w20, w26, c
     964:	01ba8a8b          	bn.sel         w21, w21, w27, c
     968:	00008067          	jalr	x0,0(x1)

0000096c <_otbn_local_app_ecc_p256_p256_isoncurve>:
     96c:	935ff0ef          	jal	x1,2a0 <_otbn_local_app_ecc_p256_setup_modp>
     970:	01b00113          	addi	x2,x0,27
     974:	000001b7          	lui	x3,0x0
     978:	00018193          	addi	x3,x3,0 # 0 <_otbn_local_app_ecc_p256__imem_start>
     97c:	0021c00b          	bn.lid         x2, 0(x3)
     980:	000001b7          	lui	x3,0x0
     984:	18018193          	addi	x3,x3,384 # 180 <_otbn_remote_app_ecc_p256_x>
     988:	01a00113          	addi	x2,x0,26
     98c:	0021c00b          	bn.lid         x2, 0(x3)
     990:	000d6c8b          	bn.mov         w25, w26
     994:	000d6c0b          	bn.mov         w24, w26
     998:	835ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     99c:	0009ec8b          	bn.mov         w25, w19
     9a0:	000d6c0b          	bn.mov         w24, w26
     9a4:	829ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     9a8:	41a9d9ab          	bn.subm        w19, w19, w26
     9ac:	41a9d9ab          	bn.subm        w19, w19, w26
     9b0:	41a9d9ab          	bn.subm        w19, w19, w26
     9b4:	01b9d92b          	bn.addm        w18, w19, w27
     9b8:	000001b7          	lui	x3,0x0
     9bc:	1a018193          	addi	x3,x3,416 # 1a0 <_otbn_remote_app_ecc_p256_y>
     9c0:	01800113          	addi	x2,x0,24
     9c4:	0021c00b          	bn.lid         x2, 0(x3)
     9c8:	000c6c8b          	bn.mov         w25, w24
     9cc:	801ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     9d0:	00008067          	jalr	x0,0(x1)

000009d4 <_otbn_local_app_ecc_p256_p256_check_public_key>:
     9d4:	01ffeffb          	bn.xor         w31, w31, w31
     9d8:	01d00113          	addi	x2,x0,29
     9dc:	000001b7          	lui	x3,0x0
     9e0:	02018193          	addi	x3,x3,32 # 20 <_otbn_local_app_ecc_p256_p256_p>
     9e4:	0021c00b          	bn.lid         x2, 0(x3)
     9e8:	00200113          	addi	x2,x0,2
     9ec:	000001b7          	lui	x3,0x0
     9f0:	18018193          	addi	x3,x3,384 # 180 <_otbn_remote_app_ecc_p256_x>
     9f4:	0021c00b          	bn.lid         x2, 0(x3)
     9f8:	01d1100b          	bn.cmp         w2, w29
     9fc:	7c002173          	csrrs	x2,0x7c0,x0
     a00:	00117113          	andi	x2,x2,1
     a04:	00011663          	bne	x2,x0,a10 <_otbn_local_app_ecc_p256__x_valid>
     a08:	0580006f          	jal	x0,a60 <_otbn_local_app_ecc_p256_p256_invalid_input>
     a0c:	c0001073          	unimp

00000a10 <_otbn_local_app_ecc_p256__x_valid>:
     a10:	00200113          	addi	x2,x0,2
     a14:	000001b7          	lui	x3,0x0
     a18:	1a018193          	addi	x3,x3,416 # 1a0 <_otbn_remote_app_ecc_p256_y>
     a1c:	0021c00b          	bn.lid         x2, 0(x3)
     a20:	01d1100b          	bn.cmp         w2, w29
     a24:	7c002173          	csrrs	x2,0x7c0,x0
     a28:	00117113          	andi	x2,x2,1
     a2c:	00011663          	bne	x2,x0,a38 <_otbn_local_app_ecc_p256__y_valid>
     a30:	0300006f          	jal	x0,a60 <_otbn_local_app_ecc_p256_p256_invalid_input>
     a34:	c0001073          	unimp

00000a38 <_otbn_local_app_ecc_p256__y_valid>:
     a38:	f35ff0ef          	jal	x1,96c <_otbn_local_app_ecc_p256_p256_isoncurve>
     a3c:	0139100b          	bn.cmp         w18, w19
     a40:	7c002173          	csrrs	x2,0x7c0,x0
     a44:	00817113          	andi	x2,x2,8
     a48:	00011a63          	bne	x2,x0,a5c <_otbn_local_app_ecc_p256__xy_on_curve>
     a4c:	0140006f          	jal	x0,a60 <_otbn_local_app_ecc_p256_p256_invalid_input>
     a50:	c0001073          	unimp
     a54:	c0001073          	unimp
     a58:	c0001073          	unimp

00000a5c <_otbn_local_app_ecc_p256__xy_on_curve>:
     a5c:	00008067          	jalr	x0,0(x1)

00000a60 <_otbn_local_app_ecc_p256_p256_invalid_input>:
     a60:	00000137          	lui	x2,0x0
     a64:	10410113          	addi	x2,x2,260 # 104 <_otbn_remote_app_ecc_p256_ok>
     a68:	1d400193          	addi	x3,x0,468
     a6c:	00312023          	sw	x3,0(x2)
     a70:	00000073          	ecall

00000a74 <_otbn_local_app_ecc_p256_p256_shared_key>:
     a74:	01ffeffb          	bn.xor         w31, w31, w31
     a78:	00000837          	lui	x16,0x0
     a7c:	1c080813          	addi	x16,x16,448 # 1c0 <_otbn_remote_app_ecc_p256_d0>
     a80:	00000113          	addi	x2,x0,0
     a84:	0028410b          	bn.lid         x2, 0(x16++)
     a88:	00100113          	addi	x2,x0,1
     a8c:	0028400b          	bn.lid         x2, 0(x16)
     a90:	00000837          	lui	x16,0x0
     a94:	20080813          	addi	x16,x16,512 # 200 <_otbn_remote_app_ecc_p256_d1>
     a98:	00200113          	addi	x2,x0,2
     a9c:	0028410b          	bn.lid         x2, 0(x16++)
     aa0:	00300113          	addi	x2,x0,3
     aa4:	0028400b          	bn.lid         x2, 0(x16)
     aa8:	00000ab7          	lui	x21,0x0
     aac:	180a8a93          	addi	x21,x21,384 # 180 <_otbn_remote_app_ecc_p256_x>
     ab0:	00000b37          	lui	x22,0x0
     ab4:	1a0b0b13          	addi	x22,x22,416 # 1a0 <_otbn_remote_app_ecc_p256_y>
     ab8:	b69ff0ef          	jal	x1,620 <_otbn_local_app_ecc_p256_scalar_mult_int>
     abc:	001fc12b          	bn.addi        w2, w31, 1
     ac0:	4024542b          	bn.subm        w8, w8, w2
     ac4:	949ff0ef          	jal	x1,40c <_otbn_local_app_ecc_p256_proj_to_affine>
     ac8:	00b00113          	addi	x2,x0,11
     acc:	002ad00b          	bn.sid         x2, 0(x21)
     ad0:	00076c8b          	bn.mov         w25, w14
     ad4:	00016c0b          	bn.mov         w24, w2
     ad8:	ef4ff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     adc:	01300113          	addi	x2,x0,19
     ae0:	002b500b          	bn.sid         x2, 0(x22)
     ae4:	018000ef          	jal	x1,afc <_otbn_local_app_ecc_p256_arithmetic_to_boolean_mod>
     ae8:	01400193          	addi	x3,x0,20
     aec:	00000237          	lui	x4,0x0
     af0:	18020213          	addi	x4,x4,384 # 180 <_otbn_remote_app_ecc_p256_x>
     af4:	0032500b          	bn.sid         x3, 0(x4)
     af8:	00008067          	jalr	x0,0(x1)

00000afc <_otbn_local_app_ecc_p256_arithmetic_to_boolean_mod>:
     afc:	0009ec0b          	bn.mov         w24, w19
     b00:	0005ec8b          	bn.mov         w25, w11
     b04:	0009e90b          	bn.mov         w18, w19
     b08:	000fe98b          	bn.mov         w19, w31
     b0c:	000fe60b          	bn.mov         w12, w31
     b10:	040000ef          	jal	x1,b50 <_otbn_local_app_ecc_p256_arithmetic_to_boolean>
     b14:	000a6d0b          	bn.mov         w26, w20
     b18:	000aed8b          	bn.mov         w27, w21
     b1c:	000c690b          	bn.mov         w18, w24
     b20:	000fe98b          	bn.mov         w19, w31
     b24:	000ce58b          	bn.mov         w11, w25
     b28:	000fe60b          	bn.mov         w12, w31
     b2c:	00007e8b          	bn.wsrr        w29, mod
     b30:	0026462b          	bn.addi        w12, w12, 2
     b34:	01d595ab          	bn.sub         w11, w11, w29
     b38:	01f6362b          	bn.subb        w12, w12, w31
     b3c:	014000ef          	jal	x1,b50 <_otbn_local_app_ecc_p256_arithmetic_to_boolean>
     b40:	000c698b          	bn.mov         w19, w24
     b44:	01fa900b          	bn.cmp         w21, w31
     b48:	07aa0a0b          	bn.sel         w20, w20, w26, z
     b4c:	00008067          	jalr	x0,0(x1)

00000b50 <_otbn_local_app_ecc_p256_arithmetic_to_boolean>:
     b50:	01f9f9fb          	bn.rshi        w19, w19, w31 >> 1
     b54:	ff3ff9fb          	bn.rshi        w19, w31, w19 >> 255
     b58:	01f6767b          	bn.rshi        w12, w12, w31 >> 1
     b5c:	fecff67b          	bn.rshi        w12, w31, w12 >> 255
     b60:	001fc0ab          	bn.addi        w1, w31, 1
     b64:	001fc12b          	bn.addi        w2, w31, 1
     b68:	fe2ff17b          	bn.rshi        w2, w31, w2 >> 255
     b6c:	001081ab          	bn.add         w3, w1, w1
     b70:	0021222b          	bn.addc        w4, w2, w2
     b74:	01f2727b          	bn.rshi        w4, w4, w31 >> 1
     b78:	fe4ff27b          	bn.rshi        w4, w31, w4 >> 255
     b7c:	0120ea7b          	bn.xor         w20, w1, w18
     b80:	01316afb          	bn.xor         w21, w2, w19
     b84:	0140a2fb          	bn.and         w5, w1, w20
     b88:	0151237b          	bn.and         w6, w2, w21
     b8c:	00b1ea7b          	bn.xor         w20, w3, w11
     b90:	00c26afb          	bn.xor         w21, w4, w12
     b94:	0140e0fb          	bn.xor         w1, w1, w20
     b98:	0151617b          	bn.xor         w2, w2, w21
     b9c:	0120a0fb          	bn.and         w1, w1, w18
     ba0:	0131217b          	bn.and         w2, w2, w19
     ba4:	0012e2fb          	bn.xor         w5, w5, w1
     ba8:	0023637b          	bn.xor         w6, w6, w2
     bac:	00b1a0fb          	bn.and         w1, w3, w11
     bb0:	00c2217b          	bn.and         w2, w4, w12
     bb4:	0012e2fb          	bn.xor         w5, w5, w1
     bb8:	0023637b          	bn.xor         w6, w6, w2
     bbc:	00b4107b          	loopi          256, 12
     bc0:	0121a0fb          	bn.and         w1, w3, w18
     bc4:	0132217b          	bn.and         w2, w4, w19
     bc8:	0050e0fb          	bn.xor         w1, w1, w5
     bcc:	0061617b          	bn.xor         w2, w2, w6
     bd0:	00b1a1fb          	bn.and         w3, w3, w11
     bd4:	00c2227b          	bn.and         w4, w4, w12
     bd8:	0030e0fb          	bn.xor         w1, w1, w3
     bdc:	0041617b          	bn.xor         w2, w2, w4
     be0:	001081ab          	bn.add         w3, w1, w1
     be4:	0021222b          	bn.addc        w4, w2, w2
     be8:	01f2727b          	bn.rshi        w4, w4, w31 >> 1
     bec:	fe4ff27b          	bn.rshi        w4, w31, w4 >> 255
     bf0:	003a6a7b          	bn.xor         w20, w20, w3
     bf4:	004aeafb          	bn.xor         w21, w21, w4
     bf8:	00008067          	jalr	x0,0(x1)

00000bfc <_otbn_local_app_ecc_p256_p256_sign>:
     bfc:	01ffeffb          	bn.xor         w31, w31, w31
     c00:	00001837          	lui	x16,0x1
     c04:	c0080813          	addi	x16,x16,-1024 # c00 <_otbn_local_app_ecc_p256_p256_sign+0x4>
     c08:	00000113          	addi	x2,x0,0
     c0c:	0028410b          	bn.lid         x2, 0(x16++)
     c10:	00100113          	addi	x2,x0,1
     c14:	0028400b          	bn.lid         x2, 0(x16)
     c18:	00001837          	lui	x16,0x1
     c1c:	c4080813          	addi	x16,x16,-960 # c40 <_otbn_local_app_ecc_p256_p256_sign+0x44>
     c20:	00200113          	addi	x2,x0,2
     c24:	0028410b          	bn.lid         x2, 0(x16++)
     c28:	00300113          	addi	x2,x0,3
     c2c:	0028400b          	bn.lid         x2, 0(x16)
     c30:	01d00113          	addi	x2,x0,29
     c34:	000001b7          	lui	x3,0x0
     c38:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_ecc_p256_p256_n>
     c3c:	0021c00b          	bn.lid         x2, 0(x3)
     c40:	800ef00b          	bn.wsrw        mod, w29
     c44:	01c00113          	addi	x2,x0,28
     c48:	000001b7          	lui	x3,0x0
     c4c:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_ecc_p256_p256_u_n>
     c50:	0021c00b          	bn.lid         x2, 0(x3)
     c54:	00000ab7          	lui	x21,0x0
     c58:	0a0a8a93          	addi	x21,x21,160 # a0 <_otbn_local_app_ecc_p256_p256_gx>
     c5c:	00000b37          	lui	x22,0x0
     c60:	0c0b0b13          	addi	x22,x22,192 # c0 <_otbn_local_app_ecc_p256_p256_gy>
     c64:	9bdff0ef          	jal	x1,620 <_otbn_local_app_ecc_p256_scalar_mult_int>
     c68:	fa4ff0ef          	jal	x1,40c <_otbn_local_app_ecc_p256_proj_to_affine>
     c6c:	01d00113          	addi	x2,x0,29
     c70:	000001b7          	lui	x3,0x0
     c74:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_ecc_p256_p256_n>
     c78:	0021c00b          	bn.lid         x2, 0(x3)
     c7c:	800ef00b          	bn.wsrw        mod, w29
     c80:	01c00113          	addi	x2,x0,28
     c84:	000001b7          	lui	x3,0x0
     c88:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_ecc_p256_p256_u_n>
     c8c:	0021c00b          	bn.lid         x2, 0(x3)
     c90:	00001837          	lui	x16,0x1
     c94:	c0080813          	addi	x16,x16,-1024 # c00 <_otbn_local_app_ecc_p256_p256_sign+0x4>
     c98:	00000113          	addi	x2,x0,0
     c9c:	0028410b          	bn.lid         x2, 0(x16++)
     ca0:	00100113          	addi	x2,x0,1
     ca4:	0028400b          	bn.lid         x2, 0(x16)
     ca8:	00001837          	lui	x16,0x1
     cac:	c4080813          	addi	x16,x16,-960 # c40 <_otbn_local_app_ecc_p256_p256_sign+0x44>
     cb0:	00200113          	addi	x2,x0,2
     cb4:	0028410b          	bn.lid         x2, 0(x16++)
     cb8:	00300113          	addi	x2,x0,3
     cbc:	0028400b          	bn.lid         x2, 0(x16)
     cc0:	000fc22b          	bn.addi        w4, w31, 0
     cc4:	804ff27b          	bn.rshi        w4, w31, w4 >> 129
     cc8:	0012422b          	bn.addi        w4, w4, 1
     ccc:	00006c0b          	bn.mov         w24, w0
     cd0:	0000ec8b          	bn.mov         w25, w1
     cd4:	00026d0b          	bn.mov         w26, w4
     cd8:	cc4ff0ef          	jal	x1,19c <_otbn_local_app_ecc_p256_mod_mul_320x128>
     cdc:	0009e00b          	bn.mov         w0, w19
     ce0:	00016c0b          	bn.mov         w24, w2
     ce4:	0001ec8b          	bn.mov         w25, w3
     ce8:	cb4ff0ef          	jal	x1,19c <_otbn_local_app_ecc_p256_mod_mul_320x128>
     cec:	0130502b          	bn.addm        w0, w0, w19
     cf0:	8adff0ef          	jal	x1,59c <_otbn_local_app_ecc_p256_mod_inv>
     cf4:	00000837          	lui	x16,0x0
     cf8:	1c080813          	addi	x16,x16,448 # 1c0 <_otbn_remote_app_ecc_p256_d0>
     cfc:	00200113          	addi	x2,x0,2
     d00:	0028410b          	bn.lid         x2, 0(x16++)
     d04:	00300113          	addi	x2,x0,3
     d08:	0028400b          	bn.lid         x2, 0(x16)
     d0c:	00000837          	lui	x16,0x0
     d10:	20080813          	addi	x16,x16,512 # 200 <_otbn_remote_app_ecc_p256_d1>
     d14:	00500113          	addi	x2,x0,5
     d18:	0028410b          	bn.lid         x2, 0(x16++)
     d1c:	00600113          	addi	x2,x0,6
     d20:	0028400b          	bn.lid         x2, 0(x16)
     d24:	00016c0b          	bn.mov         w24, w2
     d28:	0001ec8b          	bn.mov         w25, w3
     d2c:	00026d0b          	bn.mov         w26, w4
     d30:	c6cff0ef          	jal	x1,19c <_otbn_local_app_ecc_p256_mod_mul_320x128>
     d34:	0009e00b          	bn.mov         w0, w19
     d38:	0002ec0b          	bn.mov         w24, w5
     d3c:	00036c8b          	bn.mov         w25, w6
     d40:	00026d0b          	bn.mov         w26, w4
     d44:	c58ff0ef          	jal	x1,19c <_otbn_local_app_ecc_p256_mod_mul_320x128>
     d48:	0130502b          	bn.addm        w0, w0, w19
     d4c:	01f0100b          	bn.cmp         w0, w31
     d50:	b28ff0ef          	jal	x1,78 <_otbn_local_app_ecc_p256_trigger_fault_if_fg0_z>
     d54:	01f5dc2b          	bn.addm        w24, w11, w31
     d58:	000009b7          	lui	x19,0x0
     d5c:	14098993          	addi	x19,x19,320 # 140 <_otbn_remote_app_ecc_p256_r>
     d60:	01800113          	addi	x2,x0,24
     d64:	0029d00b          	bn.sid         x2, 0(x19)
     d68:	00006c8b          	bn.mov         w25, w0
     d6c:	be8ff0ef          	jal	x1,154 <_otbn_local_app_ecc_p256_mod_mul_256x256>
     d70:	0000ec0b          	bn.mov         w24, w1
     d74:	0009ec8b          	bn.mov         w25, w19
     d78:	bdcff0ef          	jal	x1,154 <_otbn_local_app_ecc_p256_mod_mul_256x256>
     d7c:	0009e00b          	bn.mov         w0, w19
     d80:	00000937          	lui	x18,0x0
     d84:	12090913          	addi	x18,x18,288 # 120 <_otbn_remote_app_ecc_p256_msg>
     d88:	01800113          	addi	x2,x0,24
     d8c:	0029400b          	bn.lid         x2, 0(x18)
     d90:	00026c8b          	bn.mov         w25, w4
     d94:	bc0ff0ef          	jal	x1,154 <_otbn_local_app_ecc_p256_mod_mul_256x256>
     d98:	0000ec0b          	bn.mov         w24, w1
     d9c:	0009ec8b          	bn.mov         w25, w19
     da0:	bb4ff0ef          	jal	x1,154 <_otbn_local_app_ecc_p256_mod_mul_256x256>
     da4:	0130502b          	bn.addm        w0, w0, w19
     da8:	00000a37          	lui	x20,0x0
     dac:	160a0a13          	addi	x20,x20,352 # 160 <_otbn_remote_app_ecc_p256_s>
     db0:	00000113          	addi	x2,x0,0
     db4:	002a500b          	bn.sid         x2, 0(x20)
     db8:	00008067          	jalr	x0,0(x1)

00000dbc <_otbn_local_app_ecc_p256_end_flag>:
     dbc:	055fcb2b          	bn.addi        w22, w31, 85
     dc0:	00000073          	ecall

00000dc4 <_otbn_local_app_ecc_p256_p256_verify>:
     dc4:	01ffeffb          	bn.xor         w31, w31, w31
     dc8:	01b00113          	addi	x2,x0,27
     dcc:	000001b7          	lui	x3,0x0
     dd0:	00018193          	addi	x3,x3,0 # 0 <_otbn_local_app_ecc_p256__imem_start>
     dd4:	0021c00b          	bn.lid         x2, 0(x3)
     dd8:	01d00113          	addi	x2,x0,29
     ddc:	000001b7          	lui	x3,0x0
     de0:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_ecc_p256_p256_n>
     de4:	0021c00b          	bn.lid         x2, 0(x3)
     de8:	800ef00b          	bn.wsrw        mod, w29
     dec:	01c00113          	addi	x2,x0,28
     df0:	000001b7          	lui	x3,0x0
     df4:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_ecc_p256_p256_u_n>
     df8:	0021c00b          	bn.lid         x2, 0(x3)
     dfc:	00000a37          	lui	x20,0x0
     e00:	160a0a13          	addi	x20,x20,352 # 160 <_otbn_remote_app_ecc_p256_s>
     e04:	000a400b          	bn.lid         x0, 0(x20)
     e08:	01f0100b          	bn.cmp         w0, w31
     e0c:	7c002173          	csrrs	x2,0x7c0,x0
     e10:	00817113          	andi	x2,x2,8
     e14:	00010463          	beq	x2,x0,e1c <_otbn_local_app_ecc_p256_p256_verify+0x58>
     e18:	c49ff06f          	jal	x0,a60 <_otbn_local_app_ecc_p256_p256_invalid_input>
     e1c:	01d0100b          	bn.cmp         w0, w29
     e20:	7c002173          	csrrs	x2,0x7c0,x0
     e24:	00117113          	andi	x2,x2,1
     e28:	00011463          	bne	x2,x0,e30 <_otbn_local_app_ecc_p256_p256_verify+0x6c>
     e2c:	c35ff06f          	jal	x0,a60 <_otbn_local_app_ecc_p256_p256_invalid_input>
     e30:	1c0000ef          	jal	x1,ff0 <_otbn_local_app_ecc_p256_mod_inv_var>
     e34:	000009b7          	lui	x19,0x0
     e38:	14098993          	addi	x19,x19,320 # 140 <_otbn_remote_app_ecc_p256_r>
     e3c:	01800113          	addi	x2,x0,24
     e40:	0029c00b          	bn.lid         x2, 0(x19)
     e44:	01fc100b          	bn.cmp         w24, w31
     e48:	7c002173          	csrrs	x2,0x7c0,x0
     e4c:	00817113          	andi	x2,x2,8
     e50:	00010463          	beq	x2,x0,e58 <_otbn_local_app_ecc_p256_p256_verify+0x94>
     e54:	c0dff06f          	jal	x0,a60 <_otbn_local_app_ecc_p256_p256_invalid_input>
     e58:	01dc100b          	bn.cmp         w24, w29
     e5c:	7c002173          	csrrs	x2,0x7c0,x0
     e60:	00117113          	andi	x2,x2,1
     e64:	00011463          	bne	x2,x0,e6c <_otbn_local_app_ecc_p256_p256_verify+0xa8>
     e68:	bf9ff06f          	jal	x0,a60 <_otbn_local_app_ecc_p256_p256_invalid_input>
     e6c:	0000ec8b          	bn.mov         w25, w1
     e70:	ae4ff0ef          	jal	x1,154 <_otbn_local_app_ecc_p256_mod_mul_256x256>
     e74:	0009e00b          	bn.mov         w0, w19
     e78:	00000937          	lui	x18,0x0
     e7c:	12090913          	addi	x18,x18,288 # 120 <_otbn_remote_app_ecc_p256_msg>
     e80:	01800113          	addi	x2,x0,24
     e84:	0029400b          	bn.lid         x2, 0(x18)
     e88:	0000ec8b          	bn.mov         w25, w1
     e8c:	ac8ff0ef          	jal	x1,154 <_otbn_local_app_ecc_p256_mod_mul_256x256>
     e90:	0009e08b          	bn.mov         w1, w19
     e94:	c0cff0ef          	jal	x1,2a0 <_otbn_local_app_ecc_p256_setup_modp>
     e98:	00b00113          	addi	x2,x0,11
     e9c:	00000ab7          	lui	x21,0x0
     ea0:	180a8a93          	addi	x21,x21,384 # 180 <_otbn_remote_app_ecc_p256_x>
     ea4:	002ac08b          	bn.lid         x2++, 0(x21)
     ea8:	00000b37          	lui	x22,0x0
     eac:	1a0b0b13          	addi	x22,x22,416 # 1a0 <_otbn_remote_app_ecc_p256_y>
     eb0:	002b400b          	bn.lid         x2, 0(x22)
     eb4:	001fc6ab          	bn.addi        w13, w31, 1
     eb8:	00800693          	addi	x13,x0,8
     ebc:	00000bb7          	lui	x23,0x0
     ec0:	0a0b8b93          	addi	x23,x23,160 # a0 <_otbn_local_app_ecc_p256_p256_gx>
     ec4:	00dbc00b          	bn.lid         x13, 0(x23)
     ec8:	00900713          	addi	x14,x0,9
     ecc:	00000c37          	lui	x24,0x0
     ed0:	0c0c0c13          	addi	x24,x24,192 # c0 <_otbn_local_app_ecc_p256_p256_gy>
     ed4:	00ec400b          	bn.lid         x14, 0(x24)
     ed8:	001fc52b          	bn.addi        w10, w31, 1
     edc:	bf0ff0ef          	jal	x1,2cc <_otbn_local_app_ecc_p256_proj_add>
     ee0:	0005e18b          	bn.mov         w3, w11
     ee4:	0006620b          	bn.mov         w4, w12
     ee8:	0006e28b          	bn.mov         w5, w13
     eec:	0010217b          	bn.and         w2, w0, w1
     ef0:	000fe58b          	bn.mov         w11, w31
     ef4:	001fc62b          	bn.addi        w12, w31, 1
     ef8:	000fe68b          	bn.mov         w13, w31
     efc:	00000613          	addi	x12,x0,0
     f00:	00100593          	addi	x11,x0,1
     f04:	0254107b          	loopi          256, 38
     f08:	0005e40b          	bn.mov         w8, w11
     f0c:	0006648b          	bn.mov         w9, w12
     f10:	0006e50b          	bn.mov         w10, w13
     f14:	bb8ff0ef          	jal	x1,2cc <_otbn_local_app_ecc_p256_proj_add>
     f18:	0021012b          	bn.add         w2, w2, w2
     f1c:	7c002173          	csrrs	x2,0x7c0,x0
     f20:	00117113          	andi	x2,x2,1
     f24:	02010263          	beq	x2,x0,f48 <_otbn_local_app_ecc_p256_no_both>
     f28:	0025f5b3          	and	x11,x11,x2
     f2c:	0001e40b          	bn.mov         w8, w3
     f30:	0002648b          	bn.mov         w9, w4
     f34:	0002e50b          	bn.mov         w10, w5
     f38:	b94ff0ef          	jal	x1,2cc <_otbn_local_app_ecc_p256_proj_add>
     f3c:	0580006f          	jal	x0,f94 <_otbn_local_app_ecc_p256_no_q>
     f40:	c0001073          	unimp
     f44:	c0001073          	unimp

00000f48 <_otbn_local_app_ecc_p256_no_both>:
     f48:	0025d5b3          	srl	x11,x11,x2
     f4c:	0000032b          	bn.add         w6, w0, w0
     f50:	7c002173          	csrrs	x2,0x7c0,x0
     f54:	00117113          	andi	x2,x2,1
     f58:	00010c63          	beq	x2,x0,f70 <_otbn_local_app_ecc_p256_no_g>
     f5c:	0025f5b3          	and	x11,x11,x2
     f60:	00dac00b          	bn.lid         x13, 0(x21)
     f64:	00eb400b          	bn.lid         x14, 0(x22)
     f68:	001fc52b          	bn.addi        w10, w31, 1
     f6c:	b60ff0ef          	jal	x1,2cc <_otbn_local_app_ecc_p256_proj_add>

00000f70 <_otbn_local_app_ecc_p256_no_g>:
     f70:	0010832b          	bn.add         w6, w1, w1
     f74:	7c002173          	csrrs	x2,0x7c0,x0
     f78:	00117113          	andi	x2,x2,1
     f7c:	00010c63          	beq	x2,x0,f94 <_otbn_local_app_ecc_p256_no_q>
     f80:	0025f5b3          	and	x11,x11,x2
     f84:	00dbc00b          	bn.lid         x13, 0(x23)
     f88:	00ec400b          	bn.lid         x14, 0(x24)
     f8c:	001fc52b          	bn.addi        w10, w31, 1
     f90:	b3cff0ef          	jal	x1,2cc <_otbn_local_app_ecc_p256_proj_add>

00000f94 <_otbn_local_app_ecc_p256_no_q>:
     f94:	0000002b          	bn.add         w0, w0, w0
     f98:	001080ab          	bn.add         w1, w1, w1
     f9c:	00b60633          	add	x12,x12,x11
     fa0:	0006e00b          	bn.mov         w0, w13
     fa4:	04c000ef          	jal	x1,ff0 <_otbn_local_app_ecc_p256_mod_inv_var>
     fa8:	0000ec0b          	bn.mov         w24, w1
     fac:	0005ec8b          	bn.mov         w25, w11
     fb0:	a1cff0ef          	jal	x1,1cc <_otbn_local_app_ecc_p256_mul_modp>
     fb4:	000001b7          	lui	x3,0x0
     fb8:	06018193          	addi	x3,x3,96 # 60 <_otbn_local_app_ecc_p256_p256_n>
     fbc:	0001c00b          	bn.lid         x0, 0(x3)
     fc0:	8000700b          	bn.wsrw        mod, w0
     fc4:	01f9dc2b          	bn.addm        w24, w19, w31
     fc8:	00000137          	lui	x2,0x0
     fcc:	10410113          	addi	x2,x2,260 # 104 <_otbn_remote_app_ecc_p256_ok>
     fd0:	63900193          	addi	x3,x0,1593
     fd4:	00c1c1b3          	xor	x3,x3,x12
     fd8:	00312023          	sw	x3,0(x2)
     fdc:	000008b7          	lui	x17,0x0
     fe0:	24088893          	addi	x17,x17,576 # 240 <_otbn_remote_app_ecc_p256_x_r>
     fe4:	01800113          	addi	x2,x0,24
     fe8:	0028d00b          	bn.sid         x2, 0(x17)
     fec:	00008067          	jalr	x0,0(x1)

00000ff0 <_otbn_local_app_ecc_p256_mod_inv_var>:
     ff0:	01f0100b          	bn.cmp         w0, w31
     ff4:	7c002173          	csrrs	x2,0x7c0,x0
     ff8:	00817113          	andi	x2,x2,8
     ffc:	00010463          	beq	x2,x0,1004 <_otbn_local_app_ecc_p256_mod_inv_var+0x14>
    1000:	a61ff06f          	jal	x0,a60 <_otbn_local_app_ecc_p256_p256_invalid_input>
    1004:	000fe10b          	bn.mov         w2, w31
    1008:	001fc1ab          	bn.addi        w3, w31, 1
    100c:	0000720b          	bn.wsrr        w4, mod
    1010:	0000738b          	bn.wsrr        w7, mod
    1014:	0000628b          	bn.mov         w5, w0

00001018 <_otbn_local_app_ecc_p256_ebgcd_loop>:
    1018:	0042427b          	bn.or          w4, w4, w4
    101c:	7c002173          	csrrs	x2,0x7c0,x0
    1020:	00417113          	andi	x2,x2,4
    1024:	02011863          	bne	x2,x0,1054 <_otbn_local_app_ecc_p256_ebgcd_u_odd>
    1028:	004ff27b          	bn.rshi        w4, w31, w4 >> 1
    102c:	0021417b          	bn.or          w2, w2, w2
    1030:	7c002173          	csrrs	x2,0x7c0,x0
    1034:	00417113          	andi	x2,x2,4
    1038:	00011663          	bne	x2,x0,1044 <_otbn_local_app_ecc_p256_ebgcd_r_odd>
    103c:	002ff17b          	bn.rshi        w2, w31, w2 >> 1
    1040:	fd9ff06f          	jal	x0,1018 <_otbn_local_app_ecc_p256_ebgcd_loop>

00001044 <_otbn_local_app_ecc_p256_ebgcd_r_odd>:
    1044:	0023812b          	bn.add         w2, w7, w2
    1048:	01ffa32b          	bn.addc        w6, w31, w31
    104c:	0023717b          	bn.rshi        w2, w6, w2 >> 1
    1050:	fc9ff06f          	jal	x0,1018 <_otbn_local_app_ecc_p256_ebgcd_loop>

00001054 <_otbn_local_app_ecc_p256_ebgcd_u_odd>:
    1054:	0052c2fb          	bn.or          w5, w5, w5
    1058:	7c002173          	csrrs	x2,0x7c0,x0
    105c:	00417113          	andi	x2,x2,4
    1060:	02011863          	bne	x2,x0,1090 <_otbn_local_app_ecc_p256_ebgcd_uv_odd>
    1064:	005ff2fb          	bn.rshi        w5, w31, w5 >> 1
    1068:	0031c1fb          	bn.or          w3, w3, w3
    106c:	7c002173          	csrrs	x2,0x7c0,x0
    1070:	00417113          	andi	x2,x2,4
    1074:	00011663          	bne	x2,x0,1080 <_otbn_local_app_ecc_p256_ebgcd_s_odd>
    1078:	003ff1fb          	bn.rshi        w3, w31, w3 >> 1
    107c:	f9dff06f          	jal	x0,1018 <_otbn_local_app_ecc_p256_ebgcd_loop>

00001080 <_otbn_local_app_ecc_p256_ebgcd_s_odd>:
    1080:	003381ab          	bn.add         w3, w7, w3
    1084:	01ffa32b          	bn.addc        w6, w31, w31
    1088:	003371fb          	bn.rshi        w3, w6, w3 >> 1
    108c:	f8dff06f          	jal	x0,1018 <_otbn_local_app_ecc_p256_ebgcd_loop>

00001090 <_otbn_local_app_ecc_p256_ebgcd_uv_odd>:
    1090:	0042900b          	bn.cmp         w5, w4
    1094:	7c002173          	csrrs	x2,0x7c0,x0
    1098:	00117113          	andi	x2,x2,1
    109c:	00010863          	beq	x2,x0,10ac <_otbn_local_app_ecc_p256_ebgcd_v_gte_u>
    10a0:	4031512b          	bn.subm        w2, w2, w3
    10a4:	0052122b          	bn.sub         w4, w4, w5
    10a8:	f71ff06f          	jal	x0,1018 <_otbn_local_app_ecc_p256_ebgcd_loop>

000010ac <_otbn_local_app_ecc_p256_ebgcd_v_gte_u>:
    10ac:	4021d1ab          	bn.subm        w3, w3, w2
    10b0:	004292ab          	bn.sub         w5, w5, w4
    10b4:	7c002173          	csrrs	x2,0x7c0,x0
    10b8:	00817113          	andi	x2,x2,8
    10bc:	f4010ee3          	beq	x2,x0,1018 <_otbn_local_app_ecc_p256_ebgcd_loop>
    10c0:	01f150ab          	bn.addm        w1, w2, w31
    10c4:	00008067          	jalr	x0,0(x1)

Disassembly of section .rodata.otbn.data:

00000000 <_otbn_local_app_ecc_p256__dmem_data_start>:
   0:	27d2604b          	fnmsub.q	f0,f4,f29,f4,unknown
   4:	3c3e                	c.fldsp	f24,488(x2)
   6:	3bce                	c.fldsp	f23,240(x2)
   8:	b0f6                	c.fsdsp	f29,96(x2)
   a:	06b0cc53          	fadd.q	f24,f1,f11,rmm
   e:	651d                	c.lui	x10,0x7
  10:	86bc                	0x86bc
  12:	7698                	c.flw	f14,40(x13)
  14:	bd55                	c.j	fffffec8 <_otbn_remote_app_ecc_p256__checksum+0x25b5ea74>
  16:	93e7b3eb          	0x93e7b3eb
  1a:	aa3a                	c.fsdsp	f14,272(x2)
  1c:	35d8                	c.fld	f14,168(x11)
  1e:	5ac6                	c.lwsp	x21,112(x2)

00000020 <_otbn_local_app_ecc_p256_p256_p>:
  20:	ffff                	0xffff
  22:	ffff                	0xffff
  24:	ffff                	0xffff
  26:	ffff                	0xffff
  28:	ffff                	0xffff
  2a:	ffff                	0xffff
	...
  38:	0001                	c.addi	x0,0
  3a:	0000                	c.unimp
  3c:	ffff                	0xffff
  3e:	ffff                	0xffff

00000040 <_otbn_local_app_ecc_p256_p256_r448>:
  40:	ffff                	0xffff
  42:	ffff                	0xffff
  44:	fffe                	c.fswsp	f31,252(x2)
  46:	ffff                	0xffff
  48:	fffe                	c.fswsp	f31,252(x2)
  4a:	ffff                	0xffff
  4c:	ffff                	0xffff
  4e:	ffff                	0xffff
  50:	0000                	c.unimp
  52:	0000                	c.unimp
  54:	0002                	c.slli64	x0
  56:	0000                	c.unimp
  58:	00000003          	lb	x0,0(x0) # 0 <_otbn_local_app_ecc_p256__dmem_data_start>
  5c:	0000                	c.unimp
	...

00000060 <_otbn_local_app_ecc_p256_p256_n>:
  60:	2551                	c.jal	6e4 <_otbn_local_app_ecc_p256_HARDENED_BOOL_TRUE_XOR_COUNTER+0xab>
  62:	cac2fc63          	bgeu	x5,x12,fffff51a <_otbn_remote_app_ecc_p256__checksum+0x25b5e0c6>
  66:	f3b9                	c.bnez	x15,ffffffac <_otbn_remote_app_ecc_p256__checksum+0x25b5eb58>
  68:	9e84                	0x9e84
  6a:	faada717          	auipc	x14,0xfaada
  6e:	bce6                	c.fsdsp	f25,120(x2)
  70:	ffff                	0xffff
  72:	ffff                	0xffff
  74:	ffff                	0xffff
  76:	ffff                	0xffff
  78:	0000                	c.unimp
  7a:	0000                	c.unimp
  7c:	ffff                	0xffff
  7e:	ffff                	0xffff

00000080 <_otbn_local_app_ecc_p256_p256_u_n>:
  80:	9bfe                	c.add	x23,x31
  82:	eedf fd85 012f      	0x12ffd85eedf
  88:	6c21                	c.lui	x24,0x8
  8a:	df1a                	c.swsp	x6,188(x2)
  8c:	0552                	c.slli	x10,0x14
  8e:	4319                	c.li	x6,6
  90:	ffff                	0xffff
  92:	ffff                	0xffff
  94:	fffe                	c.fswsp	f31,252(x2)
  96:	ffff                	0xffff
  98:	ffff                	0xffff
  9a:	ffff                	0xffff
  9c:	0000                	c.unimp
	...

000000a0 <_otbn_local_app_ecc_p256_p256_gx>:
  a0:	c296                	c.swsp	x5,68(x2)
  a2:	d898                	c.sw	x14,48(x9)
  a4:	3945                	c.jal	fffffd54 <_otbn_remote_app_ecc_p256__checksum+0x25b5e900>
  a6:	f4a1                	c.bnez	x9,ffffffee <_otbn_remote_app_ecc_p256__checksum+0x25b5eb9a>
  a8:	33a0                	c.fld	f8,96(x15)
  aa:	7d812deb          	0x7d812deb
  ae:	40f27703          	0x40f27703
  b2:	63a4                	c.flw	f9,64(x15)
  b4:	e6e5                	c.bnez	x13,19c <_otbn_local_app_ecc_p256_mod_mul_320x128>
  b6:	f8bc                	c.fsw	f15,112(x9)
  b8:	e12c4247          	fmsub.s	f4,f24,f18,f28,rmm
  bc:	d1f2                	c.swsp	x28,224(x2)
  be:	          	auipc	x22,0x51f56

000000c0 <_otbn_local_app_ecc_p256_p256_gy>:
  c0:	51f5                	c.li	x3,-3
  c2:	406837bf 5ececbb6 	0x5ececbb6406837bf
  ca:	6b31                	c.lui	x22,0xc
  cc:	2bce3357          	0x2bce3357
  d0:	9e16                	c.add	x28,x5
  d2:	eb4a7c0f          	0xeb4a7c0f
  d6:	7f9b8ee7          	jalr	x29,2041(x23)
  da:	fe1a                	c.fswsp	f6,60(x2)
  dc:	42e2                	c.lwsp	x5,24(x2)
  de:	          	blt	x0,x0,8fc <_otbn_local_app_ecc_p256_p256_key_from_seed+0xc>

