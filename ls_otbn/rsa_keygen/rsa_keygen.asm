tool_env_var = %s RV32_TOOL_OBJDUMP
configured_tool_path = %s RV32_TOOL_OBJDUMP
objdump = %s /home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump
rsa_keygen.rv32embed.o
architecture: riscv:rv32, flags 0x00000110:
HAS_SYMS, D_PAGED
start address 0x00000000

Program Header:
    LOAD off    0x00001000 vaddr 0x00000000 paddr 0x00004000 align 2**12
         filesz 0x0000103c memsz 0x0000103c flags r-x
    LOAD off    0x0000203c vaddr 0x00000000 paddr 0x00008000 align 2**12
         filesz 0x00000000 memsz 0x00000000 flags rw-
Sections:
Idx Name          Size      VMA       LMA       File off  Algn
  0 .rodata.otbn.text 0000103c  00000000  00004000  00001000  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  1 .rodata.otbn.data 00000000  00000000  00000000  00002040  2**5
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
SYMBOL TABLE:
00000000 l    d  .rodata.otbn.text	00000000 .rodata.otbn.text
00000000 l    d  .rodata.otbn.data	00000000 .rodata.otbn.data
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa_keygen_src/main.s
00000000 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_start
0000007c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_keygen_2048
00000088 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_keygen_3072
00000094 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_keygen_4096
000000a0 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_key_from_cofactor_2048
000000ac l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_key_from_cofactor_3072
000000b8 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_key_from_cofactor_4096
000000c4 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_check_prime_2048
000000d0 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_check_prime_3072
000000dc l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_check_prime_4096
000000e8 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_key_from_pq_2048
000000f4 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_key_from_pq_3072
00000100 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_key_from_pq_4096
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa_keygen_src/gcd.s
0000010c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_gcd_cond_sub
0000012c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_gcd_cond_rshift1
0000015c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__gcd_cond_rshift1_loop_end
00000170 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_gcd_cond_lshift1
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa_keygen_src/lcm.s
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa_keygen_src/mul.s
00000348 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_mul256_w20xw21
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa_keygen_src/div.s
0000038c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_bignum_rshift1
000003b4 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_bignum_lshift256
000003cc l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_cond_sub_shifted
00000400 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__cond_sub_shifted_high_limb
00000404 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__cond_sub_shifted_loop_end
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa_keygen_src/montmul.s
000004ac l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_m0inv
000004f8 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_double_and_reduce
00000654 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_cond_sub_to_reg
0000054c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_compute_rr
000005cc l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_mul256_w30xw25
00000610 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_mul256_w30xw2
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa_keygen_src/primality.s
000007a8 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__miller_rabin_loop_end
000007b0 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_miller_rabin_round
00000910 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_reduce_modw
00000954 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_is_mont1
0000097c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_is_mont_minus1
00000000 l    df *ABS*	00000000 _otbn_local_app_rsa_keygen_src/rsa_keygen.s
00000e24 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_generate_p
00000e6c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_generate_q
000009e0 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_derive_d
00000a44 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_check_d
00000dec l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_bignum_rshift1_if_not_fg1L
00000de8 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__modinv_f4_u_ok
00000e30 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__generate_p_retry
00000e38 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__generate_p_counter_nonzero
00000f90 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_generate_prime_candidate
00000e7c l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__generate_q_retry
00000e84 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__generate_q_counter_nonzero
00000f34 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__check_prime_fail
00000f20 l       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__check_p_num_rounds_done
00000768 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_modload
0000034e g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_COFACTOR_RSA_2048
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_rsa_keygen__dmem_data_start
000000db g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_COFACTOR_RSA_3072
00000794 g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_COFACTOR_RSA_4096
000004e5 g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_GEN_RSA_3072
00000678 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_mont_loop
0000103c g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__imem_end
0000078c g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_miller_rabin
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen__imem_start
000002b4 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_bignum_mul
000009a4 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_keygen
00000eb8 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_check_p
00000b00 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_check_prime
00000724 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_montmul
00000442 g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_CHECK_PRIME_RSA_4096
00000b98 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_modinv_f4
00000005 g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_KEY_FROM_PQ_RSA_3072
00000137 g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_GEN_RSA_2048
00000a78 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_key_from_cofactor
00000820 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_test_witness
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_rsa_keygen__dmem_data_end
00000b30 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_rsa_key_from_pq
0000063a g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_GEN_RSA_4096
00000240 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_lcm
0000048e g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_CHECK_PRIME_RSA_2048
00000fd4 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_relprime_f4
00000f3c g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_check_q
00000194 g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_gcd
000003fd g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_KEY_FROM_PQ_RSA_4096
0000043c g       .rodata.otbn.text	00000000 _otbn_local_app_rsa_keygen_div
000003aa g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_KEY_FROM_PQ_RSA_2048
00000000 g       *ABS*	00000000 _otbn_local_app_rsa_keygen__dmem_bss_offset
00000018 g       *ABS*	00000000 _otbn_local_app_rsa_keygen_MODE_CHECK_PRIME_RSA_3072
00000768 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_modload
0000034e g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_COFACTOR_RSA_2048
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen__dmem_data_start
000000db g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_COFACTOR_RSA_3072
00000794 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_COFACTOR_RSA_4096
000004e5 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_GEN_RSA_3072
00000678 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_mont_loop
0000103c g       *ABS*	00000000 _otbn_remote_app_rsa_keygen__imem_end
0000078c g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_miller_rabin
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen__imem_start
000002b4 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_bignum_mul
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_rsa_n
000009a4 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_rsa_keygen
00000eb8 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_check_p
00000b00 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_rsa_check_prime
00000200 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_rsa_d
00000724 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_montmul
00000442 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_CHECK_PRIME_RSA_4096
00000720 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_mode
00000b98 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_modinv_f4
00000005 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_KEY_FROM_PQ_RSA_3072
00000137 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_GEN_RSA_2048
00000a78 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_rsa_key_from_cofactor
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen__dmem_bss_start
00000820 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_test_witness
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen__dmem_data_end
00000400 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_rsa_cofactor
00000b30 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_rsa_key_from_pq
0000063a g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_GEN_RSA_4096
00000240 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_lcm
0000048e g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_CHECK_PRIME_RSA_2048
00000fd4 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_relprime_f4
00000f3c g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_check_q
00000194 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_gcd
000003fd g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_KEY_FROM_PQ_RSA_4096
0000043c g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_div
00000760 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen__dmem_bss_end
000003aa g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_KEY_FROM_PQ_RSA_2048
00000740 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_status
00000000 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen__dmem_bss_offset
00000018 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen_MODE_CHECK_PRIME_RSA_3072
b692b823 g       *ABS*	00000000 _otbn_remote_app_rsa_keygen__checksum


Contents of section .rodata.otbn.text:
 0000 fbefff01 37010000 13010172 03210100  ....7......r.!..
 0010 93017013 63043106 9301504e 63063106  ..p.c.1...PNc.1.
 0020 9301a063 63083106 9301e034 630a3106  ...cc.1....4c.1.
 0030 9301b00d 630c3106 93014079 630e3106  ....c.1...@yc.1.
 0040 9301e048 63003108 93018001 63023108  ...Hc.1.....c.1.
 0050 93012044 63043108 9301a03a 63063108  .. Dc.1....:c.1.
 0060 93015000 63083108 9301d03f 630a3108  ..P.c.1....?c.1.
 0070 731000c0 731000c0 731000c0 130f4000  s...s...s.....@.
 0080 ef005012 73000000 130f6000 ef009011  ..P.s.....`.....
 0090 73000000 130f8000 ef00d010 73000000  s...........s...
 00a0 130f4000 ef00501d 73000000 130f6000  ..@...P.s.....`.
 00b0 ef00901c 73000000 130f8000 ef00d01b  ....s...........
 00c0 73000000 130f4000 ef009023 73000000  s.....@....#s...
 00d0 130f6000 ef00d022 73000000 130f8000  ..`...."s.......
 00e0 ef001022 73000000 130f4000 ef005024  ..."s.....@...P$
 00f0 73000000 130f6000 ef009023 73000000  s.....`....#s...
 0100 130f8000 ef00d022 73000000 ab8fff01  ......."s.......
 0110 7b004f00 0bc07101 0b418201 2bbc8b01  {.O...q..A..+...
 0120 0b0c7c85 0bd18101 67800000 130b1000  ..|.....g.......
 0130 330b6f41 13820102 0bc07101 ab8bfb01  3.oA......q.....
 0140 630e0b00 7b004b00 0bc07101 0b418201  c...{.K...q..A..
 0150 7b7c7c01 0b8c8b05 0bd18101 0bc07101  {||...........q.
 0160 7bfc7f01 0b8c8b05 0bd18101 67800000  {...........g...
 0170 2b4a0a00 8beb0f00 7b004f00 0bc08101  +J......{.O.....
 0180 fb7c7cff 8b0c9c07 0bd19101 8b6b0c00  .||..........k..
 0190 67800000 0bea0f00 931a9f00 930b7001  g.............p.
 01a0 130c8001 930c9001 7b80da01 0b407501  ........{....@u.
 01b0 0bc08501 fbac8b01 ab8fff01 93010500  ................
 01c0 13820500 7b002f00 0bc17101 0b418201  ....{./...q..A..
 01d0 0bb08b01 2babff01 fb5b6001 fbab9b81  ....+....[`.....
 01e0 93010500 13820500 eff05ff2 fb2b9b81  .........._..+..
 01f0 93810500 13020500 eff05ff1 0b407501  .........._..@u.
 0200 0bc08501 fbcc8b81 ab4c1a00 0b0a9a85  .........L......
 0210 93010500 eff09ff1 93810500 eff01ff1  ................
 0220 13000000 931a8f00 7b803a00 93810500  ........{.:.....
 0230 eff01ff4 ab4b1a40 0b0a7a01 67800000  .....K.@..z.g...
 0240 130a4001 930a5001 13010500 93010600  ..@...P.........
 0250 7b001f00 0b414101 0bd14101 13810500  {....AA...A.....
 0260 7b001f00 0b414101 0bd14101 eff09ff2  {....AA...A.....
 0270 13010600 93010500 7b001f00 0b414101  ........{....AA.
 0280 0bd14101 ef00801b 13010600 93010500  ..A.............
 0290 7b001f00 0b414101 0bd14101 93810500  {....AA...A.....
 02a0 7b001f00 0b414101 0bd14101 ef008000  {....AA...A.....
 02b0 67800000 3301ef01 9301f001 13020600  g...3...........
 02c0 7b000100 0b513200 13010500 13020600  {....Q2.........
 02d0 130a4001 930a5001 130b6001 930b7001  ..@...P...`...p.
 02e0 3303ef01 ab9fff01 7b005f01 0b414101  3.......{._..AA.
 02f0 93810500 13041000 33038340 93020200  ........3..@....
 0300 93030300 7b00cf00 0bc15101 ef00c003  ....{.....Q.....
 0310 0bc05201 2b0b5b01 0bd16201 13840200  ..R.+.[...b.....
 0320 7b803300 0b405401 abaa7a01 0b515401  {.3..@T...z..QT.
 0330 8beb0f00 13041000 b3838340 93020002  ...........@....
 0340 33025200 67800000 3b105a01 3b205a03  3.R.g...;.Z.; Z.
 0350 3b2b5a49 3b005a05 3b005a0b 3b005a11  ;+ZI;.Z.;.Z.;.Z.
 0360 3b205a07 3b205a0d 3b205a13 3b2b5a79  ; Z.; Z.; Z.;+Zy
 0370 3b005a0f 3b005a15 3b005a1b 3b205a17  ;.Z.;.Z.;.Z.; Z.
 0380 bb2b5a5d bb0b5a7f 67800000 13115f00  .+Z]..Z.g....._.
 0390 b3812100 13010002 7b004f00 b3812140  ..!.....{.O...!@
 03a0 0bc08101 fbfb8b01 0bd07101 8b6b0c00  ..........q..k..
 03b0 67800000 8beb0f00 7b002f00 0bc08101  g.......{./.....
 03c0 0bd17101 8b6b0c00 67800000 93115400  ..q..k..g.....T.
 03d0 3381a100 13820500 93020400 ab8fff01  3...............
 03e0 7b008f00 0b418201 638ce201 0b409101  {....A..c....@..
 03f0 abbc8c01 0b519101 93821200 6f008000  .....Q......o...
 0400 0bb08f01 13000000 0bb0bf01 abbbff01  ................
 0410 3381a100 b3028f40 ab8fff01 93810500  3......@........
 0420 7b804200 0b408101 0bc19101 fbac7c01  {.B..@........|.
 0430 2b2c9c01 0b518101 67800000 13010600  +,...Q..g.......
 0440 9301f001 7b000f00 0b513100 13040f00  ....{....Q1.....
 0450 930b7001 130c8001 930c9001 130da001  ..p.............
 0460 7b000f01 93021000 33045440 0bed0f00  {.......3.T@....
 0470 93810500 eff01ff4 8bed0b00 7b106400  ............{.d.
 0480 93810500 8beb0d00 eff05ff0 fbfdbf01  .........._.....
 0490 eff0dff3 fb5b7001 7b7d7dff 93125400  .....[p.{}}...T.
 04a0 b382c200 0bd0a201 67800000 7b600000  ........g...{`..
 04b0 2b401000 8b6e0000 7b10c400 3b10de01  +@...n..{...;...
 04c0 3b20de03 bb20de49 3b00de05 3b00de0b  ; ... .I;...;...
 04d0 3b00de11 3b20de07 3b20de0d 3b20de13  ;...; ..; ..; ..
 04e0 bb20de79 fba00000 fbce1e00 2b000000  . .y........+...
 04f0 ab9edf01 67800000 ab9fff01 ab9fff81  ....g...........
 0500 13012000 93013000 13054000 93050800  .. ...0...@.....
 0510 7b004f00 0b603580 aba13100 0bc12500  {.O..`5...1...%.
 0520 0bb02180 8be0a180 2ba1ff01 aba1ff81  ..!.....+.......
 0530 7b613100 2b4111c0 13044000 13050800  {a1.+A....@.....
 0540 ef004011 13080500 67800000 ab9fff01  ..@.....g.......
 0550 13050800 93054000 93013000 7b002f00  ......@...0.{./.
 0560 0b413500 abb13f00 8be0b180 13153f00  .A5...?.......?.
 0570 7b001500 eff05ff8 13000000 13044000  {....._.......@.
 0580 930a0900 7b001f00 0bd18a00 13041400  ....{...........
 0590 93043000 13054000 93052000 13044000  ..0...@... ...@.
 05a0 fb128000 93090900 130a0900 ef008017  ................
 05b0 13010900 93010400 7b001f00 0b513100  ........{....Q1.
 05c0 93811100 13000000 67800000 3b109f01  ........g...;...
 05d0 3b209f03 bb2d9f49 3b009f05 3b009f0b  ; ...-.I;...;...
 05e0 3b009f11 3b209f07 3b209f0d 3b209f13  ;...; ..; ..; ..
 05f0 bb2d9f79 3b009f0f 3b009f15 3b009f1b  .-.y;...;...;...
 0600 3b209f17 3b2d9f5d 3b0d9f7f 67800000  ; ..;-.];...g...
 0610 3b102f00 3b202f02 bb2d2f48 3b002f04  ;./.; /..-/H;./.
 0620 3b002f0a 3b002f10 3b202f06 3b202f0c  ;./.;./.; /.; /.
 0630 3b202f12 bb2d2f78 3b002f0e 3b002f14  ; /..-/x;./.;./.
 0640 3b002f1a 3b202f16 3b2d2f5c 3b0d2f7e  ;./.; /.;-/\;./~
 0650 67800000 1306e001 93068001 7b004f00  g...........{.O.
 0660 0b41d800 0b60c480 ab3e8f01 0b8cee81  .A...`...>......
 0670 8be08680 67800000 130b0800 1306e001  ....g...........
 0680 93068001 13044000 13054000 0bc1c900  ......@...@.....
 0690 eff01ff8 0b62d480 2b8f8d01 ab2efd01  .....b..+.......
 06a0 8bec0100 eff09ff2 8bec0d00 0b6e0d00  .............n..
 06b0 0b6c0f00 0b41c800 eff05ff1 ab8d8d01  .l...A...._.....
 06c0 2b2efd01 7b80df00 0bc1c900 eff05ff4  +...{........._.
 06d0 0b62d480 ab8d8d01 2b2dfd01 2b8cdd01  .b......+-..+...
 06e0 ab2efd01 0b41c800 eff05fee ab8d8d01  .....A...._.....
 06f0 2b2dfd01 2b8ccd81 8be0a680 2b2efd81  +-..+.......+...
 0700 2bacce81 8be0a680 13080b00 13044000  +.............@.
 0710 13054000 eff01ff4 13080b00 13044000  ..@...........@.
 0720 67800000 0bc09800 0be10f00 7b000f00  g...........{...
 0730 8be0a580 7b007f00 0b41ba00 93020a00  ....{....A......
 0740 13030800 93830900 eff01ff3 138a0200  ................
 0750 13080300 93890300 13044000 13054000  ..........@...@.
 0760 93052000 67800000 1304c001 0b408800  .. .g........@..
 0770 13011000 b30f2f40 eff05fd3 9304d001  ....../@.._.....
 0780 0bd09800 eff09fdc 67800000 abca1f00  ........g.......
 0790 7b005500 0b905f01 7321007c 13711100  {.U..._.s!.|.q..
 07a0 63040100 ef00c000 13000000 67800000  c...........g...
 07b0 930b7001 13010700 7b003f00 0b7b2000  ..p.....{.?..{ .
 07c0 8b7b1000 fb6b7b01 0b517101 2bcb1f40  .{...k{..Qq.+..@
 07d0 930c9001 13010700 93010800 7b002f00  ............{./.
 07e0 0b417101 0bc19101 0bb09b01 7321007c  .Aq.........s!.|
 07f0 13711100 e30e01fa abca1f00 13010700  .q..............
 0800 7b002f00 0b417101 0bb07a01 8bea0f00  {./..Aq...z.....
 0810 7321007c 13711100 e30c01f8 6f004000  s!.|.q......o.@.
 0820 13044000 93043000 13054000 93052000  ..@...0...@... .
 0830 93090700 130a0900 eff0dfee 930a0700  ................
 0840 7b001f00 0bd18a00 13041400 930b7001  {.............p.
 0850 930c9001 0b409801 abcb3f00 fbcc7c01  .....@....?...|.
 0860 0b509801 ab9fff01 130a0800 938a0700  .P..............
 0870 7b002f00 0b417a01 abbb7f01 0bd17a01  {./..Az.......z.
 0880 138d0f00 2b1a4a01 7b00af01 93165d00  ....+.J.{.....].
 0890 b3860601 0bc09601 7b7b9a01 0bea0c00  ........{{......
 08a0 7b102401 93890700 138a0700 eff09fe7  {.$.............
 08b0 938a0700 7b001f00 0bd18a00 13041400  ....{...........
 08c0 93090700 138a0700 eff0dfe5 2b0b6b01  ............+.k.
 08d0 13810700 13044000 7b003f00 0b407101  ......@.{.?..@q.
 08e0 0b629481 8b8b7c01 0b517101 13000000  .b....|..Qq.....
 08f0 93011000 330d3d40 ef008001 ef008005  ....3.=@........
 0900 0b6b0d00 ef008007 fb4a6d01 67800000  .k.......Jm.g...
 0910 ab9fff81 13810700 93010800 7b002f00  ............{./.
 0920 0b417101 0bc19101 0bb09b81 ab9fff01  .Aq.............
 0930 13810700 93010800 7b004f00 0b407101  ........{.O..@q.
 0940 0bc19101 abbc9b01 8b8b9b81 0b517101  .............Qq.
 0950 67800000 2b1dad01 7b5da001 13810700  g...+...{]......
 0960 93010800 7b003f00 0b417101 0bc19101  ....{.?..Aq.....
 0970 abac9b01 0b0dfd07 67800000 ab9fff01  ........g.......
 0980 13810700 93010800 7b003f00 0b407101  ........{.?..@q.
 0990 0bc19101 abbb7c01 0b517101 eff09ffb  ......|..Qq.....
 09a0 67800000 13011000 b30f2f40 130a4001  g........./@..@.
 09b0 930a5001 ef000047 ef00404b 37150000  ..P....G..@K7...
 09c0 130505c0 b7150000 938505d0 37060000  ............7...
 09d0 13060600 eff01f8e ef008000 6f008006  ............o...
 09e0 37150000 130505c0 b7150000 938505d0  7...............
 09f0 0b404501 2b4a1a40 0b504501 0bc04501  .@E.+J.@.PE...E.
 0a00 2b4a1a40 0bd04501 37160000 130606e0  +J.@..E.7.......
 0a10 eff01f83 330fef01 37160000 130606e0  ....3...7.......
 0a20 b7060000 93860620 37070000 13070740  ....... 7......@
 0a30 b7170000 938707c0 ef000016 135f1f00  ............._..
 0a40 67800000 13115f00 b7010000 93810120  g....._........ 
 0a50 b3812100 8beb0f00 7b001f00 0bc14101  ..!.....{.....A.
 0a60 fbcb4b01 7321007c 13513100 13711100  ..K.s!.|.Q1..q..
 0a70 e31a01f2 67800000 130a4001 930a5001  ....g.....@...P.
 0a80 13115f00 b7010000 93810140 33013100  .._........@3.1.
 0a90 9301f001 7b000f00 0b513100 330fef01  ....{....Q1.3...
 0aa0 37050000 13050500 b7050000 93850540  7..............@
 0ab0 37160000 130606c0 eff05f98 135f1f00  7........._.._..
 0ac0 b7050000 93850540 37110000 130101d0  .......@7.......
 0ad0 93013000 7b001f00 0bc13500 0b513100  ..0.{.....5..Q1.
 0ae0 37150000 130505c0 b7150000 938505d0  7...............
 0af0 37060000 13060600 eff0cffb 6ff05fee  7...........o._.
 0b00 130a4001 930a5001 13011000 b30f2f40  ..@...P......./@
 0b10 37080000 13080800 ef00003a 130c8001  7..........:....
 0b20 37010000 13010174 0b508101 67800000  7......t.P..g...
 0b30 13011000 b30f2f40 130a4001 930a5001  ....../@..@...P.
 0b40 37010000 13010100 b7110000 938101c0  7...............
 0b50 7b001f00 0b414101 0bd14101 37010000  {....AA...A.7...
 0b60 13010120 b7110000 938101d0 7b001f00  ... ........{...
 0b70 0b414101 0bd14101 37150000 130505c0  .AA...A.7.......
 0b80 b7150000 938505d0 37060000 13060600  ........7.......
 0b90 eff04ff2 6ff0dfe4 1301f001 93810600  ..O.o...........
 0ba0 13020700 7b001f00 0bd12100 0b512200  ....{.....!..Q".
 0bb0 2bca1f00 0bd04601 8bed0f00 2bce1f00  +.....F.....+...
 0bc0 93010600 13820700 7b001f00 0bc14101  ........{.....A.
 0bd0 0b514201 abcb1f00 2b8b7b05 0b700b80  .QB.....+.{..p..
 0be0 931f8f00 938f1f01 7b807f07 0bc04701  ........{.....G.
 0bf0 7b2a4b81 8b6b0b00 13810700 7b002f00  {*K..k......{./.
 0c00 0b414101 0b307a01 8beb0f00 abbbff01  .AA..0z.........
 0c10 0b8cfb85 fb5b7001 8b8cfb85 0bc04701  .....[p.......G.
 0c20 7b2a8a01 2b1b4b01 fb2b9b01 13810700  {*..+.K..+......
 0c30 7b003f00 0b404101 2b3a7a01 0b514101  {.?..@A.+:z..QA.
 0c40 8beb0f00 7b2a8e01 fbaa9d01 abdd4d01  ....{*........M.
 0c50 2b5e5e01 ab9fff01 ab9fff81 13010600  +^^.............
 0c60 93810600 13020700 7b004f00 0bc14101  ........{.O...A.
 0c70 0b415201 ab2b5a01 0b414101 0bb04b81  .AR..+Z..AA...K.
 0c80 2bbdff81 7b5da001 ab9fff01 ab9fff81  +...{]..........
 0c90 13010600 93810600 13020700 7b008f00  ............{...
 0ca0 0bc04101 0b415201 fbaa8a01 2b2a5a01  ..A..AR.....+*Z.
 0cb0 0b415101 fbaa8a01 fbaaaa01 2b3a5a81  .AQ.........+:Z.
 0cc0 0bd14101 13010600 93810600 13020700  ..A.............
 0cd0 7b008f00 0b404201 0bc15101 fbaa9a01  {....@B...Q.....
 0ce0 2b2a5a01 0b415101 fbaa9a01 fbaaaa01  +*Z..AQ.........
 0cf0 2b3a5a81 0b514201 7b4bfb81 fbfb6f01  +:Z..QB.{K....o.
 0d00 0b0b7b85 fb5bf001 0bc04601 7b4aba01  ..{..[....F.{J..
 0d10 8b8b7f85 8b8bfb05 0b7c0000 7b2c7c01  .........|..{,|.
 0d20 ab8d8d01 7bfcbf01 8b8d8d85 ab9fff01  ....{...........
 0d30 13010600 93810600 7b004f00 0bc04101  ........{.O...A.
 0d40 0b415101 fbaa7a01 2b2a5a01 0bd14101  .AQ...z.+*Z...A.
 0d50 ababff01 93810600 ef004009 0bc04701  ..........@...G.
 0d60 7b4afa81 93810700 8beb0f00 ef000008  {J..............
 0d70 fb5bf001 0b404701 7b4aca01 8b8b7f85  .[...@G.{J......
 0d80 8b8bfb05 0b7c0000 7b2c7c01 2b0e8e01  .....|..{,|.+...
 0d90 7bfccf01 0b0e8e85 ab9fff01 13010600  {...............
 0da0 93010700 7b004f00 0bc04101 0b415101  ....{.O...A..AQ.
 0db0 fbaa7a01 2b2a5a01 0bd14101 ababff01  ..z.+*Z...A.....
 0dc0 93010700 ef008002 13000000 abcb1f00  ................
 0dd0 0b107b01 7321007c 13513100 13711100  ..{.s!.|.Q1..q..
 0de0 63140100 731000c0 67800000 13011000  c...s...g.......
 0df0 33012f40 13820102 7b004100 0bc04101  3./@....{.A...A.
 0e00 0b415201 fbfa4a01 0b0a5a85 0bd14101  .AR...J...Z...A.
 0e10 0bc04101 fbfa4b01 8b0a5a85 0bd05101  ..A...K...Z...Q.
 0e20 67800000 13129f00 93122200 33025200  g.........".3.R.
 0e30 63140200 731000c0 93021000 33025240  c...s.......3.R@
 0e40 37180000 130808c0 ef008014 ef00c006  7...............
 0e50 7b5af001 0b108a01 7321007c 13513100  {Z......s!.|.Q1.
 0e60 13711100 e30601fc 67800000 13129f00  .q......g.......
 0e70 93122200 33025200 13121200 63140200  ..".3.R.....c...
 0e80 731000c0 93021000 33025240 37180000  s.......3.R@7...
 0e90 130808d0 ef00c00f ef00400a 7b5af001  ..........@.{Z..
 0ea0 0b108a01 7321007c 13513100 13711100  ....s!.|.Q1..q..
 0eb0 e30601fc 67800000 7b5cf001 0b404801  ....g...{\...@H.
 0ec0 2b4a1a40 0b504801 ef00c010 2b0bfb01  +J.@.PH.....+...
 0ed0 0b8c8f07 7321007c 13513100 13711100  ....s!.|.Q1..q..
 0ee0 631a0104 0b404801 2b4a1a00 0b504801  c....@H.+J...PH.
 0ef0 b7080000 93880860 37090000 13090962  .......`7......b
 0f00 eff09f86 37170000 130707e0 13010010  ....7...........
 0f10 b3072700 13054000 6314e501 13051500  ..'...@.c.......
 0f20 eff0df86 130a4001 930a5001 0bec0a00  ......@...P.....
 0f30 67800000 2b1c8c01 67800000 ab9fff01  g...+...g.......
 0f40 ab9fff81 b7130000 938303c0 37140000  ............7...
 0f50 130404d0 7b003f00 0bc14301 0b415401  ....{.?...C..AT.
 0f60 2b3b5a01 abbb4a81 0b8a6b01 7bba4f9d  +;Z...J...k.{.O.
 0f70 2b4a0a00 7321007c 13513100 13711100  +J..s!.|.Q1..q..
 0f80 e31a01fa 37180000 130808d0 6ff0dff2  ....7.......o...
 0f90 13010800 7b003f00 0b7a1000 8b7a2000  ....{.?..z...z .
 0fa0 7b6a5a01 0b514101 0b404801 abca7f00  {jZ..QA..@H.....
 0fb0 7b4a5a01 0b504801 93915f00 33013800  {JZ..PH..._.3.8.
 0fc0 0b404101 abca0f0c 7b4a5a3f 0b504101  .@A.....{JZ?.PA.
 0fd0 67800000 2bcb1f00 2b0b6b05 0b700b80  g...+...+.k..p..
 0fe0 130b6001 13010800 abcb0f00 7b001f00  ..`.........{...
 0ff0 0b416101 abab6b01 7bbbfb81 7bbb6f81  .Aa...k.{...{.o.
 1000 ab2b7b61 7bbbfb41 7bbb6fc1 ab0b7b51  .+{a{..A{.o...{Q
 1010 7bbbfb21 7bbb6fe1 ab0b7b49 7bbbfb11  {..!{.o...{I{...
 1020 7bbb6ff1 2b0b7b49 2b5bfb01 fbbbfb21  {.o.+.{I+[.....!
 1030 fbbb7ff1 2b5b7b41 67800000           ....+[{Ag...    

Disassembly of section .rodata.otbn.text:

00000000 <_otbn_local_app_rsa_keygen__imem_start>:
       0:	01ffeffb          	bn.xor         w31, w31, w31
       4:	00000137          	lui	x2,0x0
       8:	72010113          	addi	x2,x2,1824 # 720 <_otbn_remote_app_rsa_keygen_mode>
       c:	00012103          	lw	x2,0(x2)
      10:	13700193          	addi	x3,x0,311
      14:	06310463          	beq	x2,x3,7c <_otbn_local_app_rsa_keygen_rsa_keygen_2048>
      18:	4e500193          	addi	x3,x0,1253
      1c:	06310663          	beq	x2,x3,88 <_otbn_local_app_rsa_keygen_rsa_keygen_3072>
      20:	63a00193          	addi	x3,x0,1594
      24:	06310863          	beq	x2,x3,94 <_otbn_local_app_rsa_keygen_rsa_keygen_4096>
      28:	34e00193          	addi	x3,x0,846
      2c:	06310a63          	beq	x2,x3,a0 <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor_2048>
      30:	0db00193          	addi	x3,x0,219
      34:	06310c63          	beq	x2,x3,ac <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor_3072>
      38:	79400193          	addi	x3,x0,1940
      3c:	06310e63          	beq	x2,x3,b8 <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor_4096>
      40:	48e00193          	addi	x3,x0,1166
      44:	08310063          	beq	x2,x3,c4 <_otbn_local_app_rsa_keygen_rsa_check_prime_2048>
      48:	01800193          	addi	x3,x0,24
      4c:	08310263          	beq	x2,x3,d0 <_otbn_local_app_rsa_keygen_rsa_check_prime_3072>
      50:	44200193          	addi	x3,x0,1090
      54:	08310463          	beq	x2,x3,dc <_otbn_local_app_rsa_keygen_rsa_check_prime_4096>
      58:	3aa00193          	addi	x3,x0,938
      5c:	08310663          	beq	x2,x3,e8 <_otbn_local_app_rsa_keygen_rsa_key_from_pq_2048>
      60:	00500193          	addi	x3,x0,5
      64:	08310863          	beq	x2,x3,f4 <_otbn_local_app_rsa_keygen_rsa_key_from_pq_3072>
      68:	3fd00193          	addi	x3,x0,1021
      6c:	08310a63          	beq	x2,x3,100 <_otbn_local_app_rsa_keygen_rsa_key_from_pq_4096>
      70:	c0001073          	unimp
      74:	c0001073          	unimp
      78:	c0001073          	unimp

0000007c <_otbn_local_app_rsa_keygen_rsa_keygen_2048>:
      7c:	00400f13          	addi	x30,x0,4
      80:	125000ef          	jal	x1,9a4 <_otbn_local_app_rsa_keygen_rsa_keygen>
      84:	00000073          	ecall

00000088 <_otbn_local_app_rsa_keygen_rsa_keygen_3072>:
      88:	00600f13          	addi	x30,x0,6
      8c:	119000ef          	jal	x1,9a4 <_otbn_local_app_rsa_keygen_rsa_keygen>
      90:	00000073          	ecall

00000094 <_otbn_local_app_rsa_keygen_rsa_keygen_4096>:
      94:	00800f13          	addi	x30,x0,8
      98:	10d000ef          	jal	x1,9a4 <_otbn_local_app_rsa_keygen_rsa_keygen>
      9c:	00000073          	ecall

000000a0 <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor_2048>:
      a0:	00400f13          	addi	x30,x0,4
      a4:	1d5000ef          	jal	x1,a78 <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor>
      a8:	00000073          	ecall

000000ac <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor_3072>:
      ac:	00600f13          	addi	x30,x0,6
      b0:	1c9000ef          	jal	x1,a78 <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor>
      b4:	00000073          	ecall

000000b8 <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor_4096>:
      b8:	00800f13          	addi	x30,x0,8
      bc:	1bd000ef          	jal	x1,a78 <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor>
      c0:	00000073          	ecall

000000c4 <_otbn_local_app_rsa_keygen_rsa_check_prime_2048>:
      c4:	00400f13          	addi	x30,x0,4
      c8:	239000ef          	jal	x1,b00 <_otbn_local_app_rsa_keygen_rsa_check_prime>
      cc:	00000073          	ecall

000000d0 <_otbn_local_app_rsa_keygen_rsa_check_prime_3072>:
      d0:	00600f13          	addi	x30,x0,6
      d4:	22d000ef          	jal	x1,b00 <_otbn_local_app_rsa_keygen_rsa_check_prime>
      d8:	00000073          	ecall

000000dc <_otbn_local_app_rsa_keygen_rsa_check_prime_4096>:
      dc:	00800f13          	addi	x30,x0,8
      e0:	221000ef          	jal	x1,b00 <_otbn_local_app_rsa_keygen_rsa_check_prime>
      e4:	00000073          	ecall

000000e8 <_otbn_local_app_rsa_keygen_rsa_key_from_pq_2048>:
      e8:	00400f13          	addi	x30,x0,4
      ec:	245000ef          	jal	x1,b30 <_otbn_local_app_rsa_keygen_rsa_key_from_pq>
      f0:	00000073          	ecall

000000f4 <_otbn_local_app_rsa_keygen_rsa_key_from_pq_3072>:
      f4:	00600f13          	addi	x30,x0,6
      f8:	239000ef          	jal	x1,b30 <_otbn_local_app_rsa_keygen_rsa_key_from_pq>
      fc:	00000073          	ecall

00000100 <_otbn_local_app_rsa_keygen_rsa_key_from_pq_4096>:
     100:	00800f13          	addi	x30,x0,8
     104:	22d000ef          	jal	x1,b30 <_otbn_local_app_rsa_keygen_rsa_key_from_pq>
     108:	00000073          	ecall

0000010c <_otbn_local_app_rsa_keygen_gcd_cond_sub>:
     10c:	01ff8fab          	bn.add         w31, w31, w31
     110:	004f007b          	loop           x30, 5
     114:	0171c00b          	bn.lid         x23, 0(x3)
     118:	0182410b          	bn.lid         x24, 0(x4++)
     11c:	018bbc2b          	bn.subb        w24, w23, w24
     120:	857c0c0b          	bn.sel         w24, w24, w23, FG1.l
     124:	0181d10b          	bn.sid         x24, 0(x3++)
     128:	00008067          	jalr	x0,0(x1)

0000012c <_otbn_local_app_rsa_keygen_gcd_cond_rshift1>:
     12c:	00100b13          	addi	x22,x0,1
     130:	416f0b33          	sub	x22,x30,x22
     134:	02018213          	addi	x4,x3,32
     138:	0171c00b          	bn.lid         x23, 0(x3)
     13c:	01fb8bab          	bn.add         w23, w23, w31
     140:	000b0e63          	beq	x22,x0,15c <_otbn_local_app_rsa_keygen__gcd_cond_rshift1_loop_end>
     144:	004b007b          	loop           x22, 5
     148:	0171c00b          	bn.lid         x23, 0(x3)
     14c:	0182410b          	bn.lid         x24, 0(x4++)
     150:	017c7c7b          	bn.rshi        w24, w24, w23 >> 1
     154:	058b8c0b          	bn.sel         w24, w23, w24, l
     158:	0181d10b          	bn.sid         x24, 0(x3++)

0000015c <_otbn_local_app_rsa_keygen__gcd_cond_rshift1_loop_end>:
     15c:	0171c00b          	bn.lid         x23, 0(x3)
     160:	017ffc7b          	bn.rshi        w24, w31, w23 >> 1
     164:	058b8c0b          	bn.sel         w24, w23, w24, l
     168:	0181d10b          	bn.sid         x24, 0(x3++)
     16c:	00008067          	jalr	x0,0(x1)

00000170 <_otbn_local_app_rsa_keygen_gcd_cond_lshift1>:
     170:	000a4a2b          	bn.addi        w20, w20, 0
     174:	000feb8b          	bn.mov         w23, w31
     178:	004f007b          	loop           x30, 5
     17c:	0181c00b          	bn.lid         x24, 0(x3)
     180:	ff7c7cfb          	bn.rshi        w25, w24, w23 >> 255
     184:	079c0c8b          	bn.sel         w25, w24, w25, z
     188:	0191d10b          	bn.sid         x25, 0(x3++)
     18c:	000c6b8b          	bn.mov         w23, w24
     190:	00008067          	jalr	x0,0(x1)

00000194 <_otbn_local_app_rsa_keygen_gcd>:
     194:	000fea0b          	bn.mov         w20, w31
     198:	009f1a93          	slli	x21,x30,0x9
     19c:	01700b93          	addi	x23,x0,23
     1a0:	01800c13          	addi	x24,x0,24
     1a4:	01900c93          	addi	x25,x0,25
     1a8:	01da807b          	loop           x21, 30
     1ac:	0175400b          	bn.lid         x23, 0(x10)
     1b0:	0185c00b          	bn.lid         x24, 0(x11)
     1b4:	018bacfb          	bn.and         w25, w23, w24
     1b8:	01ff8fab          	bn.add         w31, w31, w31
     1bc:	00050193          	addi	x3,x10,0
     1c0:	00058213          	addi	x4,x11,0
     1c4:	002f007b          	loop           x30, 3
     1c8:	0171c10b          	bn.lid         x23, 0(x3++)
     1cc:	0182410b          	bn.lid         x24, 0(x4++)
     1d0:	018bb00b          	bn.cmpb        w23, w24
     1d4:	01ffab2b          	bn.addc        w22, w31, w31
     1d8:	01605bfb          	bn.not         w23, w22
     1dc:	819babfb          	bn.and         w23, w23, w25, FG1
     1e0:	00050193          	addi	x3,x10,0
     1e4:	00058213          	addi	x4,x11,0
     1e8:	f25ff0ef          	jal	x1,10c <_otbn_local_app_rsa_keygen_gcd_cond_sub>
     1ec:	819b2bfb          	bn.and         w23, w22, w25, FG1
     1f0:	00058193          	addi	x3,x11,0
     1f4:	00050213          	addi	x4,x10,0
     1f8:	f15ff0ef          	jal	x1,10c <_otbn_local_app_rsa_keygen_gcd_cond_sub>
     1fc:	0175400b          	bn.lid         x23, 0(x10)
     200:	0185c00b          	bn.lid         x24, 0(x11)
     204:	818bccfb          	bn.or          w25, w23, w24, FG1
     208:	001a4cab          	bn.addi        w25, w20, 1
     20c:	859a0a0b          	bn.sel         w20, w20, w25, FG1.l
     210:	00050193          	addi	x3,x10,0
     214:	f19ff0ef          	jal	x1,12c <_otbn_local_app_rsa_keygen_gcd_cond_rshift1>
     218:	00058193          	addi	x3,x11,0
     21c:	f11ff0ef          	jal	x1,12c <_otbn_local_app_rsa_keygen_gcd_cond_rshift1>
     220:	00000013          	addi	x0,x0,0
     224:	008f1a93          	slli	x21,x30,0x8
     228:	003a807b          	loop           x21, 4
     22c:	00058193          	addi	x3,x11,0
     230:	f41ff0ef          	jal	x1,170 <_otbn_local_app_rsa_keygen_gcd_cond_lshift1>
     234:	401a4bab          	bn.subi        w23, w20, 1
     238:	017a0a0b          	bn.sel         w20, w20, w23, c
     23c:	00008067          	jalr	x0,0(x1)

00000240 <_otbn_local_app_rsa_keygen_lcm>:
     240:	01400a13          	addi	x20,x0,20
     244:	01500a93          	addi	x21,x0,21
     248:	00050113          	addi	x2,x10,0
     24c:	00060193          	addi	x3,x12,0
     250:	001f007b          	loop           x30, 2
     254:	0141410b          	bn.lid         x20, 0(x2++)
     258:	0141d10b          	bn.sid         x20, 0(x3++)
     25c:	00058113          	addi	x2,x11,0
     260:	001f007b          	loop           x30, 2
     264:	0141410b          	bn.lid         x20, 0(x2++)
     268:	0141d10b          	bn.sid         x20, 0(x3++)
     26c:	f29ff0ef          	jal	x1,194 <_otbn_local_app_rsa_keygen_gcd>
     270:	00060113          	addi	x2,x12,0
     274:	00050193          	addi	x3,x10,0
     278:	001f007b          	loop           x30, 2
     27c:	0141410b          	bn.lid         x20, 0(x2++)
     280:	0141d10b          	bn.sid         x20, 0(x3++)
     284:	1b8000ef          	jal	x1,43c <_otbn_local_app_rsa_keygen_div>
     288:	00060113          	addi	x2,x12,0
     28c:	00050193          	addi	x3,x10,0
     290:	001f007b          	loop           x30, 2
     294:	0141410b          	bn.lid         x20, 0(x2++)
     298:	0141d10b          	bn.sid         x20, 0(x3++)
     29c:	00058193          	addi	x3,x11,0
     2a0:	001f007b          	loop           x30, 2
     2a4:	0141410b          	bn.lid         x20, 0(x2++)
     2a8:	0141d10b          	bn.sid         x20, 0(x3++)
     2ac:	008000ef          	jal	x1,2b4 <_otbn_local_app_rsa_keygen_bignum_mul>
     2b0:	00008067          	jalr	x0,0(x1)

000002b4 <_otbn_local_app_rsa_keygen_bignum_mul>:
     2b4:	01ef0133          	add	x2,x30,x30
     2b8:	01f00193          	addi	x3,x0,31
     2bc:	00060213          	addi	x4,x12,0
     2c0:	0001007b          	loop           x2, 1
     2c4:	0032510b          	bn.sid         x3, 0(x4++)
     2c8:	00050113          	addi	x2,x10,0
     2cc:	00060213          	addi	x4,x12,0
     2d0:	01400a13          	addi	x20,x0,20
     2d4:	01500a93          	addi	x21,x0,21
     2d8:	01600b13          	addi	x22,x0,22
     2dc:	01700b93          	addi	x23,x0,23
     2e0:	01ef0333          	add	x6,x30,x30
     2e4:	01ff9fab          	bn.sub         w31, w31, w31
     2e8:	015f007b          	loop           x30, 22
     2ec:	0141410b          	bn.lid         x20, 0(x2++)
     2f0:	00058193          	addi	x3,x11,0
     2f4:	00100413          	addi	x8,x0,1
     2f8:	40830333          	sub	x6,x6,x8
     2fc:	00020293          	addi	x5,x4,0 # 0 <_otbn_local_app_rsa_keygen__imem_start>
     300:	00030393          	addi	x7,x6,0
     304:	00cf007b          	loop           x30, 13
     308:	0151c10b          	bn.lid         x21, 0(x3++)
     30c:	03c000ef          	jal	x1,348 <_otbn_local_app_rsa_keygen_mul256_w20xw21>
     310:	0152c00b          	bn.lid         x21, 0(x5)
     314:	015b0b2b          	bn.add         w22, w22, w21
     318:	0162d10b          	bn.sid         x22, 0(x5++)
     31c:	00028413          	addi	x8,x5,0
     320:	0033807b          	loop           x7, 4
     324:	0154400b          	bn.lid         x21, 0(x8)
     328:	017aaaab          	bn.addc        w21, w21, w23
     32c:	0154510b          	bn.sid         x21, 0(x8++)
     330:	000feb8b          	bn.mov         w23, w31
     334:	00100413          	addi	x8,x0,1
     338:	408383b3          	sub	x7,x7,x8
     33c:	02000293          	addi	x5,x0,32
     340:	00520233          	add	x4,x4,x5
     344:	00008067          	jalr	x0,0(x1)

00000348 <_otbn_local_app_rsa_keygen_mul256_w20xw21>:
     348:	015a103b          	bn.mulqacc.z   w20.0, w21.0, 0
     34c:	035a203b          	bn.mulqacc     w20.1, w21.0, 64
     350:	495a2b3b          	bn.mulqacc.so  w22.l, w20.0, w21.1, 64
     354:	055a003b          	bn.mulqacc     w20.2, w21.0, 0
     358:	0b5a003b          	bn.mulqacc     w20.1, w21.1, 0
     35c:	115a003b          	bn.mulqacc     w20.0, w21.2, 0
     360:	075a203b          	bn.mulqacc     w20.3, w21.0, 64
     364:	0d5a203b          	bn.mulqacc     w20.2, w21.1, 64
     368:	135a203b          	bn.mulqacc     w20.1, w21.2, 64
     36c:	795a2b3b          	bn.mulqacc.so  w22.u, w20.0, w21.3, 64
     370:	0f5a003b          	bn.mulqacc     w20.3, w21.1, 0
     374:	155a003b          	bn.mulqacc     w20.2, w21.2, 0
     378:	1b5a003b          	bn.mulqacc     w20.1, w21.3, 0
     37c:	175a203b          	bn.mulqacc     w20.3, w21.2, 64
     380:	5d5a2bbb          	bn.mulqacc.so  w23.l, w20.2, w21.3, 64
     384:	7f5a0bbb          	bn.mulqacc.so  w23.u, w20.3, w21.3, 0
     388:	00008067          	jalr	x0,0(x1)

0000038c <_otbn_local_app_rsa_keygen_bignum_rshift1>:
     38c:	005f1113          	slli	x2,x30,0x5
     390:	002181b3          	add	x3,x3,x2
     394:	02000113          	addi	x2,x0,32
     398:	004f007b          	loop           x30, 5
     39c:	402181b3          	sub	x3,x3,x2
     3a0:	0181c00b          	bn.lid         x24, 0(x3)
     3a4:	018bfbfb          	bn.rshi        w23, w23, w24 >> 1
     3a8:	0171d00b          	bn.sid         x23, 0(x3)
     3ac:	000c6b8b          	bn.mov         w23, w24
     3b0:	00008067          	jalr	x0,0(x1)

000003b4 <_otbn_local_app_rsa_keygen_bignum_lshift256>:
     3b4:	000feb8b          	bn.mov         w23, w31
     3b8:	002f007b          	loop           x30, 3
     3bc:	0181c00b          	bn.lid         x24, 0(x3)
     3c0:	0171d10b          	bn.sid         x23, 0(x3++)
     3c4:	000c6b8b          	bn.mov         w23, w24
     3c8:	00008067          	jalr	x0,0(x1)

000003cc <_otbn_local_app_rsa_keygen_cond_sub_shifted>:
     3cc:	00541193          	slli	x3,x8,0x5
     3d0:	00a18133          	add	x2,x3,x10
     3d4:	00058213          	addi	x4,x11,0
     3d8:	00040293          	addi	x5,x8,0
     3dc:	01ff8fab          	bn.add         w31, w31, w31
     3e0:	008f007b          	loop           x30, 9
     3e4:	0182410b          	bn.lid         x24, 0(x4++)
     3e8:	01e28c63          	beq	x5,x30,400 <_otbn_local_app_rsa_keygen__cond_sub_shifted_high_limb>
     3ec:	0191400b          	bn.lid         x25, 0(x2)
     3f0:	018cbcab          	bn.subb        w25, w25, w24
     3f4:	0191510b          	bn.sid         x25, 0(x2++)
     3f8:	00128293          	addi	x5,x5,1
     3fc:	0080006f          	jal	x0,404 <_otbn_local_app_rsa_keygen__cond_sub_shifted_loop_end>

00000400 <_otbn_local_app_rsa_keygen__cond_sub_shifted_high_limb>:
     400:	018fb00b          	bn.cmpb        w31, w24

00000404 <_otbn_local_app_rsa_keygen__cond_sub_shifted_loop_end>:
     404:	00000013          	addi	x0,x0,0
     408:	01bfb00b          	bn.cmpb        w31, w27
     40c:	01ffbbab          	bn.subb        w23, w31, w31
     410:	00a18133          	add	x2,x3,x10
     414:	408f02b3          	sub	x5,x30,x8
     418:	01ff8fab          	bn.add         w31, w31, w31
     41c:	00058193          	addi	x3,x11,0
     420:	0042807b          	loop           x5, 5
     424:	0181400b          	bn.lid         x24, 0(x2)
     428:	0191c10b          	bn.lid         x25, 0(x3++)
     42c:	017cacfb          	bn.and         w25, w25, w23
     430:	019c2c2b          	bn.addc        w24, w24, w25
     434:	0181510b          	bn.sid         x24, 0(x2++)
     438:	00008067          	jalr	x0,0(x1)

0000043c <_otbn_local_app_rsa_keygen_div>:
     43c:	00060113          	addi	x2,x12,0
     440:	01f00193          	addi	x3,x0,31
     444:	000f007b          	loop           x30, 1
     448:	0031510b          	bn.sid         x3, 0(x2++)
     44c:	000f0413          	addi	x8,x30,0
     450:	01700b93          	addi	x23,x0,23
     454:	01800c13          	addi	x24,x0,24
     458:	01900c93          	addi	x25,x0,25
     45c:	01a00d13          	addi	x26,x0,26
     460:	010f007b          	loop           x30, 17
     464:	00100293          	addi	x5,x0,1
     468:	40540433          	sub	x8,x8,x5
     46c:	000fed0b          	bn.mov         w26, w31
     470:	00058193          	addi	x3,x11,0
     474:	f41ff0ef          	jal	x1,3b4 <_otbn_local_app_rsa_keygen_bignum_lshift256>
     478:	000bed8b          	bn.mov         w27, w23
     47c:	0064107b          	loopi          256, 7
     480:	00058193          	addi	x3,x11,0
     484:	000deb8b          	bn.mov         w23, w27
     488:	f05ff0ef          	jal	x1,38c <_otbn_local_app_rsa_keygen_bignum_rshift1>
     48c:	01bffdfb          	bn.rshi        w27, w31, w27 >> 1
     490:	f3dff0ef          	jal	x1,3cc <_otbn_local_app_rsa_keygen_cond_sub_shifted>
     494:	01705bfb          	bn.not         w23, w23
     498:	ff7d7d7b          	bn.rshi        w26, w26, w23 >> 255
     49c:	00541293          	slli	x5,x8,0x5
     4a0:	00c282b3          	add	x5,x5,x12
     4a4:	01a2d00b          	bn.sid         x26, 0(x5)
     4a8:	00008067          	jalr	x0,0(x1)

000004ac <_otbn_local_app_rsa_keygen_m0inv>:
     4ac:	0000607b          	bn.xor         w0, w0, w0
     4b0:	0010402b          	bn.addi        w0, w0, 1
     4b4:	00006e8b          	bn.mov         w29, w0
     4b8:	00c4107b          	loopi          256, 13
     4bc:	01de103b          	bn.mulqacc.z   w28.0, w29.0, 0
     4c0:	03de203b          	bn.mulqacc     w28.1, w29.0, 64
     4c4:	49de20bb          	bn.mulqacc.so  w1.l, w28.0, w29.1, 64
     4c8:	05de003b          	bn.mulqacc     w28.2, w29.0, 0
     4cc:	0bde003b          	bn.mulqacc     w28.1, w29.1, 0
     4d0:	11de003b          	bn.mulqacc     w28.0, w29.2, 0
     4d4:	07de203b          	bn.mulqacc     w28.3, w29.0, 64
     4d8:	0dde203b          	bn.mulqacc     w28.2, w29.1, 64
     4dc:	13de203b          	bn.mulqacc     w28.1, w29.2, 64
     4e0:	79de20bb          	bn.mulqacc.so  w1.u, w28.0, w29.3, 64
     4e4:	0000a0fb          	bn.and         w1, w1, w0
     4e8:	001ecefb          	bn.or          w29, w29, w1
     4ec:	0000002b          	bn.add         w0, w0, w0
     4f0:	01df9eab          	bn.sub         w29, w31, w29
     4f4:	00008067          	jalr	x0,0(x1)

000004f8 <_otbn_local_app_rsa_keygen_double_and_reduce>:
     4f8:	01ff9fab          	bn.sub         w31, w31, w31
     4fc:	81ff9fab          	bn.sub         w31, w31, w31, FG1
     500:	00200113          	addi	x2,x0,2
     504:	00300193          	addi	x3,x0,3
     508:	00400513          	addi	x10,x0,4
     50c:	00080593          	addi	x11,x16,0
     510:	004f007b          	loop           x30, 5
     514:	8035600b          	bn.movr        x3, x10
     518:	0031a1ab          	bn.addc        w3, w3, w3
     51c:	0025c10b          	bn.lid         x2, 0(x11++)
     520:	8021b00b          	bn.cmpb        w3, w2, FG1
     524:	80a1e08b          	bn.movr        x10++, x3
     528:	01ffa12b          	bn.addc        w2, w31, w31
     52c:	81ffa1ab          	bn.addc        w3, w31, w31, FG1
     530:	0031617b          	bn.xor         w2, w2, w3
     534:	c011412b          	bn.subi        w2, w2, 1, FG1
     538:	00400413          	addi	x8,x0,4
     53c:	00080513          	addi	x10,x16,0
     540:	114000ef          	jal	x1,654 <_otbn_local_app_rsa_keygen_cond_sub_to_reg>
     544:	00050813          	addi	x16,x10,0
     548:	00008067          	jalr	x0,0(x1)

0000054c <_otbn_local_app_rsa_keygen_compute_rr>:
     54c:	01ff9fab          	bn.sub         w31, w31, w31
     550:	00080513          	addi	x10,x16,0
     554:	00400593          	addi	x11,x0,4
     558:	00300193          	addi	x3,x0,3
     55c:	002f007b          	loop           x30, 3
     560:	0035410b          	bn.lid         x3, 0(x10++)
     564:	003fb1ab          	bn.subb        w3, w31, w3
     568:	80b1e08b          	bn.movr        x11++, x3
     56c:	003f1513          	slli	x10,x30,0x3
     570:	0015007b          	loop           x10, 2
     574:	f85ff0ef          	jal	x1,4f8 <_otbn_local_app_rsa_keygen_double_and_reduce>
     578:	00000013          	addi	x0,x0,0
     57c:	00400413          	addi	x8,x0,4
     580:	00090a93          	addi	x21,x18,0
     584:	001f007b          	loop           x30, 2
     588:	008ad10b          	bn.sid         x8, 0(x21++)
     58c:	00140413          	addi	x8,x8,1
     590:	00300493          	addi	x9,x0,3
     594:	00400513          	addi	x10,x0,4
     598:	00200593          	addi	x11,x0,2
     59c:	00400413          	addi	x8,x0,4
     5a0:	008012fb          	loopi          5, 9
     5a4:	00090993          	addi	x19,x18,0
     5a8:	00090a13          	addi	x20,x18,0
     5ac:	178000ef          	jal	x1,724 <_otbn_local_app_rsa_keygen_montmul>
     5b0:	00090113          	addi	x2,x18,0
     5b4:	00040193          	addi	x3,x8,0
     5b8:	001f007b          	loop           x30, 2
     5bc:	0031510b          	bn.sid         x3, 0(x2++)
     5c0:	00118193          	addi	x3,x3,1
     5c4:	00000013          	addi	x0,x0,0
     5c8:	00008067          	jalr	x0,0(x1)

000005cc <_otbn_local_app_rsa_keygen_mul256_w30xw25>:
     5cc:	019f103b          	bn.mulqacc.z   w30.0, w25.0, 0
     5d0:	039f203b          	bn.mulqacc     w30.1, w25.0, 64
     5d4:	499f2dbb          	bn.mulqacc.so  w27.l, w30.0, w25.1, 64
     5d8:	059f003b          	bn.mulqacc     w30.2, w25.0, 0
     5dc:	0b9f003b          	bn.mulqacc     w30.1, w25.1, 0
     5e0:	119f003b          	bn.mulqacc     w30.0, w25.2, 0
     5e4:	079f203b          	bn.mulqacc     w30.3, w25.0, 64
     5e8:	0d9f203b          	bn.mulqacc     w30.2, w25.1, 64
     5ec:	139f203b          	bn.mulqacc     w30.1, w25.2, 64
     5f0:	799f2dbb          	bn.mulqacc.so  w27.u, w30.0, w25.3, 64
     5f4:	0f9f003b          	bn.mulqacc     w30.3, w25.1, 0
     5f8:	159f003b          	bn.mulqacc     w30.2, w25.2, 0
     5fc:	1b9f003b          	bn.mulqacc     w30.1, w25.3, 0
     600:	179f203b          	bn.mulqacc     w30.3, w25.2, 64
     604:	5d9f2d3b          	bn.mulqacc.so  w26.l, w30.2, w25.3, 64
     608:	7f9f0d3b          	bn.mulqacc.so  w26.u, w30.3, w25.3, 0
     60c:	00008067          	jalr	x0,0(x1)

00000610 <_otbn_local_app_rsa_keygen_mul256_w30xw2>:
     610:	002f103b          	bn.mulqacc.z   w30.0, w2.0, 0
     614:	022f203b          	bn.mulqacc     w30.1, w2.0, 64
     618:	482f2dbb          	bn.mulqacc.so  w27.l, w30.0, w2.1, 64
     61c:	042f003b          	bn.mulqacc     w30.2, w2.0, 0
     620:	0a2f003b          	bn.mulqacc     w30.1, w2.1, 0
     624:	102f003b          	bn.mulqacc     w30.0, w2.2, 0
     628:	062f203b          	bn.mulqacc     w30.3, w2.0, 64
     62c:	0c2f203b          	bn.mulqacc     w30.2, w2.1, 64
     630:	122f203b          	bn.mulqacc     w30.1, w2.2, 64
     634:	782f2dbb          	bn.mulqacc.so  w27.u, w30.0, w2.3, 64
     638:	0e2f003b          	bn.mulqacc     w30.3, w2.1, 0
     63c:	142f003b          	bn.mulqacc     w30.2, w2.2, 0
     640:	1a2f003b          	bn.mulqacc     w30.1, w2.3, 0
     644:	162f203b          	bn.mulqacc     w30.3, w2.2, 64
     648:	5c2f2d3b          	bn.mulqacc.so  w26.l, w30.2, w2.3, 64
     64c:	7e2f0d3b          	bn.mulqacc.so  w26.u, w30.3, w2.3, 0
     650:	00008067          	jalr	x0,0(x1)

00000654 <_otbn_local_app_rsa_keygen_cond_sub_to_reg>:
     654:	01e00613          	addi	x12,x0,30
     658:	01800693          	addi	x13,x0,24
     65c:	004f007b          	loop           x30, 5
     660:	00d8410b          	bn.lid         x13, 0(x16++)
     664:	80c4600b          	bn.movr        x12, x8
     668:	018f3eab          	bn.subb        w29, w30, w24
     66c:	81ee8c0b          	bn.sel         w24, w29, w30, FG1.c
     670:	8086e08b          	bn.movr        x8++, x13
     674:	00008067          	jalr	x0,0(x1)

00000678 <_otbn_local_app_rsa_keygen_mont_loop>:
     678:	00080b13          	addi	x22,x16,0
     67c:	01e00613          	addi	x12,x0,30
     680:	01800693          	addi	x13,x0,24
     684:	00400413          	addi	x8,x0,4
     688:	00400513          	addi	x10,x0,4
     68c:	00c9c10b          	bn.lid         x12, 0(x19++)
     690:	f81ff0ef          	jal	x1,610 <_otbn_local_app_rsa_keygen_mul256_w30xw2>
     694:	80d4620b          	bn.movr        x13, x8++
     698:	018d8f2b          	bn.add         w30, w27, w24
     69c:	01fd2eab          	bn.addc        w29, w26, w31
     6a0:	0001ec8b          	bn.mov         w25, w3
     6a4:	f29ff0ef          	jal	x1,5cc <_otbn_local_app_rsa_keygen_mul256_w30xw25>
     6a8:	000dec8b          	bn.mov         w25, w27
     6ac:	000d6e0b          	bn.mov         w28, w26
     6b0:	000f6c0b          	bn.mov         w24, w30
     6b4:	00c8410b          	bn.lid         x12, 0(x16++)
     6b8:	f15ff0ef          	jal	x1,5cc <_otbn_local_app_rsa_keygen_mul256_w30xw25>
     6bc:	018d8dab          	bn.add         w27, w27, w24
     6c0:	01fd2e2b          	bn.addc        w28, w26, w31
     6c4:	00df807b          	loop           x31, 14
     6c8:	00c9c10b          	bn.lid         x12, 0(x19++)
     6cc:	f45ff0ef          	jal	x1,610 <_otbn_local_app_rsa_keygen_mul256_w30xw2>
     6d0:	80d4620b          	bn.movr        x13, x8++
     6d4:	018d8dab          	bn.add         w27, w27, w24
     6d8:	01fd2d2b          	bn.addc        w26, w26, w31
     6dc:	01dd8c2b          	bn.add         w24, w27, w29
     6e0:	01fd2eab          	bn.addc        w29, w26, w31
     6e4:	00c8410b          	bn.lid         x12, 0(x16++)
     6e8:	ee5ff0ef          	jal	x1,5cc <_otbn_local_app_rsa_keygen_mul256_w30xw25>
     6ec:	018d8dab          	bn.add         w27, w27, w24
     6f0:	01fd2d2b          	bn.addc        w26, w26, w31
     6f4:	81cd8c2b          	bn.add         w24, w27, w28, FG1
     6f8:	80a6e08b          	bn.movr        x10++, x13
     6fc:	81fd2e2b          	bn.addc        w28, w26, w31, FG1
     700:	81ceac2b          	bn.addc        w24, w29, w28, FG1
     704:	80a6e08b          	bn.movr        x10++, x13
     708:	000b0813          	addi	x16,x22,0
     70c:	00400413          	addi	x8,x0,4
     710:	00400513          	addi	x10,x0,4
     714:	f41ff0ef          	jal	x1,654 <_otbn_local_app_rsa_keygen_cond_sub_to_reg>
     718:	000b0813          	addi	x16,x22,0
     71c:	00400413          	addi	x8,x0,4
     720:	00008067          	jalr	x0,0(x1)

00000724 <_otbn_local_app_rsa_keygen_montmul>:
     724:	0098c00b          	bn.lid         x9, 0(x17)
     728:	000fe10b          	bn.mov         w2, w31
     72c:	000f007b          	loop           x30, 1
     730:	80a5e08b          	bn.movr        x10++, x11
     734:	007f007b          	loop           x30, 8
     738:	00ba410b          	bn.lid         x11, 0(x20++)
     73c:	000a0293          	addi	x5,x20,0
     740:	00080313          	addi	x6,x16,0
     744:	00098393          	addi	x7,x19,0
     748:	f31ff0ef          	jal	x1,678 <_otbn_local_app_rsa_keygen_mont_loop>
     74c:	00028a13          	addi	x20,x5,0
     750:	00030813          	addi	x16,x6,0
     754:	00038993          	addi	x19,x7,0
     758:	00400413          	addi	x8,x0,4
     75c:	00400513          	addi	x10,x0,4
     760:	00200593          	addi	x11,x0,2
     764:	00008067          	jalr	x0,0(x1)

00000768 <_otbn_local_app_rsa_keygen_modload>:
     768:	01c00413          	addi	x8,x0,28
     76c:	0088400b          	bn.lid         x8, 0(x16)
     770:	00100113          	addi	x2,x0,1
     774:	402f0fb3          	sub	x31,x30,x2
     778:	d35ff0ef          	jal	x1,4ac <_otbn_local_app_rsa_keygen_m0inv>
     77c:	01d00493          	addi	x9,x0,29
     780:	0098d00b          	bn.sid         x9, 0(x17)
     784:	dc9ff0ef          	jal	x1,54c <_otbn_local_app_rsa_keygen_compute_rr>
     788:	00008067          	jalr	x0,0(x1)

0000078c <_otbn_local_app_rsa_keygen_miller_rabin>:
     78c:	001fcaab          	bn.addi        w21, w31, 1
     790:	0055007b          	loop           x10, 6
     794:	015f900b          	bn.cmp         w31, w21
     798:	7c002173          	csrrs	x2,0x7c0,x0
     79c:	00117113          	andi	x2,x2,1
     7a0:	00010463          	beq	x2,x0,7a8 <_otbn_local_app_rsa_keygen__miller_rabin_loop_end>
     7a4:	00c000ef          	jal	x1,7b0 <_otbn_local_app_rsa_keygen_miller_rabin_round>

000007a8 <_otbn_local_app_rsa_keygen__miller_rabin_loop_end>:
     7a8:	00000013          	addi	x0,x0,0
     7ac:	00008067          	jalr	x0,0(x1)

000007b0 <_otbn_local_app_rsa_keygen_miller_rabin_round>:
     7b0:	01700b93          	addi	x23,x0,23
     7b4:	00070113          	addi	x2,x14,0
     7b8:	003f007b          	loop           x30, 4
     7bc:	00207b0b          	bn.wsrr        w22, urnd
     7c0:	00107b8b          	bn.wsrr        w23, rnd
     7c4:	017b6bfb          	bn.xor         w23, w22, w23
     7c8:	0171510b          	bn.sid         x23, 0(x2++)
     7cc:	401fcb2b          	bn.subi        w22, w31, 1
     7d0:	01900c93          	addi	x25,x0,25
     7d4:	00070113          	addi	x2,x14,0
     7d8:	00080193          	addi	x3,x16,0
     7dc:	002f007b          	loop           x30, 3
     7e0:	0171410b          	bn.lid         x23, 0(x2++)
     7e4:	0191c10b          	bn.lid         x25, 0(x3++)
     7e8:	019bb00b          	bn.cmpb        w23, w25
     7ec:	7c002173          	csrrs	x2,0x7c0,x0
     7f0:	00117113          	andi	x2,x2,1
     7f4:	fa010ee3          	beq	x2,x0,7b0 <_otbn_local_app_rsa_keygen_miller_rabin_round>
     7f8:	001fcaab          	bn.addi        w21, w31, 1
     7fc:	00070113          	addi	x2,x14,0
     800:	002f007b          	loop           x30, 3
     804:	0171410b          	bn.lid         x23, 0(x2++)
     808:	017ab00b          	bn.cmpb        w21, w23
     80c:	000fea8b          	bn.mov         w21, w31
     810:	7c002173          	csrrs	x2,0x7c0,x0
     814:	00117113          	andi	x2,x2,1
     818:	f8010ce3          	beq	x2,x0,7b0 <_otbn_local_app_rsa_keygen_miller_rabin_round>
     81c:	0040006f          	jal	x0,820 <_otbn_local_app_rsa_keygen_test_witness>

00000820 <_otbn_local_app_rsa_keygen_test_witness>:
     820:	00400413          	addi	x8,x0,4
     824:	00300493          	addi	x9,x0,3
     828:	00400513          	addi	x10,x0,4
     82c:	00200593          	addi	x11,x0,2
     830:	00070993          	addi	x19,x14,0
     834:	00090a13          	addi	x20,x18,0
     838:	eedff0ef          	jal	x1,724 <_otbn_local_app_rsa_keygen_montmul>
     83c:	00070a93          	addi	x21,x14,0
     840:	001f007b          	loop           x30, 2
     844:	008ad10b          	bn.sid         x8, 0(x21++)
     848:	00140413          	addi	x8,x8,1
     84c:	01700b93          	addi	x23,x0,23
     850:	01900c93          	addi	x25,x0,25
     854:	0198400b          	bn.lid         x25, 0(x16)
     858:	003fcbab          	bn.addi        w23, w31, 3
     85c:	017cccfb          	bn.or          w25, w25, w23
     860:	0198500b          	bn.sid         x25, 0(x16)
     864:	01ff9fab          	bn.sub         w31, w31, w31
     868:	00080a13          	addi	x20,x16,0
     86c:	00078a93          	addi	x21,x15,0
     870:	002f007b          	loop           x30, 3
     874:	017a410b          	bn.lid         x23, 0(x20++)
     878:	017fbbab          	bn.subb        w23, w31, w23
     87c:	017ad10b          	bn.sid         x23, 0(x21++)
     880:	000f8d13          	addi	x26,x31,0
     884:	014a1a2b          	bn.sub         w20, w20, w20
     888:	01af007b          	loop           x30, 27
     88c:	005d1693          	slli	x13,x26,0x5
     890:	010686b3          	add	x13,x13,x16
     894:	0196c00b          	bn.lid         x25, 0(x13)
     898:	019a7b7b          	bn.rshi        w22, w20, w25 >> 1
     89c:	000cea0b          	bn.mov         w20, w25
     8a0:	0124107b          	loopi          256, 19
     8a4:	00078993          	addi	x19,x15,0
     8a8:	00078a13          	addi	x20,x15,0
     8ac:	e79ff0ef          	jal	x1,724 <_otbn_local_app_rsa_keygen_montmul>
     8b0:	00078a93          	addi	x21,x15,0
     8b4:	001f007b          	loop           x30, 2
     8b8:	008ad10b          	bn.sid         x8, 0(x21++)
     8bc:	00140413          	addi	x8,x8,1
     8c0:	00070993          	addi	x19,x14,0
     8c4:	00078a13          	addi	x20,x15,0
     8c8:	e5dff0ef          	jal	x1,724 <_otbn_local_app_rsa_keygen_montmul>
     8cc:	016b0b2b          	bn.add         w22, w22, w22
     8d0:	00078113          	addi	x2,x15,0
     8d4:	00400413          	addi	x8,x0,4
     8d8:	003f007b          	loop           x30, 4
     8dc:	0171400b          	bn.lid         x23, 0(x2)
     8e0:	8194620b          	bn.movr        x25, x8++
     8e4:	017c8b8b          	bn.sel         w23, w25, w23, c
     8e8:	0171510b          	bn.sid         x23, 0(x2++)
     8ec:	00000013          	addi	x0,x0,0
     8f0:	00100193          	addi	x3,x0,1
     8f4:	403d0d33          	sub	x26,x26,x3
     8f8:	018000ef          	jal	x1,910 <_otbn_local_app_rsa_keygen_reduce_modw>
     8fc:	058000ef          	jal	x1,954 <_otbn_local_app_rsa_keygen_is_mont1>
     900:	000d6b0b          	bn.mov         w22, w26
     904:	078000ef          	jal	x1,97c <_otbn_local_app_rsa_keygen_is_mont_minus1>
     908:	016d4afb          	bn.or          w21, w26, w22
     90c:	00008067          	jalr	x0,0(x1)

00000910 <_otbn_local_app_rsa_keygen_reduce_modw>:
     910:	81ff9fab          	bn.sub         w31, w31, w31, FG1
     914:	00078113          	addi	x2,x15,0
     918:	00080193          	addi	x3,x16,0
     91c:	002f007b          	loop           x30, 3
     920:	0171410b          	bn.lid         x23, 0(x2++)
     924:	0191c10b          	bn.lid         x25, 0(x3++)
     928:	819bb00b          	bn.cmpb        w23, w25, FG1
     92c:	01ff9fab          	bn.sub         w31, w31, w31
     930:	00078113          	addi	x2,x15,0
     934:	00080193          	addi	x3,x16,0
     938:	004f007b          	loop           x30, 5
     93c:	0171400b          	bn.lid         x23, 0(x2)
     940:	0191c10b          	bn.lid         x25, 0(x3++)
     944:	019bbcab          	bn.subb        w25, w23, w25
     948:	819b8b8b          	bn.sel         w23, w23, w25, FG1.c
     94c:	0171510b          	bn.sid         x23, 0(x2++)
     950:	00008067          	jalr	x0,0(x1)

00000954 <_otbn_local_app_rsa_keygen_is_mont1>:
     954:	01ad1d2b          	bn.sub         w26, w26, w26
     958:	01a05d7b          	bn.not         w26, w26
     95c:	00078113          	addi	x2,x15,0
     960:	00080193          	addi	x3,x16,0
     964:	003f007b          	loop           x30, 4
     968:	0171410b          	bn.lid         x23, 0(x2++)
     96c:	0191c10b          	bn.lid         x25, 0(x3++)
     970:	019bacab          	bn.addc        w25, w23, w25
     974:	07fd0d0b          	bn.sel         w26, w26, w31, z
     978:	00008067          	jalr	x0,0(x1)

0000097c <_otbn_local_app_rsa_keygen_is_mont_minus1>:
     97c:	01ff9fab          	bn.sub         w31, w31, w31
     980:	00078113          	addi	x2,x15,0
     984:	00080193          	addi	x3,x16,0
     988:	003f007b          	loop           x30, 4
     98c:	0171400b          	bn.lid         x23, 0(x2)
     990:	0191c10b          	bn.lid         x25, 0(x3++)
     994:	017cbbab          	bn.subb        w23, w25, w23
     998:	0171510b          	bn.sid         x23, 0(x2++)
     99c:	fb9ff0ef          	jal	x1,954 <_otbn_local_app_rsa_keygen_is_mont1>
     9a0:	00008067          	jalr	x0,0(x1)

000009a4 <_otbn_local_app_rsa_keygen_rsa_keygen>:
     9a4:	00100113          	addi	x2,x0,1
     9a8:	402f0fb3          	sub	x31,x30,x2
     9ac:	01400a13          	addi	x20,x0,20
     9b0:	01500a93          	addi	x21,x0,21
     9b4:	470000ef          	jal	x1,e24 <_otbn_local_app_rsa_keygen_generate_p>
     9b8:	4b4000ef          	jal	x1,e6c <_otbn_local_app_rsa_keygen_generate_q>
     9bc:	00001537          	lui	x10,0x1
     9c0:	c0050513          	addi	x10,x10,-1024 # c00 <_otbn_local_app_rsa_keygen_modinv_f4+0x68>
     9c4:	000015b7          	lui	x11,0x1
     9c8:	d0058593          	addi	x11,x11,-768 # d00 <_otbn_local_app_rsa_keygen_modinv_f4+0x168>
     9cc:	00000637          	lui	x12,0x0
     9d0:	00060613          	addi	x12,x12,0 # 0 <_otbn_local_app_rsa_keygen__imem_start>
     9d4:	8e1ff0ef          	jal	x1,2b4 <_otbn_local_app_rsa_keygen_bignum_mul>
     9d8:	008000ef          	jal	x1,9e0 <_otbn_local_app_rsa_keygen_derive_d>
     9dc:	0680006f          	jal	x0,a44 <_otbn_local_app_rsa_keygen_check_d>

000009e0 <_otbn_local_app_rsa_keygen_derive_d>:
     9e0:	00001537          	lui	x10,0x1
     9e4:	c0050513          	addi	x10,x10,-1024 # c00 <_otbn_local_app_rsa_keygen_modinv_f4+0x68>
     9e8:	000015b7          	lui	x11,0x1
     9ec:	d0058593          	addi	x11,x11,-768 # d00 <_otbn_local_app_rsa_keygen_modinv_f4+0x168>
     9f0:	0145400b          	bn.lid         x20, 0(x10)
     9f4:	401a4a2b          	bn.subi        w20, w20, 1
     9f8:	0145500b          	bn.sid         x20, 0(x10)
     9fc:	0145c00b          	bn.lid         x20, 0(x11)
     a00:	401a4a2b          	bn.subi        w20, w20, 1
     a04:	0145d00b          	bn.sid         x20, 0(x11)
     a08:	00001637          	lui	x12,0x1
     a0c:	e0060613          	addi	x12,x12,-512 # e00 <_otbn_local_app_rsa_keygen_bignum_rshift1_if_not_fg1L+0x14>
     a10:	831ff0ef          	jal	x1,240 <_otbn_local_app_rsa_keygen_lcm>
     a14:	01ef0f33          	add	x30,x30,x30
     a18:	00001637          	lui	x12,0x1
     a1c:	e0060613          	addi	x12,x12,-512 # e00 <_otbn_local_app_rsa_keygen_bignum_rshift1_if_not_fg1L+0x14>
     a20:	000006b7          	lui	x13,0x0
     a24:	20068693          	addi	x13,x13,512 # 200 <_otbn_remote_app_rsa_keygen_rsa_d>
     a28:	00000737          	lui	x14,0x0
     a2c:	40070713          	addi	x14,x14,1024 # 400 <_otbn_local_app_rsa_keygen__cond_sub_shifted_high_limb>
     a30:	000017b7          	lui	x15,0x1
     a34:	c0078793          	addi	x15,x15,-1024 # c00 <_otbn_local_app_rsa_keygen_modinv_f4+0x68>
     a38:	160000ef          	jal	x1,b98 <_otbn_local_app_rsa_keygen_modinv_f4>
     a3c:	001f5f13          	srli	x30,x30,0x1
     a40:	00008067          	jalr	x0,0(x1)

00000a44 <_otbn_local_app_rsa_keygen_check_d>:
     a44:	005f1113          	slli	x2,x30,0x5
     a48:	000001b7          	lui	x3,0x0
     a4c:	20018193          	addi	x3,x3,512 # 200 <_otbn_remote_app_rsa_keygen_rsa_d>
     a50:	002181b3          	add	x3,x3,x2
     a54:	000feb8b          	bn.mov         w23, w31
     a58:	001f007b          	loop           x30, 2
     a5c:	0141c10b          	bn.lid         x20, 0(x3++)
     a60:	014bcbfb          	bn.or          w23, w23, w20
     a64:	7c002173          	csrrs	x2,0x7c0,x0
     a68:	00315113          	srli	x2,x2,0x3
     a6c:	00117113          	andi	x2,x2,1
     a70:	f2011ae3          	bne	x2,x0,9a4 <_otbn_local_app_rsa_keygen_rsa_keygen>
     a74:	00008067          	jalr	x0,0(x1)

00000a78 <_otbn_local_app_rsa_keygen_rsa_key_from_cofactor>:
     a78:	01400a13          	addi	x20,x0,20
     a7c:	01500a93          	addi	x21,x0,21
     a80:	005f1113          	slli	x2,x30,0x5
     a84:	000001b7          	lui	x3,0x0
     a88:	40018193          	addi	x3,x3,1024 # 400 <_otbn_local_app_rsa_keygen__cond_sub_shifted_high_limb>
     a8c:	00310133          	add	x2,x2,x3
     a90:	01f00193          	addi	x3,x0,31
     a94:	000f007b          	loop           x30, 1
     a98:	0031510b          	bn.sid         x3, 0(x2++)
     a9c:	01ef0f33          	add	x30,x30,x30
     aa0:	00000537          	lui	x10,0x0
     aa4:	00050513          	addi	x10,x10,0 # 0 <_otbn_local_app_rsa_keygen__imem_start>
     aa8:	000005b7          	lui	x11,0x0
     aac:	40058593          	addi	x11,x11,1024 # 400 <_otbn_local_app_rsa_keygen__cond_sub_shifted_high_limb>
     ab0:	00001637          	lui	x12,0x1
     ab4:	c0060613          	addi	x12,x12,-1024 # c00 <_otbn_local_app_rsa_keygen_modinv_f4+0x68>
     ab8:	985ff0ef          	jal	x1,43c <_otbn_local_app_rsa_keygen_div>
     abc:	001f5f13          	srli	x30,x30,0x1
     ac0:	000005b7          	lui	x11,0x0
     ac4:	40058593          	addi	x11,x11,1024 # 400 <_otbn_local_app_rsa_keygen__cond_sub_shifted_high_limb>
     ac8:	00001137          	lui	x2,0x1
     acc:	d0010113          	addi	x2,x2,-768 # d00 <_otbn_local_app_rsa_keygen_modinv_f4+0x168>
     ad0:	00300193          	addi	x3,x0,3
     ad4:	001f007b          	loop           x30, 2
     ad8:	0035c10b          	bn.lid         x3, 0(x11++)
     adc:	0031510b          	bn.sid         x3, 0(x2++)
     ae0:	00001537          	lui	x10,0x1
     ae4:	c0050513          	addi	x10,x10,-1024 # c00 <_otbn_local_app_rsa_keygen_modinv_f4+0x68>
     ae8:	000015b7          	lui	x11,0x1
     aec:	d0058593          	addi	x11,x11,-768 # d00 <_otbn_local_app_rsa_keygen_modinv_f4+0x168>
     af0:	00000637          	lui	x12,0x0
     af4:	00060613          	addi	x12,x12,0 # 0 <_otbn_local_app_rsa_keygen__imem_start>
     af8:	fbcff0ef          	jal	x1,2b4 <_otbn_local_app_rsa_keygen_bignum_mul>
     afc:	ee5ff06f          	jal	x0,9e0 <_otbn_local_app_rsa_keygen_derive_d>

00000b00 <_otbn_local_app_rsa_keygen_rsa_check_prime>:
     b00:	01400a13          	addi	x20,x0,20
     b04:	01500a93          	addi	x21,x0,21
     b08:	00100113          	addi	x2,x0,1
     b0c:	402f0fb3          	sub	x31,x30,x2
     b10:	00000837          	lui	x16,0x0
     b14:	00080813          	addi	x16,x16,0 # 0 <_otbn_local_app_rsa_keygen__imem_start>
     b18:	3a0000ef          	jal	x1,eb8 <_otbn_local_app_rsa_keygen_check_p>
     b1c:	01800c13          	addi	x24,x0,24
     b20:	00000137          	lui	x2,0x0
     b24:	74010113          	addi	x2,x2,1856 # 740 <_otbn_remote_app_rsa_keygen_status>
     b28:	0181500b          	bn.sid         x24, 0(x2)
     b2c:	00008067          	jalr	x0,0(x1)

00000b30 <_otbn_local_app_rsa_keygen_rsa_key_from_pq>:
     b30:	00100113          	addi	x2,x0,1
     b34:	402f0fb3          	sub	x31,x30,x2
     b38:	01400a13          	addi	x20,x0,20
     b3c:	01500a93          	addi	x21,x0,21
     b40:	00000137          	lui	x2,0x0
     b44:	00010113          	addi	x2,x2,0 # 0 <_otbn_local_app_rsa_keygen__imem_start>
     b48:	000011b7          	lui	x3,0x1
     b4c:	c0018193          	addi	x3,x3,-1024 # c00 <_otbn_local_app_rsa_keygen_modinv_f4+0x68>
     b50:	001f007b          	loop           x30, 2
     b54:	0141410b          	bn.lid         x20, 0(x2++)
     b58:	0141d10b          	bn.sid         x20, 0(x3++)
     b5c:	00000137          	lui	x2,0x0
     b60:	20010113          	addi	x2,x2,512 # 200 <_otbn_remote_app_rsa_keygen_rsa_d>
     b64:	000011b7          	lui	x3,0x1
     b68:	d0018193          	addi	x3,x3,-768 # d00 <_otbn_local_app_rsa_keygen_modinv_f4+0x168>
     b6c:	001f007b          	loop           x30, 2
     b70:	0141410b          	bn.lid         x20, 0(x2++)
     b74:	0141d10b          	bn.sid         x20, 0(x3++)
     b78:	00001537          	lui	x10,0x1
     b7c:	c0050513          	addi	x10,x10,-1024 # c00 <_otbn_local_app_rsa_keygen_modinv_f4+0x68>
     b80:	000015b7          	lui	x11,0x1
     b84:	d0058593          	addi	x11,x11,-768 # d00 <_otbn_local_app_rsa_keygen_modinv_f4+0x168>
     b88:	00000637          	lui	x12,0x0
     b8c:	00060613          	addi	x12,x12,0 # 0 <_otbn_local_app_rsa_keygen__imem_start>
     b90:	f24ff0ef          	jal	x1,2b4 <_otbn_local_app_rsa_keygen_bignum_mul>
     b94:	e4dff06f          	jal	x0,9e0 <_otbn_local_app_rsa_keygen_derive_d>

00000b98 <_otbn_local_app_rsa_keygen_modinv_f4>:
     b98:	01f00113          	addi	x2,x0,31
     b9c:	00068193          	addi	x3,x13,0
     ba0:	00070213          	addi	x4,x14,0
     ba4:	001f007b          	loop           x30, 2
     ba8:	0021d10b          	bn.sid         x2, 0(x3++)
     bac:	0022510b          	bn.sid         x2, 0(x4++)
     bb0:	001fca2b          	bn.addi        w20, w31, 1
     bb4:	0146d00b          	bn.sid         x20, 0(x13)
     bb8:	000fed8b          	bn.mov         w27, w31
     bbc:	001fce2b          	bn.addi        w28, w31, 1
     bc0:	00060193          	addi	x3,x12,0
     bc4:	00078213          	addi	x4,x15,0
     bc8:	001f007b          	loop           x30, 2
     bcc:	0141c10b          	bn.lid         x20, 0(x3++)
     bd0:	0142510b          	bn.sid         x20, 0(x4++)
     bd4:	001fcbab          	bn.addi        w23, w31, 1
     bd8:	057b8b2b          	bn.add         w22, w23, w23 << 16
     bdc:	800b700b          	bn.wsrw        mod, w22
     be0:	008f1f93          	slli	x31,x30,0x8
     be4:	011f8f93          	addi	x31,x31,17
     be8:	077f807b          	loop           x31, 120
     bec:	0147c00b          	bn.lid         x20, 0(x15)
     bf0:	814b2a7b          	bn.and         w20, w22, w20, FG1
     bf4:	000b6b8b          	bn.mov         w23, w22
     bf8:	00078113          	addi	x2,x15,0
     bfc:	002f007b          	loop           x30, 3
     c00:	0141410b          	bn.lid         x20, 0(x2++)
     c04:	017a300b          	bn.cmpb        w20, w23
     c08:	000feb8b          	bn.mov         w23, w31
     c0c:	01ffbbab          	bn.subb        w23, w31, w31
     c10:	85fb8c0b          	bn.sel         w24, w23, w31, FG1.l
     c14:	01705bfb          	bn.not         w23, w23
     c18:	85fb8c8b          	bn.sel         w25, w23, w31, FG1.l
     c1c:	0147c00b          	bn.lid         x20, 0(x15)
     c20:	018a2a7b          	bn.and         w20, w20, w24
     c24:	014b1b2b          	bn.sub         w22, w22, w20
     c28:	019b2bfb          	bn.and         w23, w22, w25
     c2c:	00078113          	addi	x2,x15,0
     c30:	003f007b          	loop           x30, 4
     c34:	0141400b          	bn.lid         x20, 0(x2)
     c38:	017a3a2b          	bn.subb        w20, w20, w23
     c3c:	0141510b          	bn.sid         x20, 0(x2++)
     c40:	000feb8b          	bn.mov         w23, w31
     c44:	018e2a7b          	bn.and         w20, w28, w24
     c48:	019daafb          	bn.and         w21, w27, w25
     c4c:	014dddab          	bn.addm        w27, w27, w20
     c50:	015e5e2b          	bn.addm        w28, w28, w21
     c54:	01ff9fab          	bn.sub         w31, w31, w31
     c58:	81ff9fab          	bn.sub         w31, w31, w31, FG1
     c5c:	00060113          	addi	x2,x12,0
     c60:	00068193          	addi	x3,x13,0
     c64:	00070213          	addi	x4,x14,0
     c68:	004f007b          	loop           x30, 5
     c6c:	0141c10b          	bn.lid         x20, 0(x3++)
     c70:	0152410b          	bn.lid         x21, 0(x4++)
     c74:	015a2bab          	bn.addc        w23, w20, w21
     c78:	0141410b          	bn.lid         x20, 0(x2++)
     c7c:	814bb00b          	bn.cmpb        w23, w20, FG1
     c80:	81ffbd2b          	bn.subb        w26, w31, w31, FG1
     c84:	01a05d7b          	bn.not         w26, w26
     c88:	01ff9fab          	bn.sub         w31, w31, w31
     c8c:	81ff9fab          	bn.sub         w31, w31, w31, FG1
     c90:	00060113          	addi	x2,x12,0
     c94:	00068193          	addi	x3,x13,0
     c98:	00070213          	addi	x4,x14,0
     c9c:	008f007b          	loop           x30, 9
     ca0:	0141c00b          	bn.lid         x20, 0(x3)
     ca4:	0152410b          	bn.lid         x21, 0(x4++)
     ca8:	018aaafb          	bn.and         w21, w21, w24
     cac:	015a2a2b          	bn.addc        w20, w20, w21
     cb0:	0151410b          	bn.lid         x21, 0(x2++)
     cb4:	018aaafb          	bn.and         w21, w21, w24
     cb8:	01aaaafb          	bn.and         w21, w21, w26
     cbc:	815a3a2b          	bn.subb        w20, w20, w21, FG1
     cc0:	0141d10b          	bn.sid         x20, 0(x3++)
     cc4:	00060113          	addi	x2,x12,0
     cc8:	00068193          	addi	x3,x13,0
     ccc:	00070213          	addi	x4,x14,0
     cd0:	008f007b          	loop           x30, 9
     cd4:	0142400b          	bn.lid         x20, 0(x4)
     cd8:	0151c10b          	bn.lid         x21, 0(x3++)
     cdc:	019aaafb          	bn.and         w21, w21, w25
     ce0:	015a2a2b          	bn.addc        w20, w20, w21
     ce4:	0151410b          	bn.lid         x21, 0(x2++)
     ce8:	019aaafb          	bn.and         w21, w21, w25
     cec:	01aaaafb          	bn.and         w21, w21, w26
     cf0:	815a3a2b          	bn.subb        w20, w20, w21, FG1
     cf4:	0142510b          	bn.sid         x20, 0(x4++)
     cf8:	81fb4b7b          	bn.or          w22, w22, w31, FG1
     cfc:	016ffbfb          	bn.rshi        w23, w31, w22 >> 1
     d00:	857b0b0b          	bn.sel         w22, w22, w23, FG1.l
     d04:	01f05bfb          	bn.not         w23, w31
     d08:	0146c00b          	bn.lid         x20, 0(x13)
     d0c:	01ba4a7b          	bn.or          w20, w20, w27
     d10:	857f8b8b          	bn.sel         w23, w31, w23, FG1.l
     d14:	05fb8b8b          	bn.sel         w23, w23, w31, l
     d18:	00007c0b          	bn.wsrr        w24, mod
     d1c:	017c2c7b          	bn.and         w24, w24, w23
     d20:	018d8dab          	bn.add         w27, w27, w24
     d24:	01bffc7b          	bn.rshi        w24, w31, w27 >> 1
     d28:	858d8d8b          	bn.sel         w27, w27, w24, FG1.l
     d2c:	01ff9fab          	bn.sub         w31, w31, w31
     d30:	00060113          	addi	x2,x12,0
     d34:	00068193          	addi	x3,x13,0
     d38:	004f007b          	loop           x30, 5
     d3c:	0141c00b          	bn.lid         x20, 0(x3)
     d40:	0151410b          	bn.lid         x21, 0(x2++)
     d44:	017aaafb          	bn.and         w21, w21, w23
     d48:	015a2a2b          	bn.addc        w20, w20, w21
     d4c:	0141d10b          	bn.sid         x20, 0(x3++)
     d50:	01ffabab          	bn.addc        w23, w31, w31
     d54:	00068193          	addi	x3,x13,0
     d58:	094000ef          	jal	x1,dec <_otbn_local_app_rsa_keygen_bignum_rshift1_if_not_fg1L>
     d5c:	0147c00b          	bn.lid         x20, 0(x15)
     d60:	81fa4a7b          	bn.or          w20, w20, w31, FG1
     d64:	00078193          	addi	x3,x15,0
     d68:	000feb8b          	bn.mov         w23, w31
     d6c:	080000ef          	jal	x1,dec <_otbn_local_app_rsa_keygen_bignum_rshift1_if_not_fg1L>
     d70:	01f05bfb          	bn.not         w23, w31
     d74:	0147400b          	bn.lid         x20, 0(x14)
     d78:	01ca4a7b          	bn.or          w20, w20, w28
     d7c:	857f8b8b          	bn.sel         w23, w31, w23, FG1.l
     d80:	05fb8b8b          	bn.sel         w23, w23, w31, l
     d84:	00007c0b          	bn.wsrr        w24, mod
     d88:	017c2c7b          	bn.and         w24, w24, w23
     d8c:	018e0e2b          	bn.add         w28, w28, w24
     d90:	01cffc7b          	bn.rshi        w24, w31, w28 >> 1
     d94:	858e0e0b          	bn.sel         w28, w28, w24, FG1.l
     d98:	01ff9fab          	bn.sub         w31, w31, w31
     d9c:	00060113          	addi	x2,x12,0
     da0:	00070193          	addi	x3,x14,0
     da4:	004f007b          	loop           x30, 5
     da8:	0141c00b          	bn.lid         x20, 0(x3)
     dac:	0151410b          	bn.lid         x21, 0(x2++)
     db0:	017aaafb          	bn.and         w21, w21, w23
     db4:	015a2a2b          	bn.addc        w20, w20, w21
     db8:	0141d10b          	bn.sid         x20, 0(x3++)
     dbc:	01ffabab          	bn.addc        w23, w31, w31
     dc0:	00070193          	addi	x3,x14,0
     dc4:	028000ef          	jal	x1,dec <_otbn_local_app_rsa_keygen_bignum_rshift1_if_not_fg1L>
     dc8:	00000013          	addi	x0,x0,0
     dcc:	001fcbab          	bn.addi        w23, w31, 1
     dd0:	017b100b          	bn.cmp         w22, w23
     dd4:	7c002173          	csrrs	x2,0x7c0,x0
     dd8:	00315113          	srli	x2,x2,0x3
     ddc:	00117113          	andi	x2,x2,1
     de0:	00011463          	bne	x2,x0,de8 <_otbn_local_app_rsa_keygen__modinv_f4_u_ok>
     de4:	c0001073          	unimp

00000de8 <_otbn_local_app_rsa_keygen__modinv_f4_u_ok>:
     de8:	00008067          	jalr	x0,0(x1)

00000dec <_otbn_local_app_rsa_keygen_bignum_rshift1_if_not_fg1L>:
     dec:	00100113          	addi	x2,x0,1
     df0:	402f0133          	sub	x2,x30,x2
     df4:	02018213          	addi	x4,x3,32
     df8:	0041007b          	loop           x2, 5
     dfc:	0141c00b          	bn.lid         x20, 0(x3)
     e00:	0152410b          	bn.lid         x21, 0(x4++)
     e04:	014afafb          	bn.rshi        w21, w21, w20 >> 1
     e08:	855a0a0b          	bn.sel         w20, w20, w21, FG1.l
     e0c:	0141d10b          	bn.sid         x20, 0(x3++)
     e10:	0141c00b          	bn.lid         x20, 0(x3)
     e14:	014bfafb          	bn.rshi        w21, w23, w20 >> 1
     e18:	855a0a8b          	bn.sel         w21, w20, w21, FG1.l
     e1c:	0151d00b          	bn.sid         x21, 0(x3)
     e20:	00008067          	jalr	x0,0(x1)

00000e24 <_otbn_local_app_rsa_keygen_generate_p>:
     e24:	009f1213          	slli	x4,x30,0x9
     e28:	00221293          	slli	x5,x4,0x2
     e2c:	00520233          	add	x4,x4,x5

00000e30 <_otbn_local_app_rsa_keygen__generate_p_retry>:
     e30:	00021463          	bne	x4,x0,e38 <_otbn_local_app_rsa_keygen__generate_p_counter_nonzero>
     e34:	c0001073          	unimp

00000e38 <_otbn_local_app_rsa_keygen__generate_p_counter_nonzero>:
     e38:	00100293          	addi	x5,x0,1
     e3c:	40520233          	sub	x4,x4,x5
     e40:	00001837          	lui	x16,0x1
     e44:	c0080813          	addi	x16,x16,-1024 # c00 <_otbn_local_app_rsa_keygen_modinv_f4+0x68>
     e48:	148000ef          	jal	x1,f90 <_otbn_local_app_rsa_keygen_generate_prime_candidate>
     e4c:	06c000ef          	jal	x1,eb8 <_otbn_local_app_rsa_keygen_check_p>
     e50:	01f05a7b          	bn.not         w20, w31
     e54:	018a100b          	bn.cmp         w20, w24
     e58:	7c002173          	csrrs	x2,0x7c0,x0
     e5c:	00315113          	srli	x2,x2,0x3
     e60:	00117113          	andi	x2,x2,1
     e64:	fc0106e3          	beq	x2,x0,e30 <_otbn_local_app_rsa_keygen__generate_p_retry>
     e68:	00008067          	jalr	x0,0(x1)

00000e6c <_otbn_local_app_rsa_keygen_generate_q>:
     e6c:	009f1213          	slli	x4,x30,0x9
     e70:	00221293          	slli	x5,x4,0x2
     e74:	00520233          	add	x4,x4,x5
     e78:	00121213          	slli	x4,x4,0x1

00000e7c <_otbn_local_app_rsa_keygen__generate_q_retry>:
     e7c:	00021463          	bne	x4,x0,e84 <_otbn_local_app_rsa_keygen__generate_q_counter_nonzero>
     e80:	c0001073          	unimp

00000e84 <_otbn_local_app_rsa_keygen__generate_q_counter_nonzero>:
     e84:	00100293          	addi	x5,x0,1
     e88:	40520233          	sub	x4,x4,x5
     e8c:	00001837          	lui	x16,0x1
     e90:	d0080813          	addi	x16,x16,-768 # d00 <_otbn_local_app_rsa_keygen_modinv_f4+0x168>
     e94:	0fc000ef          	jal	x1,f90 <_otbn_local_app_rsa_keygen_generate_prime_candidate>
     e98:	0a4000ef          	jal	x1,f3c <_otbn_local_app_rsa_keygen_check_q>
     e9c:	01f05a7b          	bn.not         w20, w31
     ea0:	018a100b          	bn.cmp         w20, w24
     ea4:	7c002173          	csrrs	x2,0x7c0,x0
     ea8:	00315113          	srli	x2,x2,0x3
     eac:	00117113          	andi	x2,x2,1
     eb0:	fc0106e3          	beq	x2,x0,e7c <_otbn_local_app_rsa_keygen__generate_q_retry>
     eb4:	00008067          	jalr	x0,0(x1)

00000eb8 <_otbn_local_app_rsa_keygen_check_p>:
     eb8:	01f05c7b          	bn.not         w24, w31
     ebc:	0148400b          	bn.lid         x20, 0(x16)
     ec0:	401a4a2b          	bn.subi        w20, w20, 1
     ec4:	0148500b          	bn.sid         x20, 0(x16)
     ec8:	10c000ef          	jal	x1,fd4 <_otbn_local_app_rsa_keygen_relprime_f4>
     ecc:	01fb0b2b          	bn.add         w22, w22, w31
     ed0:	078f8c0b          	bn.sel         w24, w31, w24, z
     ed4:	7c002173          	csrrs	x2,0x7c0,x0
     ed8:	00315113          	srli	x2,x2,0x3
     edc:	00117113          	andi	x2,x2,1
     ee0:	04011a63          	bne	x2,x0,f34 <_otbn_local_app_rsa_keygen__check_prime_fail>
     ee4:	0148400b          	bn.lid         x20, 0(x16)
     ee8:	001a4a2b          	bn.addi        w20, w20, 1
     eec:	0148500b          	bn.sid         x20, 0(x16)
     ef0:	000008b7          	lui	x17,0x0
     ef4:	60088893          	addi	x17,x17,1536 # 600 <_otbn_local_app_rsa_keygen_mul256_w30xw25+0x34>
     ef8:	00000937          	lui	x18,0x0
     efc:	62090913          	addi	x18,x18,1568 # 620 <_otbn_local_app_rsa_keygen_mul256_w30xw2+0x10>
     f00:	869ff0ef          	jal	x1,768 <_otbn_local_app_rsa_keygen_modload>
     f04:	00001737          	lui	x14,0x1
     f08:	e0070713          	addi	x14,x14,-512 # e00 <_otbn_local_app_rsa_keygen_bignum_rshift1_if_not_fg1L+0x14>
     f0c:	10000113          	addi	x2,x0,256
     f10:	002707b3          	add	x15,x14,x2
     f14:	00400513          	addi	x10,x0,4
     f18:	01e51463          	bne	x10,x30,f20 <_otbn_local_app_rsa_keygen__check_p_num_rounds_done>
     f1c:	00150513          	addi	x10,x10,1

00000f20 <_otbn_local_app_rsa_keygen__check_p_num_rounds_done>:
     f20:	86dff0ef          	jal	x1,78c <_otbn_local_app_rsa_keygen_miller_rabin>
     f24:	01400a13          	addi	x20,x0,20
     f28:	01500a93          	addi	x21,x0,21
     f2c:	000aec0b          	bn.mov         w24, w21
     f30:	00008067          	jalr	x0,0(x1)

00000f34 <_otbn_local_app_rsa_keygen__check_prime_fail>:
     f34:	018c1c2b          	bn.sub         w24, w24, w24
     f38:	00008067          	jalr	x0,0(x1)

00000f3c <_otbn_local_app_rsa_keygen_check_q>:
     f3c:	01ff9fab          	bn.sub         w31, w31, w31
     f40:	81ff9fab          	bn.sub         w31, w31, w31, FG1
     f44:	000013b7          	lui	x7,0x1
     f48:	c0038393          	addi	x7,x7,-1024 # c00 <_otbn_local_app_rsa_keygen_modinv_f4+0x68>
     f4c:	00001437          	lui	x8,0x1
     f50:	d0040413          	addi	x8,x8,-768 # d00 <_otbn_local_app_rsa_keygen_modinv_f4+0x168>
     f54:	003f007b          	loop           x30, 4
     f58:	0143c10b          	bn.lid         x20, 0(x7++)
     f5c:	0154410b          	bn.lid         x21, 0(x8++)
     f60:	015a3b2b          	bn.subb        w22, w20, w21
     f64:	814abbab          	bn.subb        w23, w21, w20, FG1
     f68:	016b8a0b          	bn.sel         w20, w23, w22, c
     f6c:	9d4fba7b          	bn.rshi        w20, w31, w20 >> 156
     f70:	000a4a2b          	bn.addi        w20, w20, 0
     f74:	7c002173          	csrrs	x2,0x7c0,x0
     f78:	00315113          	srli	x2,x2,0x3
     f7c:	00117113          	andi	x2,x2,1
     f80:	fa011ae3          	bne	x2,x0,f34 <_otbn_local_app_rsa_keygen__check_prime_fail>
     f84:	00001837          	lui	x16,0x1
     f88:	d0080813          	addi	x16,x16,-768 # d00 <_otbn_local_app_rsa_keygen_modinv_f4+0x168>
     f8c:	f2dff06f          	jal	x0,eb8 <_otbn_local_app_rsa_keygen_check_p>

00000f90 <_otbn_local_app_rsa_keygen_generate_prime_candidate>:
     f90:	00080113          	addi	x2,x16,0
     f94:	003f007b          	loop           x30, 4
     f98:	00107a0b          	bn.wsrr        w20, rnd
     f9c:	00207a8b          	bn.wsrr        w21, urnd
     fa0:	015a6a7b          	bn.xor         w20, w20, w21
     fa4:	0141510b          	bn.sid         x20, 0(x2++)
     fa8:	0148400b          	bn.lid         x20, 0(x16)
     fac:	007fcaab          	bn.addi        w21, w31, 7
     fb0:	015a4a7b          	bn.or          w20, w20, w21
     fb4:	0148500b          	bn.sid         x20, 0(x16)
     fb8:	005f9193          	slli	x3,x31,0x5
     fbc:	00380133          	add	x2,x16,x3
     fc0:	0141400b          	bn.lid         x20, 0(x2)
     fc4:	0c0fcaab          	bn.addi        w21, w31, 192
     fc8:	3f5a4a7b          	bn.or          w20, w20, w21 << 248
     fcc:	0141500b          	bn.sid         x20, 0(x2)
     fd0:	00008067          	jalr	x0,0(x1)

00000fd4 <_otbn_local_app_rsa_keygen_relprime_f4>:
     fd4:	001fcb2b          	bn.addi        w22, w31, 1
     fd8:	056b0b2b          	bn.add         w22, w22, w22 << 16
     fdc:	800b700b          	bn.wsrw        mod, w22
     fe0:	01600b13          	addi	x22,x0,22
     fe4:	00080113          	addi	x2,x16,0
     fe8:	000fcbab          	bn.addi        w23, w31, 0
     fec:	001f007b          	loop           x30, 2
     ff0:	0161410b          	bn.lid         x22, 0(x2++)
     ff4:	016babab          	bn.addc        w23, w23, w22
     ff8:	81fbbb7b          	bn.rshi        w22, w23, w31 >> 128
     ffc:	816fbb7b          	bn.rshi        w22, w31, w22 >> 128
    1000:	617b2bab          	bn.addc        w23, w22, w23 >> 128
    1004:	41fbbb7b          	bn.rshi        w22, w23, w31 >> 64
    1008:	c16fbb7b          	bn.rshi        w22, w31, w22 >> 192
    100c:	517b0bab          	bn.add         w23, w22, w23 >> 64
    1010:	21fbbb7b          	bn.rshi        w22, w23, w31 >> 32
    1014:	e16fbb7b          	bn.rshi        w22, w31, w22 >> 224
    1018:	497b0bab          	bn.add         w23, w22, w23 >> 32
    101c:	11fbbb7b          	bn.rshi        w22, w23, w31 >> 16
    1020:	f16fbb7b          	bn.rshi        w22, w31, w22 >> 240
    1024:	497b0b2b          	bn.add         w22, w22, w23 >> 32
    1028:	01fb5b2b          	bn.addm        w22, w22, w31
    102c:	21fbbbfb          	bn.rshi        w23, w23, w31 >> 32
    1030:	f17fbbfb          	bn.rshi        w23, w31, w23 >> 240
    1034:	417b5b2b          	bn.subm        w22, w22, w23
    1038:	00008067          	jalr	x0,0(x1)

