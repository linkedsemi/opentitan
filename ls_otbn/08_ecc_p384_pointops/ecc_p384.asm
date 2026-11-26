tool_env_var = %s RV32_TOOL_OBJDUMP
configured_tool_path = %s RV32_TOOL_OBJDUMP
objdump = %s /home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump
ls_otbn/08_ecc_p384/ecc_p384.rv32embed.o
architecture: riscv:rv32, flags 0x00000110:
HAS_SYMS, D_PAGED
start address 0x00000000

Program Header:
    LOAD off    0x00001000 vaddr 0x00000000 paddr 0x00004000 align 2**12
         filesz 0x00000f70 memsz 0x00000f70 flags r-x
    LOAD off    0x00002000 vaddr 0x00000000 paddr 0x00008000 align 2**12
         filesz 0x00000140 memsz 0x00000140 flags rw-
Sections:
Idx Name          Size      VMA       LMA       File off  Algn
  0 .rodata.otbn.text 00000f70  00000000  00004000  00001000  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  1 .rodata.otbn.data 00000140  00000000  00008000  00002000  2**5
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
SYMBOL TABLE:
00000000 l    d  .rodata.otbn.text	00000000 .rodata.otbn.text
00000000 l    d  .rodata.otbn.data	00000000 .rodata.otbn.data
00000000 l    df *ABS*	00000000 _otbn_local_app_ecc_p384_ls_otbn/08_ecc_p384/src/main.s
00000200 l       *ABS*	00000000 _otbn_local_app_ecc_p384_CURVE_ID_P384
00000190 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_do_scalar_mult
000001e8 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_do_point_add
0000024c l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_do_double_scalar
000003c0 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_do_curve_init
00000138 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_do_base_mult
00000040 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384__zero_64
00000054 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384__copy_64
00000070 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384__store_aff_proj
000000d0 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384__setup_p384
0000010c l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384__store_result
000003e8 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384__curve_match
000003f0 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384__curve_done
00000000 l    df *ABS*	00000000 _otbn_local_app_ecc_p384_ls_otbn/08_ecc_p384/src/p384_base.s
00000488 l       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_mul448x128
00000000 l    df *ABS*	00000000 _otbn_local_app_ecc_p384_ls_otbn/08_ecc_p384/src/p384_internal_mult.s
00000d78 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_scalar_mult_int_p384
00000618 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_p384_mulmod448x128_n
00000002 g       *ABS*	00000000 _otbn_local_app_ecc_p384_MODE_POINT_ADD
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p384__dmem_data_start
00000005 g       *ABS*	00000000 _otbn_local_app_ecc_p384_MODE_BASE_MULT
000004c8 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_p384_reduce_p
00000f70 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384__imem_end
00000d08 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_store_proj_randomize
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384__imem_start
00000100 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p384_p384_gy
000003f4 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_mul384
00000610 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_p384_mulmod_n
00000608 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_p384_mulmod_p
00000003 g       *ABS*	00000000 _otbn_local_app_ecc_p384_MODE_DOUBLE_SCALAR
00000080 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p384_p384_n
00000004 g       *ABS*	00000000 _otbn_local_app_ecc_p384_MODE_CURVE_INIT
00000040 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p384_p384_p
00000140 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p384__dmem_data_end
00000001 g       *ABS*	00000000 _otbn_local_app_ecc_p384_MODE_SCALAR_MULT
00000554 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_p384_reduce_n
000000c0 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p384_p384_gx
00000000 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_start
00000000 g       .rodata.otbn.data	00000000 _otbn_local_app_ecc_p384_p384_b
00000620 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_proj_add_p384
00000140 g       *ABS*	00000000 _otbn_local_app_ecc_p384__dmem_bss_offset
00000ac4 g       .rodata.otbn.text	00000000 _otbn_local_app_ecc_p384_proj_to_affine_p384
00000320 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_ry
00000d78 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_scalar_mult_int_p384
000003e0 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_scratchpad
00000618 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_mulmod448x128_n
00000002 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_MODE_POINT_ADD
00000000 g       *ABS*	00000000 _otbn_remote_app_ecc_p384__dmem_data_start
000001a0 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_scalar_u
00000005 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_MODE_BASE_MULT
000004c8 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_reduce_p
00000f70 g       *ABS*	00000000 _otbn_remote_app_ecc_p384__imem_end
00000d08 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_store_proj_randomize
00000220 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_py
00000000 g       *ABS*	00000000 _otbn_remote_app_ecc_p384__imem_start
00000100 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_gy
000003f4 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_mul384
00000610 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_mulmod_n
000002e0 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_rx
00000608 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_mulmod_p
00000003 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_MODE_DOUBLE_SCALAR
00000144 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_curve_id
00000080 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_n
00000140 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_mode
00000004 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_MODE_CURVE_INIT
00000160 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_scalar_d
00000040 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_p
00000260 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_qx
00000140 g       *ABS*	00000000 _otbn_remote_app_ecc_p384__dmem_bss_start
00000140 g       *ABS*	00000000 _otbn_remote_app_ecc_p384__dmem_data_end
00000001 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_MODE_SCALAR_MULT
00000360 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_k0
00000148 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_ok
00000554 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_reduce_n
000001e0 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_px
000000c0 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_gx
00000000 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_start
000003a0 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_k1
00000000 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_p384_b
000002a0 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_qy
000006a0 g       *ABS*	00000000 _otbn_remote_app_ecc_p384__dmem_bss_end
00000620 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_proj_add_p384
00000140 g       *ABS*	00000000 _otbn_remote_app_ecc_p384__dmem_bss_offset
00000ac4 g       *ABS*	00000000 _otbn_remote_app_ecc_p384_proj_to_affine_p384
120c82d4 g       *ABS*	00000000 _otbn_remote_app_ecc_p384__checksum


Contents of section .rodata.otbn.text:
 0000 37010000 13010114 03210100 93011000  7........!......
 0010 63003118 93012000 6308311c 93013000  c.1... .c.1...0.
 0020 63063122 93014000 630c3138 93015000  c.1"..@.c.18..P.
 0030 63043110 731000c0 731000c0 731000c0  c.1.s...s...s...
 0040 93010001 7b801100 23200500 13054500  ....{...# ....E.
 0050 67800000 93010001 7b803100 03220500  g.......{.1.."..
 0060 23a04500 13054500 93854500 67800000  #.E...E...E.g...
 0070 13016000 8b402500 0b402502 13018000  ..`..@%..@%.....
 0080 8bc02500 0bc02502 2bc51f00 fbe5b500  ..%...%.+.......
 0090 b7010000 9381013e b381c100 13016000  .......>......`.
 00a0 0bd02100 13017000 0bd02102 13018000  ..!...p...!.....
 00b0 0bd02104 13019000 0bd02106 1301a000  ..!.......!.....
 00c0 0bd02108 1301b000 0bd0210a 67800000  ..!.......!.g...
 00d0 1301a000 b7010000 93810108 8bc02100  ..............!.
 00e0 0bc02102 1301c000 b7010000 93810104  ..!.............
 00f0 8bc02100 0bc02102 370e0000 130e0e00  ..!...!.7.......
 0100 370f0000 130f0f3e 67800000 13019001  7......>g.......
 0110 b7010000 9381012e 8bd02100 0bd02102  ..........!...!.
 0120 1301b001 b7010000 93810132 8bd02100  ...........2..!.
 0130 0bd02102 67800000 fbefff01 37050000  ..!.g.......7...
 0140 13050516 b7050000 93850536 eff09ff0  ...........6....
 0150 37050000 1305053a eff09fee eff05ff7  7......:......_.
 0160 370a0000 130a0a0c b70a0000 938a0a10  7...............
 0170 b7080000 93880836 b7090000 9389093a  .......6.......:
 0180 ef00903f ef001014 eff05ff8 73000000  ...?......_.s...
 0190 fbefff01 37050000 13050516 b7050000  ....7...........
 01a0 93850536 eff01feb 37050000 1305053a  ...6....7......:
 01b0 eff01fe9 eff0dff1 370a0000 130a0a1e  ........7.......
 01c0 b70a0000 938a0a22 b7080000 93880836  .......".......6
 01d0 b7090000 9389093a ef00103a ef00900e  .......:...:....
 01e0 eff0dff2 73000000 fbefff01 eff05fee  ....s........._.
 01f0 37050000 1305051e b7050000 93850522  7.............."
 0200 13060000 eff0dfe6 37050000 13050526  ........7......&
 0210 b7050000 9385052a 1306000c eff05fe5  .......*......_.
 0220 130ba000 930bb000 130c0001 930c1001  ................
 0230 370d0000 130d0d3e 930d0d0c ef00403e  7......>......@>
 0240 ef005008 eff09fec 73000000 fbefff01  ..P.....s.......
 0250 37050000 13050516 b7050000 93850536  7..............6
 0260 eff05fdf 37050000 1305053a eff05fdd  .._.7......:.._.
 0270 eff01fe6 370a0000 130a0a1e b70a0000  ....7...........
 0280 938a0a22 b7080000 93880836 b7090000  ...".......6....
 0290 9389093a ef00502e ef00d002 13019001  ...:..P.........
 02a0 b7010000 93810126 8bd02100 0bd02102  .......&..!...!.
 02b0 1301b001 b7010000 9381012a 8bd02100  ...........*..!.
 02c0 0bd02102 37050000 1305051a b7050000  ..!.7...........
 02d0 93850536 eff01fd8 37050000 1305053a  ...6....7......:
 02e0 eff01fd6 eff0dfde 370a0000 130a0a26  ........7......&
 02f0 b70a0000 938a0a2a b7080000 93880836  .......*.......6
 0300 b7090000 9389093a ef001027 ef00807b  .......:...'...{
 0310 13019001 b7010000 93810126 8bd02100  ...........&..!.
 0320 0bd02102 1301b001 b7010000 9381012a  ..!............*
 0330 8bd02100 0bd02102 37050000 13050526  ..!...!.7......&
 0340 b7050000 9385051e eff0dfd0 37050000  ............7...
 0350 1305052a b7050000 93850522 eff09fcf  ...*......."....
 0360 eff01fd7 37050000 1305051e b7050000  ....7...........
 0370 93850522 13060000 eff09fcf 37050000  ..."........7...
 0380 13050526 b7050000 9385052a 1306000c  ...&.......*....
 0390 eff01fce 130ba000 930bb000 130c0001  ................
 03a0 930c1001 370d0000 130d0d3e 930d0d0c  ....7......>....
 03b0 ef000027 ef000071 eff05fd5 73000000  ...'...q.._.s...
 03c0 37010000 13014114 83210100 13020020  7.....A..!..... 
 03d0 b3814140 37010000 13018114 63860100  ..A@7.......c...
 03e0 23200100 6f00c000 93011000 23203100  # ..o.......# 1.
 03f0 73000000 3b100501 3b200509 3b290543  s...;...; ..;).C
 0400 3b000511 3b00050b 3b000505 3b200519  ;...;...;...; ..
 0410 3b200513 3b20050d 3b290567 3b001501  ; ..; ..;).g;...
 0420 3b00051b 3b000515 3b00050f 3b800501  ;...;...;...;...
 0430 3b201509 3b201503 3b20051d 3b200517  ; ..; ..; ..; ..
 0440 3ba00509 bba90543 3b00150b 3b001505  ;......C;...;...
 0450 3b00051f 3b800511 3b80050b 3b20150d  ;...;...;...; ..
 0460 3b201507 3ba00519 bba90573 3b00150f  ; ..;......s;...
 0470 3b801501 3b80051b 3ba01509 3baa1543  ;...;...;...;..C
 0480 3b8a156b 67800000 3b100501 3b200509  ;..kg...;...; ..
 0490 3b290543 3b00050b 3b000505 3b20050d  ;).C;...;...; ..
 04a0 3b290567 3b00050f 3b800501 3ba00503  ;).g;...;...;...
 04b0 bba90549 3b800505 3b80050b bba9056d  ...I;...;......m
 04c0 3b8aff21 67800000 fb3a3a81 ab8b5a21  ;..!g....::...Z!
 04d0 2bac5f61 ab8b5b19 2b2c5c69 ab9b5b09  +._a..[.+,\i..[.
 04e0 2b3c5c79 7b5bf001 fba96961 2b097901  +<\y{[....ia+.y.
 04f0 aba98901 fbba4f81 ab8b5a21 2bac5f61  ......O...Z!+._a
 0500 ab8b5b19 2b2c5c69 ab9b5b09 2b3c5c79  ..[.+,\i..[.+<\y
 0510 ab897901 2baa8f01 fb3a3a81 ab8b5a21  ..y.+....::...Z!
 0520 2bac5f61 ab8b5b19 2b2c5c69 ab9b5b09  +._a..[.+,\i..[.
 0530 2b3c5c79 fba96961 2b097901 aba98901  +<\y..ia+.y.....
 0540 2b18c900 abb8d900 0b080901 8b881901  +...............
 0550 67800000 fb3a3a81 3b90ea00 3ba0ea08  g....::.;...;...
 0560 bbabea42 3b80ea10 3b80ea0a 3b80ea04  ...B;...;...;...
 0570 3ba0ea12 3ba0ea0c bbabea66 3b80ea14  ;...;......f;...
 0580 3b80ea0e 3bacea36 7b5bf001 fba96961  ;...;..6{[....ia
 0590 2b097901 aba98901 fbba4f81 3b90ea00  +.y.......O.;...
 05a0 3ba0ea08 bbabea42 3b80ea10 3b80ea0a  ;......B;...;...
 05b0 bbabea72 3b8cff21 ab897901 2baa8f01  ...r;..!..y.+...
 05c0 fb3a3a81 3b90ea00 3ba0ea08 bbabea42  .::.;...;......B
 05d0 3b80ea10 3b80ea0a 3b80ea04 3ba0ea12  ;...;...;...;...
 05e0 bbabea6c 3b8cea34 fba96961 2b097901  ...l;..4..ia+.y.
 05f0 aba98901 2b18c900 abb8d900 0b080901  ....+...........
 0600 8b881901 67800000 eff0dfde 6ff0dfeb  ....g.......o...
 0610 eff05fde 6ff01ff4 eff01fe7 6ff09ff3  .._.o.......o...
 0620 0b406d01 0b407d03 0bc08d01 0bc09d03  .@m..@}.........
 0630 eff09ffd 0b600800 8be00800 0b406d05  .....`.......@m.
 0640 0b407d07 0bc08d05 0bc09d07 eff0dffb  .@}.............
 0650 0b610800 8be10800 0b406d09 0b407d0b  .a.......@m..@}.
 0660 0bc08d09 0bc09d0b eff01ffa 0b620800  .............b..
 0670 8be20800 0b406d01 0b407d03 0b408d05  .....@m..@}..@..
 0680 0b409d07 2b080501 aba81501 2b15c800  .@..+.......+...
 0690 abb5d800 0b03a800 8b83b800 0bc06d01  ..............m.
 06a0 0bc07d03 0bc08d05 0bc09d07 2b080501  ..}.........+...
 06b0 aba81501 2b15c800 abb5d800 0b04a800  ....+...........
 06c0 8b84b800 0b650300 8be50300 0b680400  .....e.......h..
 06d0 8be80400 eff05ff3 0b630800 8be30800  ......_..c......
 06e0 2b082000 aba83000 2b15c800 abb5d800  +. ...0.+.......
 06f0 0b04a800 8b84b800 2b188300 abb89300  ........+.......
 0700 2b05c800 aba5d800 0b030501 8b831501  +...............
 0710 0b406d05 0b407d07 0b408d09 0b409d0b  .@m..@}..@...@..
 0720 2b080501 aba81501 2b15c800 abb5d800  +.......+.......
 0730 0b04a800 8b84b800 0bc06d05 0bc07d07  ..........m...}.
 0740 0bc08d09 0bc09d0b 2b080501 aba81501  ........+.......
 0750 2b15c800 abb5d800 8b0ca800 0b8db800  +...............
 0760 0b650400 8be50400 0be80c00 8b680d00  .e...........h..
 0770 eff09fe9 0b640800 8be40800 2b084100  .....d......+.A.
 0780 aba85100 2b15c800 abb5d800 8b0ca800  ..Q.+...........
 0790 0b8db800 2b189401 abb8a401 2b05c800  ....+.......+...
 07a0 aba5d800 0b040501 8b841501 0b406d01  .............@m.
 07b0 0b407d03 0b408d09 0b409d0b 2b080501  .@}..@...@..+...
 07c0 aba81501 2b15c800 abb5d800 8b0ca800  ....+...........
 07d0 0b8db800 0bc06d01 0bc07d03 0bc08d09  ......m...}.....
 07e0 0bc09d0b 2b080501 aba81501 2b15c800  ....+.......+...
 07f0 abb5d800 8b0da800 0b8eb800 0be50c00  ................
 0800 8b650d00 0be80d00 8b680e00 eff0dfdf  .e.......h......
 0810 8b6c0800 0bed0800 2b084000 aba85000  .l......+.@...P.
 0820 2b15c800 abb5d800 8b0da800 0b8eb800  +...............
 0830 2b98bc01 ab38cd01 2b05c800 aba5d800  +....8..+.......
 0840 8b0d0501 0b8e1501 0b406e01 0b407e03  .........@n..@~.
 0850 0b680200 8be80200 eff01fdb 8b6e0800  .h...........n..
 0860 0bef0800 2b98dd01 ab38ee01 2b05c800  ....+....8..+...
 0870 aba5d800 8b0c0501 0b8d1501 2b889c01  ............+...
 0880 ab28ad01 2b15c800 abb5d800 8b0ea800  .(..+...........
 0890 0b8fb800 2b88dc01 ab28ed01 2b15c800  ....+....(..+...
 08a0 abb5d800 8b0ca800 0b8db800 2b189101  ............+...
 08b0 abb8a101 2b05c800 aba5d800 8b0e0501  ....+...........
 08c0 0b8f1501 2b089101 aba8a101 2b15c800  ....+.......+...
 08d0 abb5d800 8b0ca800 0b8db800 0b406e01  .............@n.
 08e0 0b407e03 0be80d00 8b680e00 eff0dfd1  .@~......h......
 08f0 8b6d0800 0bee0800 2b084200 aba85200  .m......+.B...R.
 0900 2b15c800 abb5d800 0b01a800 8b81b800  +...............
 0910 2b084100 aba85100 2b15c800 abb5d800  +.A...Q.+.......
 0920 0b02a800 8b82b800 2b984d00 ab385e00  ........+.M..8^.
 0930 2b05c800 aba5d800 8b0d0501 0b8e1501  +...............
 0940 2b980d00 ab381e00 2b05c800 aba5d800  +....8..+.......
 0950 8b0d0501 0b8e1501 2b88bd01 ab28ce01  ........+....(..
 0960 2b15c800 abb5d800 0b01a800 8b81b800  +...............
 0970 2b08b101 aba8c101 2b15c800 abb5d800  +.......+.......
 0980 8b0da800 0b8eb800 2b080000 aba81000  ........+.......
 0990 2b15c800 abb5d800 0b01a800 8b81b800  +...............
 09a0 2b080100 aba81100 2b15c800 abb5d800  +.......+.......
 09b0 0b00a800 8b80b800 2b184000 abb85000  ........+.@...P.
 09c0 2b05c800 aba5d800 0b000501 8b801501  +...............
 09d0 0b650400 8be50400 0be80d00 8b680e00  .e...........h..
 09e0 eff09fc2 0b610800 8be10800 0b650000  .....a.......e..
 09f0 8be50000 0be80d00 8b680e00 eff0dfc0  .........h......
 0a00 0b620800 8be20800 0be50c00 8b650d00  .b...........e..
 0a10 0be80e00 8b680f00 eff01fbf 8b6d0800  .....h.......m..
 0a20 0bee0800 2b884d00 ab285e00 2b15c800  ....+.M..(^.+...
 0a30 abb5d800 8b0da800 0b8eb800 0b650300  .............e..
 0a40 8be50300 0be80c00 8b680d00 eff0dfbb  .........h......
 0a50 8b6c0800 0bed0800 2b982c00 ab383d00  .l......+.,..8=.
 0a60 2b05c800 aba5d800 8b0c0501 0b8d1501  +...............
 0a70 0b650400 8be50400 0be80e00 8b680f00  .e...........h..
 0a80 eff09fb8 8b6e0800 0bef0800 0b650300  .....n.......e..
 0a90 8be50300 0b680000 8be80000 eff0dfb6  .....h..........
 0aa0 0b610800 8be10800 2b882e00 ab283f00  .a......+....(?.
 0ab0 2b15c800 abb5d800 8b0ea800 0b8fb800  +...............
 0ac0 67800000 0be50e00 8b650f00 0be80e00  g........e......
 0ad0 8b680f00 eff05fb3 0be50e00 8b650f00  .h...._......e..
 0ae0 eff09fb2 0b650800 8be50800 eff0dfb1  .....e..........
 0af0 0be50e00 8b650f00 eff01fb1 0b600800  .....e.......`..
 0b00 8be00800 fb113000 0b650800 8be50800  ......0..e......
 0b10 eff09faf 13000000 0b650000 8be50000  .........e......
 0b20 eff09fae 0b610800 8be10800 7b133000  .....a......{.0.
 0b30 0b650800 8be50800 eff01fad 13000000  .e..............
 0b40 0b650100 8be50100 eff01fac 0b620800  .e...........b..
 0b50 8be20800 7b163000 0b650800 8be50800  ....{.0..e......
 0b60 eff09faa 13000000 0b650200 8be50200  .........e......
 0b70 eff09fa9 7b133000 0b650800 8be50800  ....{.0..e......
 0b80 eff09fa8 13000000 0b650100 8be50100  .........e......
 0b90 eff09fa7 0b610800 8be10800 0b650800  .....a.......e..
 0ba0 8be50800 eff05fa6 0be50e00 8b650f00  ......_......e..
 0bb0 eff09fa5 0b630800 8be30800 0b650800  .....c.......e..
 0bc0 8be50800 eff05fa4 0be50e00 8b650f00  ......_......e..
 0bd0 eff09fa3 8b640800 0be40800 fb1f3000  .....d........0.
 0be0 0b650800 8be50800 eff01fa2 13000000  .e..............
 0bf0 0b650300 8be50300 eff01fa1 0b630800  .e...........c..
 0c00 8be30800 fb9f3000 0b650800 8be50800  ......0..e......
 0c10 eff09f9f 13000000 0b650300 8be50300  .........e......
 0c20 eff09f9e 0b630800 8be30800 7b9f3100  .....c......{.1.
 0c30 0b650800 8be50800 eff01f9d 13000000  .e..............
 0c40 0b650300 8be50300 eff01f9c fb113000  .e............0.
 0c50 0b650800 8be50800 eff01f9b 13000000  .e..............
 0c60 0b650000 8be50000 eff01f9a fb903000  .e............0.
 0c70 0b650800 8be50800 eff01f99 13000000  .e..............
 0c80 0be50400 8b650400 eff01f98 7b1f3100  .....e......{.1.
 0c90 0b650800 8be50800 eff01f97 13000000  .e..............
 0ca0 0b650100 8be50100 eff01f96 7b113000  .e..........{.0.
 0cb0 0b650800 8be50800 eff01f95 13000000  .e..............
 0cc0 0be50e00 8b650f00 eff01f94 0b600800  .....e.......`..
 0cd0 8be00800 0be50c00 8b650d00 eff0df92  .........e......
 0ce0 8b6c0800 0bed0800 0be50d00 8b650e00  .l...........e..
 0cf0 0b680000 8be80000 eff01f91 8b6d0800  .h...........m..
 0d00 0bee0800 67800000 2bc11f00 abc10f00  ....g...+.......
 0d10 fbb13f80 2b15c100 abb5d100 0b01a100  ..?.+...........
 0d20 8b81b100 0b650100 8be50100 1305a000  .....e..........
 0d30 9305b000 0b50a908 0b50b90a 13060001  .....P...P......
 0d40 93061001 0b40ca00 0b40da02 eff0df8b  .....@...@......
 0d50 0b50c900 0b50d902 0bc0ca00 0bc0da02  .P...P..........
 0d60 0b650100 8be50100 eff01f8a 0b50c904  .e...........P..
 0d70 0b50d906 67800000 130ba000 930bb000  .P..g...........
 0d80 130c0001 930c1001 13010000 8bc02800  ..............(.
 0d90 8bc02802 8bc02900 8bc02902 fbb000c0  ..(...)...).....
 0da0 7b30f0c1 fbb121c0 7b31f1c1 13010000  {0....!.{1......
 0db0 8b502f0c 8b502f0e 8b502f1c 8b502f1e  .P/..P/..P/..P/.
 0dc0 13090f00 eff05ff4 b30d0f00 330d0f00  ......_.....3...
 0dd0 eff01f85 13019001 8b502f10 8b502f12  .........P/..P/.
 0de0 8b502f14 8b502f16 8b502f18 8b502f1a  .P/..P/..P/..P/.
 0df0 130d0f20 1301e001 2bcf1f00 8b502d04  ... ....+....P-.
 0e00 0b502d00 0b502d02 0b502d06 0b502d08  .P-..P-..P-..P-.
 0e10 0b502d0a 7b104705 b30d0d00 eff05f80  .P-.{.G......._.
 0e20 13019001 8b502d00 8b502d02 8b502d04  .....P-..P-..P-.
 0e30 8b502d06 8b502d08 8b502d0a 13010000  .P-..P-..P-.....
 0e40 8b402f0e 0b402f1e 7b641000 f321007c  .@/..@/.{d...!.|
 0e50 93c1f1ff 93f12100 939d7100 b38ded01  ......!...q.....
 0e60 eff09fea eff0cffb 13010000 8b402f0c  .............@/.
 0e70 8b402f0e 8b402f1c 8b402f1e 7bc43000  .@/..@/..@/.{.0.
 0e80 13014000 8b402d00 8b402d02 8b402d04  ..@..@-..@-..@-.
 0e90 8b402d06 8b402d08 8b402d0a 8b8c4c02  .@-..@-..@-...L.
 0ea0 0b0d5d02 8b8d6d02 0b0e7e02 8b8e8e02  ..]...m...~.....
 0eb0 0b0f9f02 13019001 8b502d00 8b502d02  .........P-..P-.
 0ec0 8b502d04 8b502d06 8b502d08 8b502d0a  .P-..P-..P-..P-.
 0ed0 2b000000 aba01000 2b012100 aba13100  +.......+.!...1.
 0ee0 13010000 8b502f0c 8b502f0e 8b502f1c  .....P/..P/..P/.
 0ef0 8b502f1e 2bc11f00 abc10f00 fbb13f80  .P/.+.........?.
 0f00 2b15c100 abb5d100 0b01a100 8b81b100  +...............
 0f10 13010001 93011001 0b650100 8be50100  .........e......
 0f20 0b402f10 0b403f12 eff00fee 0b502f10  .@/..@?......P/.
 0f30 0b503f12 0b650100 8be50100 0b402f14  .P?..e.......@/.
 0f40 0b403f16 eff04fec 0b502f14 0b503f16  .@?...O..P/..P?.
 0f50 0b650100 8be50100 0b402f18 0b403f1a  .e.......@/..@?.
 0f60 eff08fea 0b502f18 0b503f1a 67800000  .....P/..P?.g...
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

Disassembly of section .rodata.otbn.text:

00000000 <_otbn_local_app_ecc_p384__imem_start>:
   0:	00000137          	lui	x2,0x0
   4:	14010113          	addi	x2,x2,320 # 140 <_otbn_local_app_ecc_p384__dmem_bss_offset>
   8:	00012103          	lw	x2,0(x2)
   c:	00100193          	addi	x3,x0,1
  10:	18310063          	beq	x2,x3,190 <_otbn_local_app_ecc_p384_do_scalar_mult>
  14:	00200193          	addi	x3,x0,2
  18:	1c310863          	beq	x2,x3,1e8 <_otbn_local_app_ecc_p384_do_point_add>
  1c:	00300193          	addi	x3,x0,3
  20:	22310663          	beq	x2,x3,24c <_otbn_local_app_ecc_p384_do_double_scalar>
  24:	00400193          	addi	x3,x0,4
  28:	38310c63          	beq	x2,x3,3c0 <_otbn_local_app_ecc_p384_do_curve_init>
  2c:	00500193          	addi	x3,x0,5
  30:	10310463          	beq	x2,x3,138 <_otbn_local_app_ecc_p384_do_base_mult>
  34:	c0001073          	unimp
  38:	c0001073          	unimp
  3c:	c0001073          	unimp

00000040 <_otbn_local_app_ecc_p384__zero_64>:
  40:	01000193          	addi	x3,x0,16
  44:	0011807b          	loop           x3, 2
  48:	00052023          	sw	x0,0(x10)
  4c:	00450513          	addi	x10,x10,4
  50:	00008067          	jalr	x0,0(x1)

00000054 <_otbn_local_app_ecc_p384__copy_64>:
  54:	01000193          	addi	x3,x0,16
  58:	0031807b          	loop           x3, 4
  5c:	00052203          	lw	x4,0(x10)
  60:	0045a023          	sw	x4,0(x11)
  64:	00450513          	addi	x10,x10,4
  68:	00458593          	addi	x11,x11,4
  6c:	00008067          	jalr	x0,0(x1)

00000070 <_otbn_local_app_ecc_p384__store_aff_proj>:
  70:	00600113          	addi	x2,x0,6
  74:	0025408b          	bn.lid         x2++, 0(x10)
  78:	0225400b          	bn.lid         x2, 32(x10)
  7c:	00800113          	addi	x2,x0,8
  80:	0025c08b          	bn.lid         x2++, 0(x11)
  84:	0225c00b          	bn.lid         x2, 32(x11)
  88:	001fc52b          	bn.addi        w10, w31, 1
  8c:	00b5e5fb          	bn.xor         w11, w11, w11
  90:	000001b7          	lui	x3,0x0
  94:	3e018193          	addi	x3,x3,992 # 3e0 <_otbn_remote_app_ecc_p384_scratchpad>
  98:	00c181b3          	add	x3,x3,x12
  9c:	00600113          	addi	x2,x0,6
  a0:	0021d00b          	bn.sid         x2, 0(x3)
  a4:	00700113          	addi	x2,x0,7
  a8:	0221d00b          	bn.sid         x2, 32(x3)
  ac:	00800113          	addi	x2,x0,8
  b0:	0421d00b          	bn.sid         x2, 64(x3)
  b4:	00900113          	addi	x2,x0,9
  b8:	0621d00b          	bn.sid         x2, 96(x3)
  bc:	00a00113          	addi	x2,x0,10
  c0:	0821d00b          	bn.sid         x2, 128(x3)
  c4:	00b00113          	addi	x2,x0,11
  c8:	0a21d00b          	bn.sid         x2, 160(x3)
  cc:	00008067          	jalr	x0,0(x1)

000000d0 <_otbn_local_app_ecc_p384__setup_p384>:
  d0:	00a00113          	addi	x2,x0,10
  d4:	000001b7          	lui	x3,0x0
  d8:	08018193          	addi	x3,x3,128 # 80 <_otbn_local_app_ecc_p384_p384_n>
  dc:	0021c08b          	bn.lid         x2++, 0(x3)
  e0:	0221c00b          	bn.lid         x2, 32(x3)
  e4:	00c00113          	addi	x2,x0,12
  e8:	000001b7          	lui	x3,0x0
  ec:	04018193          	addi	x3,x3,64 # 40 <_otbn_local_app_ecc_p384__zero_64>
  f0:	0021c08b          	bn.lid         x2++, 0(x3)
  f4:	0221c00b          	bn.lid         x2, 32(x3)
  f8:	00000e37          	lui	x28,0x0
  fc:	000e0e13          	addi	x28,x28,0 # 0 <_otbn_local_app_ecc_p384__imem_start>
 100:	00000f37          	lui	x30,0x0
 104:	3e0f0f13          	addi	x30,x30,992 # 3e0 <_otbn_remote_app_ecc_p384_scratchpad>
 108:	00008067          	jalr	x0,0(x1)

0000010c <_otbn_local_app_ecc_p384__store_result>:
 10c:	01900113          	addi	x2,x0,25
 110:	000001b7          	lui	x3,0x0
 114:	2e018193          	addi	x3,x3,736 # 2e0 <_otbn_remote_app_ecc_p384_rx>
 118:	0021d08b          	bn.sid         x2++, 0(x3)
 11c:	0221d00b          	bn.sid         x2, 32(x3)
 120:	01b00113          	addi	x2,x0,27
 124:	000001b7          	lui	x3,0x0
 128:	32018193          	addi	x3,x3,800 # 320 <_otbn_remote_app_ecc_p384_ry>
 12c:	0021d08b          	bn.sid         x2++, 0(x3)
 130:	0221d00b          	bn.sid         x2, 32(x3)
 134:	00008067          	jalr	x0,0(x1)

00000138 <_otbn_local_app_ecc_p384_do_base_mult>:
 138:	01ffeffb          	bn.xor         w31, w31, w31
 13c:	00000537          	lui	x10,0x0
 140:	16050513          	addi	x10,x10,352 # 160 <_otbn_remote_app_ecc_p384_scalar_d>
 144:	000005b7          	lui	x11,0x0
 148:	36058593          	addi	x11,x11,864 # 360 <_otbn_remote_app_ecc_p384_k0>
 14c:	f09ff0ef          	jal	x1,54 <_otbn_local_app_ecc_p384__copy_64>
 150:	00000537          	lui	x10,0x0
 154:	3a050513          	addi	x10,x10,928 # 3a0 <_otbn_remote_app_ecc_p384_k1>
 158:	ee9ff0ef          	jal	x1,40 <_otbn_local_app_ecc_p384__zero_64>
 15c:	f75ff0ef          	jal	x1,d0 <_otbn_local_app_ecc_p384__setup_p384>
 160:	00000a37          	lui	x20,0x0
 164:	0c0a0a13          	addi	x20,x20,192 # c0 <_otbn_local_app_ecc_p384_p384_gx>
 168:	00000ab7          	lui	x21,0x0
 16c:	100a8a93          	addi	x21,x21,256 # 100 <_otbn_local_app_ecc_p384_p384_gy>
 170:	000008b7          	lui	x17,0x0
 174:	36088893          	addi	x17,x17,864 # 360 <_otbn_remote_app_ecc_p384_k0>
 178:	000009b7          	lui	x19,0x0
 17c:	3a098993          	addi	x19,x19,928 # 3a0 <_otbn_remote_app_ecc_p384_k1>
 180:	3f9000ef          	jal	x1,d78 <_otbn_local_app_ecc_p384_scalar_mult_int_p384>
 184:	141000ef          	jal	x1,ac4 <_otbn_local_app_ecc_p384_proj_to_affine_p384>
 188:	f85ff0ef          	jal	x1,10c <_otbn_local_app_ecc_p384__store_result>
 18c:	00000073          	ecall

00000190 <_otbn_local_app_ecc_p384_do_scalar_mult>:
 190:	01ffeffb          	bn.xor         w31, w31, w31
 194:	00000537          	lui	x10,0x0
 198:	16050513          	addi	x10,x10,352 # 160 <_otbn_remote_app_ecc_p384_scalar_d>
 19c:	000005b7          	lui	x11,0x0
 1a0:	36058593          	addi	x11,x11,864 # 360 <_otbn_remote_app_ecc_p384_k0>
 1a4:	eb1ff0ef          	jal	x1,54 <_otbn_local_app_ecc_p384__copy_64>
 1a8:	00000537          	lui	x10,0x0
 1ac:	3a050513          	addi	x10,x10,928 # 3a0 <_otbn_remote_app_ecc_p384_k1>
 1b0:	e91ff0ef          	jal	x1,40 <_otbn_local_app_ecc_p384__zero_64>
 1b4:	f1dff0ef          	jal	x1,d0 <_otbn_local_app_ecc_p384__setup_p384>
 1b8:	00000a37          	lui	x20,0x0
 1bc:	1e0a0a13          	addi	x20,x20,480 # 1e0 <_otbn_remote_app_ecc_p384_px>
 1c0:	00000ab7          	lui	x21,0x0
 1c4:	220a8a93          	addi	x21,x21,544 # 220 <_otbn_remote_app_ecc_p384_py>
 1c8:	000008b7          	lui	x17,0x0
 1cc:	36088893          	addi	x17,x17,864 # 360 <_otbn_remote_app_ecc_p384_k0>
 1d0:	000009b7          	lui	x19,0x0
 1d4:	3a098993          	addi	x19,x19,928 # 3a0 <_otbn_remote_app_ecc_p384_k1>
 1d8:	3a1000ef          	jal	x1,d78 <_otbn_local_app_ecc_p384_scalar_mult_int_p384>
 1dc:	0e9000ef          	jal	x1,ac4 <_otbn_local_app_ecc_p384_proj_to_affine_p384>
 1e0:	f2dff0ef          	jal	x1,10c <_otbn_local_app_ecc_p384__store_result>
 1e4:	00000073          	ecall

000001e8 <_otbn_local_app_ecc_p384_do_point_add>:
 1e8:	01ffeffb          	bn.xor         w31, w31, w31
 1ec:	ee5ff0ef          	jal	x1,d0 <_otbn_local_app_ecc_p384__setup_p384>
 1f0:	00000537          	lui	x10,0x0
 1f4:	1e050513          	addi	x10,x10,480 # 1e0 <_otbn_remote_app_ecc_p384_px>
 1f8:	000005b7          	lui	x11,0x0
 1fc:	22058593          	addi	x11,x11,544 # 220 <_otbn_remote_app_ecc_p384_py>
 200:	00000613          	addi	x12,x0,0
 204:	e6dff0ef          	jal	x1,70 <_otbn_local_app_ecc_p384__store_aff_proj>
 208:	00000537          	lui	x10,0x0
 20c:	26050513          	addi	x10,x10,608 # 260 <_otbn_remote_app_ecc_p384_qx>
 210:	000005b7          	lui	x11,0x0
 214:	2a058593          	addi	x11,x11,672 # 2a0 <_otbn_remote_app_ecc_p384_qy>
 218:	0c000613          	addi	x12,x0,192
 21c:	e55ff0ef          	jal	x1,70 <_otbn_local_app_ecc_p384__store_aff_proj>
 220:	00a00b13          	addi	x22,x0,10
 224:	00b00b93          	addi	x23,x0,11
 228:	01000c13          	addi	x24,x0,16
 22c:	01100c93          	addi	x25,x0,17
 230:	00000d37          	lui	x26,0x0
 234:	3e0d0d13          	addi	x26,x26,992 # 3e0 <_otbn_remote_app_ecc_p384_scratchpad>
 238:	0c0d0d93          	addi	x27,x26,192
 23c:	3e4000ef          	jal	x1,620 <_otbn_local_app_ecc_p384_proj_add_p384>
 240:	085000ef          	jal	x1,ac4 <_otbn_local_app_ecc_p384_proj_to_affine_p384>
 244:	ec9ff0ef          	jal	x1,10c <_otbn_local_app_ecc_p384__store_result>
 248:	00000073          	ecall

0000024c <_otbn_local_app_ecc_p384_do_double_scalar>:
 24c:	01ffeffb          	bn.xor         w31, w31, w31
 250:	00000537          	lui	x10,0x0
 254:	16050513          	addi	x10,x10,352 # 160 <_otbn_remote_app_ecc_p384_scalar_d>
 258:	000005b7          	lui	x11,0x0
 25c:	36058593          	addi	x11,x11,864 # 360 <_otbn_remote_app_ecc_p384_k0>
 260:	df5ff0ef          	jal	x1,54 <_otbn_local_app_ecc_p384__copy_64>
 264:	00000537          	lui	x10,0x0
 268:	3a050513          	addi	x10,x10,928 # 3a0 <_otbn_remote_app_ecc_p384_k1>
 26c:	dd5ff0ef          	jal	x1,40 <_otbn_local_app_ecc_p384__zero_64>
 270:	e61ff0ef          	jal	x1,d0 <_otbn_local_app_ecc_p384__setup_p384>
 274:	00000a37          	lui	x20,0x0
 278:	1e0a0a13          	addi	x20,x20,480 # 1e0 <_otbn_remote_app_ecc_p384_px>
 27c:	00000ab7          	lui	x21,0x0
 280:	220a8a93          	addi	x21,x21,544 # 220 <_otbn_remote_app_ecc_p384_py>
 284:	000008b7          	lui	x17,0x0
 288:	36088893          	addi	x17,x17,864 # 360 <_otbn_remote_app_ecc_p384_k0>
 28c:	000009b7          	lui	x19,0x0
 290:	3a098993          	addi	x19,x19,928 # 3a0 <_otbn_remote_app_ecc_p384_k1>
 294:	2e5000ef          	jal	x1,d78 <_otbn_local_app_ecc_p384_scalar_mult_int_p384>
 298:	02d000ef          	jal	x1,ac4 <_otbn_local_app_ecc_p384_proj_to_affine_p384>
 29c:	01900113          	addi	x2,x0,25
 2a0:	000001b7          	lui	x3,0x0
 2a4:	26018193          	addi	x3,x3,608 # 260 <_otbn_remote_app_ecc_p384_qx>
 2a8:	0021d08b          	bn.sid         x2++, 0(x3)
 2ac:	0221d00b          	bn.sid         x2, 32(x3)
 2b0:	01b00113          	addi	x2,x0,27
 2b4:	000001b7          	lui	x3,0x0
 2b8:	2a018193          	addi	x3,x3,672 # 2a0 <_otbn_remote_app_ecc_p384_qy>
 2bc:	0021d08b          	bn.sid         x2++, 0(x3)
 2c0:	0221d00b          	bn.sid         x2, 32(x3)
 2c4:	00000537          	lui	x10,0x0
 2c8:	1a050513          	addi	x10,x10,416 # 1a0 <_otbn_remote_app_ecc_p384_scalar_u>
 2cc:	000005b7          	lui	x11,0x0
 2d0:	36058593          	addi	x11,x11,864 # 360 <_otbn_remote_app_ecc_p384_k0>
 2d4:	d81ff0ef          	jal	x1,54 <_otbn_local_app_ecc_p384__copy_64>
 2d8:	00000537          	lui	x10,0x0
 2dc:	3a050513          	addi	x10,x10,928 # 3a0 <_otbn_remote_app_ecc_p384_k1>
 2e0:	d61ff0ef          	jal	x1,40 <_otbn_local_app_ecc_p384__zero_64>
 2e4:	dedff0ef          	jal	x1,d0 <_otbn_local_app_ecc_p384__setup_p384>
 2e8:	00000a37          	lui	x20,0x0
 2ec:	260a0a13          	addi	x20,x20,608 # 260 <_otbn_remote_app_ecc_p384_qx>
 2f0:	00000ab7          	lui	x21,0x0
 2f4:	2a0a8a93          	addi	x21,x21,672 # 2a0 <_otbn_remote_app_ecc_p384_qy>
 2f8:	000008b7          	lui	x17,0x0
 2fc:	36088893          	addi	x17,x17,864 # 360 <_otbn_remote_app_ecc_p384_k0>
 300:	000009b7          	lui	x19,0x0
 304:	3a098993          	addi	x19,x19,928 # 3a0 <_otbn_remote_app_ecc_p384_k1>
 308:	271000ef          	jal	x1,d78 <_otbn_local_app_ecc_p384_scalar_mult_int_p384>
 30c:	7b8000ef          	jal	x1,ac4 <_otbn_local_app_ecc_p384_proj_to_affine_p384>
 310:	01900113          	addi	x2,x0,25
 314:	000001b7          	lui	x3,0x0
 318:	26018193          	addi	x3,x3,608 # 260 <_otbn_remote_app_ecc_p384_qx>
 31c:	0021d08b          	bn.sid         x2++, 0(x3)
 320:	0221d00b          	bn.sid         x2, 32(x3)
 324:	01b00113          	addi	x2,x0,27
 328:	000001b7          	lui	x3,0x0
 32c:	2a018193          	addi	x3,x3,672 # 2a0 <_otbn_remote_app_ecc_p384_qy>
 330:	0021d08b          	bn.sid         x2++, 0(x3)
 334:	0221d00b          	bn.sid         x2, 32(x3)
 338:	00000537          	lui	x10,0x0
 33c:	26050513          	addi	x10,x10,608 # 260 <_otbn_remote_app_ecc_p384_qx>
 340:	000005b7          	lui	x11,0x0
 344:	1e058593          	addi	x11,x11,480 # 1e0 <_otbn_remote_app_ecc_p384_px>
 348:	d0dff0ef          	jal	x1,54 <_otbn_local_app_ecc_p384__copy_64>
 34c:	00000537          	lui	x10,0x0
 350:	2a050513          	addi	x10,x10,672 # 2a0 <_otbn_remote_app_ecc_p384_qy>
 354:	000005b7          	lui	x11,0x0
 358:	22058593          	addi	x11,x11,544 # 220 <_otbn_remote_app_ecc_p384_py>
 35c:	cf9ff0ef          	jal	x1,54 <_otbn_local_app_ecc_p384__copy_64>
 360:	d71ff0ef          	jal	x1,d0 <_otbn_local_app_ecc_p384__setup_p384>
 364:	00000537          	lui	x10,0x0
 368:	1e050513          	addi	x10,x10,480 # 1e0 <_otbn_remote_app_ecc_p384_px>
 36c:	000005b7          	lui	x11,0x0
 370:	22058593          	addi	x11,x11,544 # 220 <_otbn_remote_app_ecc_p384_py>
 374:	00000613          	addi	x12,x0,0
 378:	cf9ff0ef          	jal	x1,70 <_otbn_local_app_ecc_p384__store_aff_proj>
 37c:	00000537          	lui	x10,0x0
 380:	26050513          	addi	x10,x10,608 # 260 <_otbn_remote_app_ecc_p384_qx>
 384:	000005b7          	lui	x11,0x0
 388:	2a058593          	addi	x11,x11,672 # 2a0 <_otbn_remote_app_ecc_p384_qy>
 38c:	0c000613          	addi	x12,x0,192
 390:	ce1ff0ef          	jal	x1,70 <_otbn_local_app_ecc_p384__store_aff_proj>
 394:	00a00b13          	addi	x22,x0,10
 398:	00b00b93          	addi	x23,x0,11
 39c:	01000c13          	addi	x24,x0,16
 3a0:	01100c93          	addi	x25,x0,17
 3a4:	00000d37          	lui	x26,0x0
 3a8:	3e0d0d13          	addi	x26,x26,992 # 3e0 <_otbn_remote_app_ecc_p384_scratchpad>
 3ac:	0c0d0d93          	addi	x27,x26,192
 3b0:	270000ef          	jal	x1,620 <_otbn_local_app_ecc_p384_proj_add_p384>
 3b4:	710000ef          	jal	x1,ac4 <_otbn_local_app_ecc_p384_proj_to_affine_p384>
 3b8:	d55ff0ef          	jal	x1,10c <_otbn_local_app_ecc_p384__store_result>
 3bc:	00000073          	ecall

000003c0 <_otbn_local_app_ecc_p384_do_curve_init>:
 3c0:	00000137          	lui	x2,0x0
 3c4:	14410113          	addi	x2,x2,324 # 144 <_otbn_remote_app_ecc_p384_curve_id>
 3c8:	00012183          	lw	x3,0(x2)
 3cc:	20000213          	addi	x4,x0,512
 3d0:	404181b3          	sub	x3,x3,x4
 3d4:	00000137          	lui	x2,0x0
 3d8:	14810113          	addi	x2,x2,328 # 148 <_otbn_remote_app_ecc_p384_ok>
 3dc:	00018663          	beq	x3,x0,3e8 <_otbn_local_app_ecc_p384__curve_match>
 3e0:	00012023          	sw	x0,0(x2)
 3e4:	00c0006f          	jal	x0,3f0 <_otbn_local_app_ecc_p384__curve_done>

000003e8 <_otbn_local_app_ecc_p384__curve_match>:
 3e8:	00100193          	addi	x3,x0,1
 3ec:	00312023          	sw	x3,0(x2)

000003f0 <_otbn_local_app_ecc_p384__curve_done>:
 3f0:	00000073          	ecall

000003f4 <_otbn_local_app_ecc_p384_mul384>:
 3f4:	0105103b          	bn.mulqacc.z   w10.0, w16.0, 0
 3f8:	0905203b          	bn.mulqacc     w10.0, w16.1, 64
 3fc:	4305293b          	bn.mulqacc.so  w18.l, w10.1, w16.0, 64
 400:	1105003b          	bn.mulqacc     w10.0, w16.2, 0
 404:	0b05003b          	bn.mulqacc     w10.1, w16.1, 0
 408:	0505003b          	bn.mulqacc     w10.2, w16.0, 0
 40c:	1905203b          	bn.mulqacc     w10.0, w16.3, 64
 410:	1305203b          	bn.mulqacc     w10.1, w16.2, 64
 414:	0d05203b          	bn.mulqacc     w10.2, w16.1, 64
 418:	6705293b          	bn.mulqacc.so  w18.u, w10.3, w16.0, 64
 41c:	0115003b          	bn.mulqacc     w10.0, w17.0, 0
 420:	1b05003b          	bn.mulqacc     w10.1, w16.3, 0
 424:	1505003b          	bn.mulqacc     w10.2, w16.2, 0
 428:	0f05003b          	bn.mulqacc     w10.3, w16.1, 0
 42c:	0105803b          	bn.mulqacc     w11.0, w16.0, 0
 430:	0915203b          	bn.mulqacc     w10.0, w17.1, 64
 434:	0315203b          	bn.mulqacc     w10.1, w17.0, 64
 438:	1d05203b          	bn.mulqacc     w10.2, w16.3, 64
 43c:	1705203b          	bn.mulqacc     w10.3, w16.2, 64
 440:	0905a03b          	bn.mulqacc     w11.0, w16.1, 64
 444:	4305a9bb          	bn.mulqacc.so  w19.l, w11.1, w16.0, 64
 448:	0b15003b          	bn.mulqacc     w10.1, w17.1, 0
 44c:	0515003b          	bn.mulqacc     w10.2, w17.0, 0
 450:	1f05003b          	bn.mulqacc     w10.3, w16.3, 0
 454:	1105803b          	bn.mulqacc     w11.0, w16.2, 0
 458:	0b05803b          	bn.mulqacc     w11.1, w16.1, 0
 45c:	0d15203b          	bn.mulqacc     w10.2, w17.1, 64
 460:	0715203b          	bn.mulqacc     w10.3, w17.0, 64
 464:	1905a03b          	bn.mulqacc     w11.0, w16.3, 64
 468:	7305a9bb          	bn.mulqacc.so  w19.u, w11.1, w16.2, 64
 46c:	0f15003b          	bn.mulqacc     w10.3, w17.1, 0
 470:	0115803b          	bn.mulqacc     w11.0, w17.0, 0
 474:	1b05803b          	bn.mulqacc     w11.1, w16.3, 0
 478:	0915a03b          	bn.mulqacc     w11.0, w17.1, 64
 47c:	4315aa3b          	bn.mulqacc.so  w20.l, w11.1, w17.0, 64
 480:	6b158a3b          	bn.mulqacc.so  w20.u, w11.1, w17.1, 0
 484:	00008067          	jalr	x0,0(x1)

00000488 <_otbn_local_app_ecc_p384_mul448x128>:
 488:	0105103b          	bn.mulqacc.z   w10.0, w16.0, 0
 48c:	0905203b          	bn.mulqacc     w10.0, w16.1, 64
 490:	4305293b          	bn.mulqacc.so  w18.l, w10.1, w16.0, 64
 494:	0b05003b          	bn.mulqacc     w10.1, w16.1, 0
 498:	0505003b          	bn.mulqacc     w10.2, w16.0, 0
 49c:	0d05203b          	bn.mulqacc     w10.2, w16.1, 64
 4a0:	6705293b          	bn.mulqacc.so  w18.u, w10.3, w16.0, 64
 4a4:	0f05003b          	bn.mulqacc     w10.3, w16.1, 0
 4a8:	0105803b          	bn.mulqacc     w11.0, w16.0, 0
 4ac:	0305a03b          	bn.mulqacc     w11.1, w16.0, 64
 4b0:	4905a9bb          	bn.mulqacc.so  w19.l, w11.0, w16.1, 64
 4b4:	0505803b          	bn.mulqacc     w11.2, w16.0, 0
 4b8:	0b05803b          	bn.mulqacc     w11.1, w16.1, 0
 4bc:	6d05a9bb          	bn.mulqacc.so  w19.u, w11.2, w16.1, 64
 4c0:	21ff8a3b          	bn.mulqacc.wo  w20, w31.0, w31.0, 0
 4c4:	00008067          	jalr	x0,0(x1)

000004c8 <_otbn_local_app_ecc_p384_p384_reduce_p>:
 4c8:	813a3afb          	bn.rshi        w21, w20, w19 >> 128
 4cc:	215a8bab          	bn.add         w23, w21, w21 << 128
 4d0:	615fac2b          	bn.addc        w24, w31, w21 >> 128
 4d4:	195b8bab          	bn.add         w23, w23, w21 << 96
 4d8:	695c2c2b          	bn.addc        w24, w24, w21 >> 160
 4dc:	095b9bab          	bn.sub         w23, w23, w21 << 32
 4e0:	795c3c2b          	bn.subb        w24, w24, w21 >> 224
 4e4:	01f05b7b          	bn.not         w22, w31
 4e8:	6169a9fb          	bn.and         w19, w19, w22 >> 128
 4ec:	0179092b          	bn.add         w18, w18, w23
 4f0:	0189a9ab          	bn.addc        w19, w19, w24
 4f4:	814fbafb          	bn.rshi        w21, w31, w20 >> 128
 4f8:	215a8bab          	bn.add         w23, w21, w21 << 128
 4fc:	615fac2b          	bn.addc        w24, w31, w21 >> 128
 500:	195b8bab          	bn.add         w23, w23, w21 << 96
 504:	695c2c2b          	bn.addc        w24, w24, w21 >> 160
 508:	095b9bab          	bn.sub         w23, w23, w21 << 32
 50c:	795c3c2b          	bn.subb        w24, w24, w21 >> 224
 510:	017989ab          	bn.add         w19, w19, w23
 514:	018faa2b          	bn.addc        w20, w31, w24
 518:	813a3afb          	bn.rshi        w21, w20, w19 >> 128
 51c:	215a8bab          	bn.add         w23, w21, w21 << 128
 520:	615fac2b          	bn.addc        w24, w31, w21 >> 128
 524:	195b8bab          	bn.add         w23, w23, w21 << 96
 528:	695c2c2b          	bn.addc        w24, w24, w21 >> 160
 52c:	095b9bab          	bn.sub         w23, w23, w21 << 32
 530:	795c3c2b          	bn.subb        w24, w24, w21 >> 224
 534:	6169a9fb          	bn.and         w19, w19, w22 >> 128
 538:	0179092b          	bn.add         w18, w18, w23
 53c:	0189a9ab          	bn.addc        w19, w19, w24
 540:	00c9182b          	bn.sub         w16, w18, w12
 544:	00d9b8ab          	bn.subb        w17, w19, w13
 548:	0109080b          	bn.sel         w16, w18, w16, c
 54c:	0119888b          	bn.sel         w17, w19, w17, c
 550:	00008067          	jalr	x0,0(x1)

00000554 <_otbn_local_app_ecc_p384_p384_reduce_n>:
 554:	813a3afb          	bn.rshi        w21, w20, w19 >> 128
 558:	00ea903b          	bn.mulqacc.z   w21.0, w14.0, 0
 55c:	08eaa03b          	bn.mulqacc     w21.0, w14.1, 64
 560:	42eaabbb          	bn.mulqacc.so  w23.l, w21.1, w14.0, 64
 564:	10ea803b          	bn.mulqacc     w21.0, w14.2, 0
 568:	0aea803b          	bn.mulqacc     w21.1, w14.1, 0
 56c:	04ea803b          	bn.mulqacc     w21.2, w14.0, 0
 570:	12eaa03b          	bn.mulqacc     w21.1, w14.2, 64
 574:	0ceaa03b          	bn.mulqacc     w21.2, w14.1, 64
 578:	66eaabbb          	bn.mulqacc.so  w23.u, w21.3, w14.0, 64
 57c:	14ea803b          	bn.mulqacc     w21.2, w14.2, 0
 580:	0eea803b          	bn.mulqacc     w21.3, w14.1, 0
 584:	36eaac3b          	bn.mulqacc.wo  w24, w21.3, w14.2, 64
 588:	01f05b7b          	bn.not         w22, w31
 58c:	6169a9fb          	bn.and         w19, w19, w22 >> 128
 590:	0179092b          	bn.add         w18, w18, w23
 594:	0189a9ab          	bn.addc        w19, w19, w24
 598:	814fbafb          	bn.rshi        w21, w31, w20 >> 128
 59c:	00ea903b          	bn.mulqacc.z   w21.0, w14.0, 0
 5a0:	08eaa03b          	bn.mulqacc     w21.0, w14.1, 64
 5a4:	42eaabbb          	bn.mulqacc.so  w23.l, w21.1, w14.0, 64
 5a8:	10ea803b          	bn.mulqacc     w21.0, w14.2, 0
 5ac:	0aea803b          	bn.mulqacc     w21.1, w14.1, 0
 5b0:	72eaabbb          	bn.mulqacc.so  w23.u, w21.1, w14.2, 64
 5b4:	21ff8c3b          	bn.mulqacc.wo  w24, w31.0, w31.0, 0
 5b8:	017989ab          	bn.add         w19, w19, w23
 5bc:	018faa2b          	bn.addc        w20, w31, w24
 5c0:	813a3afb          	bn.rshi        w21, w20, w19 >> 128
 5c4:	00ea903b          	bn.mulqacc.z   w21.0, w14.0, 0
 5c8:	08eaa03b          	bn.mulqacc     w21.0, w14.1, 64
 5cc:	42eaabbb          	bn.mulqacc.so  w23.l, w21.1, w14.0, 64
 5d0:	10ea803b          	bn.mulqacc     w21.0, w14.2, 0
 5d4:	0aea803b          	bn.mulqacc     w21.1, w14.1, 0
 5d8:	04ea803b          	bn.mulqacc     w21.2, w14.0, 0
 5dc:	12eaa03b          	bn.mulqacc     w21.1, w14.2, 64
 5e0:	6ceaabbb          	bn.mulqacc.so  w23.u, w21.2, w14.1, 64
 5e4:	34ea8c3b          	bn.mulqacc.wo  w24, w21.2, w14.2, 0
 5e8:	6169a9fb          	bn.and         w19, w19, w22 >> 128
 5ec:	0179092b          	bn.add         w18, w18, w23
 5f0:	0189a9ab          	bn.addc        w19, w19, w24
 5f4:	00c9182b          	bn.sub         w16, w18, w12
 5f8:	00d9b8ab          	bn.subb        w17, w19, w13
 5fc:	0109080b          	bn.sel         w16, w18, w16, c
 600:	0119888b          	bn.sel         w17, w19, w17, c
 604:	00008067          	jalr	x0,0(x1)

00000608 <_otbn_local_app_ecc_p384_p384_mulmod_p>:
 608:	dedff0ef          	jal	x1,3f4 <_otbn_local_app_ecc_p384_mul384>
 60c:	ebdff06f          	jal	x0,4c8 <_otbn_local_app_ecc_p384_p384_reduce_p>

00000610 <_otbn_local_app_ecc_p384_p384_mulmod_n>:
 610:	de5ff0ef          	jal	x1,3f4 <_otbn_local_app_ecc_p384_mul384>
 614:	f41ff06f          	jal	x0,554 <_otbn_local_app_ecc_p384_p384_reduce_n>

00000618 <_otbn_local_app_ecc_p384_p384_mulmod448x128_n>:
 618:	e71ff0ef          	jal	x1,488 <_otbn_local_app_ecc_p384_mul448x128>
 61c:	f39ff06f          	jal	x0,554 <_otbn_local_app_ecc_p384_p384_reduce_n>

00000620 <_otbn_local_app_ecc_p384_proj_add_p384>:
 620:	016d400b          	bn.lid         x22, 0(x26)
 624:	037d400b          	bn.lid         x23, 32(x26)
 628:	018dc00b          	bn.lid         x24, 0(x27)
 62c:	039dc00b          	bn.lid         x25, 32(x27)
 630:	fd9ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 634:	0008600b          	bn.mov         w0, w16
 638:	0008e08b          	bn.mov         w1, w17
 63c:	056d400b          	bn.lid         x22, 64(x26)
 640:	077d400b          	bn.lid         x23, 96(x26)
 644:	058dc00b          	bn.lid         x24, 64(x27)
 648:	079dc00b          	bn.lid         x25, 96(x27)
 64c:	fbdff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 650:	0008610b          	bn.mov         w2, w16
 654:	0008e18b          	bn.mov         w3, w17
 658:	096d400b          	bn.lid         x22, 128(x26)
 65c:	0b7d400b          	bn.lid         x23, 160(x26)
 660:	098dc00b          	bn.lid         x24, 128(x27)
 664:	0b9dc00b          	bn.lid         x25, 160(x27)
 668:	fa1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 66c:	0008620b          	bn.mov         w4, w16
 670:	0008e28b          	bn.mov         w5, w17
 674:	016d400b          	bn.lid         x22, 0(x26)
 678:	037d400b          	bn.lid         x23, 32(x26)
 67c:	058d400b          	bn.lid         x24, 64(x26)
 680:	079d400b          	bn.lid         x25, 96(x26)
 684:	0105082b          	bn.add         w16, w10, w16
 688:	0115a8ab          	bn.addc        w17, w11, w17
 68c:	00c8152b          	bn.sub         w10, w16, w12
 690:	00d8b5ab          	bn.subb        w11, w17, w13
 694:	00a8030b          	bn.sel         w6, w16, w10, c
 698:	00b8838b          	bn.sel         w7, w17, w11, c
 69c:	016dc00b          	bn.lid         x22, 0(x27)
 6a0:	037dc00b          	bn.lid         x23, 32(x27)
 6a4:	058dc00b          	bn.lid         x24, 64(x27)
 6a8:	079dc00b          	bn.lid         x25, 96(x27)
 6ac:	0105082b          	bn.add         w16, w10, w16
 6b0:	0115a8ab          	bn.addc        w17, w11, w17
 6b4:	00c8152b          	bn.sub         w10, w16, w12
 6b8:	00d8b5ab          	bn.subb        w11, w17, w13
 6bc:	00a8040b          	bn.sel         w8, w16, w10, c
 6c0:	00b8848b          	bn.sel         w9, w17, w11, c
 6c4:	0003650b          	bn.mov         w10, w6
 6c8:	0003e58b          	bn.mov         w11, w7
 6cc:	0004680b          	bn.mov         w16, w8
 6d0:	0004e88b          	bn.mov         w17, w9
 6d4:	f35ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 6d8:	0008630b          	bn.mov         w6, w16
 6dc:	0008e38b          	bn.mov         w7, w17
 6e0:	0020082b          	bn.add         w16, w0, w2
 6e4:	0030a8ab          	bn.addc        w17, w1, w3
 6e8:	00c8152b          	bn.sub         w10, w16, w12
 6ec:	00d8b5ab          	bn.subb        w11, w17, w13
 6f0:	00a8040b          	bn.sel         w8, w16, w10, c
 6f4:	00b8848b          	bn.sel         w9, w17, w11, c
 6f8:	0083182b          	bn.sub         w16, w6, w8
 6fc:	0093b8ab          	bn.subb        w17, w7, w9
 700:	00c8052b          	bn.add         w10, w16, w12
 704:	00d8a5ab          	bn.addc        w11, w17, w13
 708:	0105030b          	bn.sel         w6, w10, w16, c
 70c:	0115838b          	bn.sel         w7, w11, w17, c
 710:	056d400b          	bn.lid         x22, 64(x26)
 714:	077d400b          	bn.lid         x23, 96(x26)
 718:	098d400b          	bn.lid         x24, 128(x26)
 71c:	0b9d400b          	bn.lid         x25, 160(x26)
 720:	0105082b          	bn.add         w16, w10, w16
 724:	0115a8ab          	bn.addc        w17, w11, w17
 728:	00c8152b          	bn.sub         w10, w16, w12
 72c:	00d8b5ab          	bn.subb        w11, w17, w13
 730:	00a8040b          	bn.sel         w8, w16, w10, c
 734:	00b8848b          	bn.sel         w9, w17, w11, c
 738:	056dc00b          	bn.lid         x22, 64(x27)
 73c:	077dc00b          	bn.lid         x23, 96(x27)
 740:	098dc00b          	bn.lid         x24, 128(x27)
 744:	0b9dc00b          	bn.lid         x25, 160(x27)
 748:	0105082b          	bn.add         w16, w10, w16
 74c:	0115a8ab          	bn.addc        w17, w11, w17
 750:	00c8152b          	bn.sub         w10, w16, w12
 754:	00d8b5ab          	bn.subb        w11, w17, w13
 758:	00a80c8b          	bn.sel         w25, w16, w10, c
 75c:	00b88d0b          	bn.sel         w26, w17, w11, c
 760:	0004650b          	bn.mov         w10, w8
 764:	0004e58b          	bn.mov         w11, w9
 768:	000ce80b          	bn.mov         w16, w25
 76c:	000d688b          	bn.mov         w17, w26
 770:	e99ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 774:	0008640b          	bn.mov         w8, w16
 778:	0008e48b          	bn.mov         w9, w17
 77c:	0041082b          	bn.add         w16, w2, w4
 780:	0051a8ab          	bn.addc        w17, w3, w5
 784:	00c8152b          	bn.sub         w10, w16, w12
 788:	00d8b5ab          	bn.subb        w11, w17, w13
 78c:	00a80c8b          	bn.sel         w25, w16, w10, c
 790:	00b88d0b          	bn.sel         w26, w17, w11, c
 794:	0194182b          	bn.sub         w16, w8, w25
 798:	01a4b8ab          	bn.subb        w17, w9, w26
 79c:	00c8052b          	bn.add         w10, w16, w12
 7a0:	00d8a5ab          	bn.addc        w11, w17, w13
 7a4:	0105040b          	bn.sel         w8, w10, w16, c
 7a8:	0115848b          	bn.sel         w9, w11, w17, c
 7ac:	016d400b          	bn.lid         x22, 0(x26)
 7b0:	037d400b          	bn.lid         x23, 32(x26)
 7b4:	098d400b          	bn.lid         x24, 128(x26)
 7b8:	0b9d400b          	bn.lid         x25, 160(x26)
 7bc:	0105082b          	bn.add         w16, w10, w16
 7c0:	0115a8ab          	bn.addc        w17, w11, w17
 7c4:	00c8152b          	bn.sub         w10, w16, w12
 7c8:	00d8b5ab          	bn.subb        w11, w17, w13
 7cc:	00a80c8b          	bn.sel         w25, w16, w10, c
 7d0:	00b88d0b          	bn.sel         w26, w17, w11, c
 7d4:	016dc00b          	bn.lid         x22, 0(x27)
 7d8:	037dc00b          	bn.lid         x23, 32(x27)
 7dc:	098dc00b          	bn.lid         x24, 128(x27)
 7e0:	0b9dc00b          	bn.lid         x25, 160(x27)
 7e4:	0105082b          	bn.add         w16, w10, w16
 7e8:	0115a8ab          	bn.addc        w17, w11, w17
 7ec:	00c8152b          	bn.sub         w10, w16, w12
 7f0:	00d8b5ab          	bn.subb        w11, w17, w13
 7f4:	00a80d8b          	bn.sel         w27, w16, w10, c
 7f8:	00b88e0b          	bn.sel         w28, w17, w11, c
 7fc:	000ce50b          	bn.mov         w10, w25
 800:	000d658b          	bn.mov         w11, w26
 804:	000de80b          	bn.mov         w16, w27
 808:	000e688b          	bn.mov         w17, w28
 80c:	dfdff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 810:	00086c8b          	bn.mov         w25, w16
 814:	0008ed0b          	bn.mov         w26, w17
 818:	0040082b          	bn.add         w16, w0, w4
 81c:	0050a8ab          	bn.addc        w17, w1, w5
 820:	00c8152b          	bn.sub         w10, w16, w12
 824:	00d8b5ab          	bn.subb        w11, w17, w13
 828:	00a80d8b          	bn.sel         w27, w16, w10, c
 82c:	00b88e0b          	bn.sel         w28, w17, w11, c
 830:	01bc982b          	bn.sub         w16, w25, w27
 834:	01cd38ab          	bn.subb        w17, w26, w28
 838:	00c8052b          	bn.add         w10, w16, w12
 83c:	00d8a5ab          	bn.addc        w11, w17, w13
 840:	01050d8b          	bn.sel         w27, w10, w16, c
 844:	01158e0b          	bn.sel         w28, w11, w17, c
 848:	016e400b          	bn.lid         x22, 0(x28)
 84c:	037e400b          	bn.lid         x23, 32(x28)
 850:	0002680b          	bn.mov         w16, w4
 854:	0002e88b          	bn.mov         w17, w5
 858:	db1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 85c:	00086e8b          	bn.mov         w29, w16
 860:	0008ef0b          	bn.mov         w30, w17
 864:	01dd982b          	bn.sub         w16, w27, w29
 868:	01ee38ab          	bn.subb        w17, w28, w30
 86c:	00c8052b          	bn.add         w10, w16, w12
 870:	00d8a5ab          	bn.addc        w11, w17, w13
 874:	01050c8b          	bn.sel         w25, w10, w16, c
 878:	01158d0b          	bn.sel         w26, w11, w17, c
 87c:	019c882b          	bn.add         w16, w25, w25
 880:	01ad28ab          	bn.addc        w17, w26, w26
 884:	00c8152b          	bn.sub         w10, w16, w12
 888:	00d8b5ab          	bn.subb        w11, w17, w13
 88c:	00a80e8b          	bn.sel         w29, w16, w10, c
 890:	00b88f0b          	bn.sel         w30, w17, w11, c
 894:	01dc882b          	bn.add         w16, w25, w29
 898:	01ed28ab          	bn.addc        w17, w26, w30
 89c:	00c8152b          	bn.sub         w10, w16, w12
 8a0:	00d8b5ab          	bn.subb        w11, w17, w13
 8a4:	00a80c8b          	bn.sel         w25, w16, w10, c
 8a8:	00b88d0b          	bn.sel         w26, w17, w11, c
 8ac:	0191182b          	bn.sub         w16, w2, w25
 8b0:	01a1b8ab          	bn.subb        w17, w3, w26
 8b4:	00c8052b          	bn.add         w10, w16, w12
 8b8:	00d8a5ab          	bn.addc        w11, w17, w13
 8bc:	01050e8b          	bn.sel         w29, w10, w16, c
 8c0:	01158f0b          	bn.sel         w30, w11, w17, c
 8c4:	0191082b          	bn.add         w16, w2, w25
 8c8:	01a1a8ab          	bn.addc        w17, w3, w26
 8cc:	00c8152b          	bn.sub         w10, w16, w12
 8d0:	00d8b5ab          	bn.subb        w11, w17, w13
 8d4:	00a80c8b          	bn.sel         w25, w16, w10, c
 8d8:	00b88d0b          	bn.sel         w26, w17, w11, c
 8dc:	016e400b          	bn.lid         x22, 0(x28)
 8e0:	037e400b          	bn.lid         x23, 32(x28)
 8e4:	000de80b          	bn.mov         w16, w27
 8e8:	000e688b          	bn.mov         w17, w28
 8ec:	d1dff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 8f0:	00086d8b          	bn.mov         w27, w16
 8f4:	0008ee0b          	bn.mov         w28, w17
 8f8:	0042082b          	bn.add         w16, w4, w4
 8fc:	0052a8ab          	bn.addc        w17, w5, w5
 900:	00c8152b          	bn.sub         w10, w16, w12
 904:	00d8b5ab          	bn.subb        w11, w17, w13
 908:	00a8010b          	bn.sel         w2, w16, w10, c
 90c:	00b8818b          	bn.sel         w3, w17, w11, c
 910:	0041082b          	bn.add         w16, w2, w4
 914:	0051a8ab          	bn.addc        w17, w3, w5
 918:	00c8152b          	bn.sub         w10, w16, w12
 91c:	00d8b5ab          	bn.subb        w11, w17, w13
 920:	00a8020b          	bn.sel         w4, w16, w10, c
 924:	00b8828b          	bn.sel         w5, w17, w11, c
 928:	004d982b          	bn.sub         w16, w27, w4
 92c:	005e38ab          	bn.subb        w17, w28, w5
 930:	00c8052b          	bn.add         w10, w16, w12
 934:	00d8a5ab          	bn.addc        w11, w17, w13
 938:	01050d8b          	bn.sel         w27, w10, w16, c
 93c:	01158e0b          	bn.sel         w28, w11, w17, c
 940:	000d982b          	bn.sub         w16, w27, w0
 944:	001e38ab          	bn.subb        w17, w28, w1
 948:	00c8052b          	bn.add         w10, w16, w12
 94c:	00d8a5ab          	bn.addc        w11, w17, w13
 950:	01050d8b          	bn.sel         w27, w10, w16, c
 954:	01158e0b          	bn.sel         w28, w11, w17, c
 958:	01bd882b          	bn.add         w16, w27, w27
 95c:	01ce28ab          	bn.addc        w17, w28, w28
 960:	00c8152b          	bn.sub         w10, w16, w12
 964:	00d8b5ab          	bn.subb        w11, w17, w13
 968:	00a8010b          	bn.sel         w2, w16, w10, c
 96c:	00b8818b          	bn.sel         w3, w17, w11, c
 970:	01b1082b          	bn.add         w16, w2, w27
 974:	01c1a8ab          	bn.addc        w17, w3, w28
 978:	00c8152b          	bn.sub         w10, w16, w12
 97c:	00d8b5ab          	bn.subb        w11, w17, w13
 980:	00a80d8b          	bn.sel         w27, w16, w10, c
 984:	00b88e0b          	bn.sel         w28, w17, w11, c
 988:	0000082b          	bn.add         w16, w0, w0
 98c:	0010a8ab          	bn.addc        w17, w1, w1
 990:	00c8152b          	bn.sub         w10, w16, w12
 994:	00d8b5ab          	bn.subb        w11, w17, w13
 998:	00a8010b          	bn.sel         w2, w16, w10, c
 99c:	00b8818b          	bn.sel         w3, w17, w11, c
 9a0:	0001082b          	bn.add         w16, w2, w0
 9a4:	0011a8ab          	bn.addc        w17, w3, w1
 9a8:	00c8152b          	bn.sub         w10, w16, w12
 9ac:	00d8b5ab          	bn.subb        w11, w17, w13
 9b0:	00a8000b          	bn.sel         w0, w16, w10, c
 9b4:	00b8808b          	bn.sel         w1, w17, w11, c
 9b8:	0040182b          	bn.sub         w16, w0, w4
 9bc:	0050b8ab          	bn.subb        w17, w1, w5
 9c0:	00c8052b          	bn.add         w10, w16, w12
 9c4:	00d8a5ab          	bn.addc        w11, w17, w13
 9c8:	0105000b          	bn.sel         w0, w10, w16, c
 9cc:	0115808b          	bn.sel         w1, w11, w17, c
 9d0:	0004650b          	bn.mov         w10, w8
 9d4:	0004e58b          	bn.mov         w11, w9
 9d8:	000de80b          	bn.mov         w16, w27
 9dc:	000e688b          	bn.mov         w17, w28
 9e0:	c29ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 9e4:	0008610b          	bn.mov         w2, w16
 9e8:	0008e18b          	bn.mov         w3, w17
 9ec:	0000650b          	bn.mov         w10, w0
 9f0:	0000e58b          	bn.mov         w11, w1
 9f4:	000de80b          	bn.mov         w16, w27
 9f8:	000e688b          	bn.mov         w17, w28
 9fc:	c0dff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 a00:	0008620b          	bn.mov         w4, w16
 a04:	0008e28b          	bn.mov         w5, w17
 a08:	000ce50b          	bn.mov         w10, w25
 a0c:	000d658b          	bn.mov         w11, w26
 a10:	000ee80b          	bn.mov         w16, w29
 a14:	000f688b          	bn.mov         w17, w30
 a18:	bf1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 a1c:	00086d8b          	bn.mov         w27, w16
 a20:	0008ee0b          	bn.mov         w28, w17
 a24:	004d882b          	bn.add         w16, w27, w4
 a28:	005e28ab          	bn.addc        w17, w28, w5
 a2c:	00c8152b          	bn.sub         w10, w16, w12
 a30:	00d8b5ab          	bn.subb        w11, w17, w13
 a34:	00a80d8b          	bn.sel         w27, w16, w10, c
 a38:	00b88e0b          	bn.sel         w28, w17, w11, c
 a3c:	0003650b          	bn.mov         w10, w6
 a40:	0003e58b          	bn.mov         w11, w7
 a44:	000ce80b          	bn.mov         w16, w25
 a48:	000d688b          	bn.mov         w17, w26
 a4c:	bbdff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 a50:	00086c8b          	bn.mov         w25, w16
 a54:	0008ed0b          	bn.mov         w26, w17
 a58:	002c982b          	bn.sub         w16, w25, w2
 a5c:	003d38ab          	bn.subb        w17, w26, w3
 a60:	00c8052b          	bn.add         w10, w16, w12
 a64:	00d8a5ab          	bn.addc        w11, w17, w13
 a68:	01050c8b          	bn.sel         w25, w10, w16, c
 a6c:	01158d0b          	bn.sel         w26, w11, w17, c
 a70:	0004650b          	bn.mov         w10, w8
 a74:	0004e58b          	bn.mov         w11, w9
 a78:	000ee80b          	bn.mov         w16, w29
 a7c:	000f688b          	bn.mov         w17, w30
 a80:	b89ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 a84:	00086e8b          	bn.mov         w29, w16
 a88:	0008ef0b          	bn.mov         w30, w17
 a8c:	0003650b          	bn.mov         w10, w6
 a90:	0003e58b          	bn.mov         w11, w7
 a94:	0000680b          	bn.mov         w16, w0
 a98:	0000e88b          	bn.mov         w17, w1
 a9c:	b6dff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 aa0:	0008610b          	bn.mov         w2, w16
 aa4:	0008e18b          	bn.mov         w3, w17
 aa8:	002e882b          	bn.add         w16, w29, w2
 aac:	003f28ab          	bn.addc        w17, w30, w3
 ab0:	00c8152b          	bn.sub         w10, w16, w12
 ab4:	00d8b5ab          	bn.subb        w11, w17, w13
 ab8:	00a80e8b          	bn.sel         w29, w16, w10, c
 abc:	00b88f0b          	bn.sel         w30, w17, w11, c
 ac0:	00008067          	jalr	x0,0(x1)

00000ac4 <_otbn_local_app_ecc_p384_proj_to_affine_p384>:
 ac4:	000ee50b          	bn.mov         w10, w29
 ac8:	000f658b          	bn.mov         w11, w30
 acc:	000ee80b          	bn.mov         w16, w29
 ad0:	000f688b          	bn.mov         w17, w30
 ad4:	b35ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 ad8:	000ee50b          	bn.mov         w10, w29
 adc:	000f658b          	bn.mov         w11, w30
 ae0:	b29ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 ae4:	0008650b          	bn.mov         w10, w16
 ae8:	0008e58b          	bn.mov         w11, w17
 aec:	b1dff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 af0:	000ee50b          	bn.mov         w10, w29
 af4:	000f658b          	bn.mov         w11, w30
 af8:	b11ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 afc:	0008600b          	bn.mov         w0, w16
 b00:	0008e08b          	bn.mov         w1, w17
 b04:	003011fb          	loopi          3, 4
 b08:	0008650b          	bn.mov         w10, w16
 b0c:	0008e58b          	bn.mov         w11, w17
 b10:	af9ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 b14:	00000013          	addi	x0,x0,0
 b18:	0000650b          	bn.mov         w10, w0
 b1c:	0000e58b          	bn.mov         w11, w1
 b20:	ae9ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 b24:	0008610b          	bn.mov         w2, w16
 b28:	0008e18b          	bn.mov         w3, w17
 b2c:	0030137b          	loopi          6, 4
 b30:	0008650b          	bn.mov         w10, w16
 b34:	0008e58b          	bn.mov         w11, w17
 b38:	ad1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 b3c:	00000013          	addi	x0,x0,0
 b40:	0001650b          	bn.mov         w10, w2
 b44:	0001e58b          	bn.mov         w11, w3
 b48:	ac1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 b4c:	0008620b          	bn.mov         w4, w16
 b50:	0008e28b          	bn.mov         w5, w17
 b54:	0030167b          	loopi          12, 4
 b58:	0008650b          	bn.mov         w10, w16
 b5c:	0008e58b          	bn.mov         w11, w17
 b60:	aa9ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 b64:	00000013          	addi	x0,x0,0
 b68:	0002650b          	bn.mov         w10, w4
 b6c:	0002e58b          	bn.mov         w11, w5
 b70:	a99ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 b74:	0030137b          	loopi          6, 4
 b78:	0008650b          	bn.mov         w10, w16
 b7c:	0008e58b          	bn.mov         w11, w17
 b80:	a89ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 b84:	00000013          	addi	x0,x0,0
 b88:	0001650b          	bn.mov         w10, w2
 b8c:	0001e58b          	bn.mov         w11, w3
 b90:	a79ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 b94:	0008610b          	bn.mov         w2, w16
 b98:	0008e18b          	bn.mov         w3, w17
 b9c:	0008650b          	bn.mov         w10, w16
 ba0:	0008e58b          	bn.mov         w11, w17
 ba4:	a65ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 ba8:	000ee50b          	bn.mov         w10, w29
 bac:	000f658b          	bn.mov         w11, w30
 bb0:	a59ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 bb4:	0008630b          	bn.mov         w6, w16
 bb8:	0008e38b          	bn.mov         w7, w17
 bbc:	0008650b          	bn.mov         w10, w16
 bc0:	0008e58b          	bn.mov         w11, w17
 bc4:	a45ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 bc8:	000ee50b          	bn.mov         w10, w29
 bcc:	000f658b          	bn.mov         w11, w30
 bd0:	a39ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 bd4:	0008648b          	bn.mov         w9, w16
 bd8:	0008e40b          	bn.mov         w8, w17
 bdc:	00301ffb          	loopi          31, 4
 be0:	0008650b          	bn.mov         w10, w16
 be4:	0008e58b          	bn.mov         w11, w17
 be8:	a21ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 bec:	00000013          	addi	x0,x0,0
 bf0:	0003650b          	bn.mov         w10, w6
 bf4:	0003e58b          	bn.mov         w11, w7
 bf8:	a11ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 bfc:	0008630b          	bn.mov         w6, w16
 c00:	0008e38b          	bn.mov         w7, w17
 c04:	00309ffb          	loopi          63, 4
 c08:	0008650b          	bn.mov         w10, w16
 c0c:	0008e58b          	bn.mov         w11, w17
 c10:	9f9ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 c14:	00000013          	addi	x0,x0,0
 c18:	0003650b          	bn.mov         w10, w6
 c1c:	0003e58b          	bn.mov         w11, w7
 c20:	9e9ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 c24:	0008630b          	bn.mov         w6, w16
 c28:	0008e38b          	bn.mov         w7, w17
 c2c:	00319f7b          	loopi          126, 4
 c30:	0008650b          	bn.mov         w10, w16
 c34:	0008e58b          	bn.mov         w11, w17
 c38:	9d1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 c3c:	00000013          	addi	x0,x0,0
 c40:	0003650b          	bn.mov         w10, w6
 c44:	0003e58b          	bn.mov         w11, w7
 c48:	9c1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 c4c:	003011fb          	loopi          3, 4
 c50:	0008650b          	bn.mov         w10, w16
 c54:	0008e58b          	bn.mov         w11, w17
 c58:	9b1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 c5c:	00000013          	addi	x0,x0,0
 c60:	0000650b          	bn.mov         w10, w0
 c64:	0000e58b          	bn.mov         w11, w1
 c68:	9a1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 c6c:	003090fb          	loopi          33, 4
 c70:	0008650b          	bn.mov         w10, w16
 c74:	0008e58b          	bn.mov         w11, w17
 c78:	991ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 c7c:	00000013          	addi	x0,x0,0
 c80:	0004e50b          	bn.mov         w10, w9
 c84:	0004658b          	bn.mov         w11, w8
 c88:	981ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 c8c:	00311f7b          	loopi          94, 4
 c90:	0008650b          	bn.mov         w10, w16
 c94:	0008e58b          	bn.mov         w11, w17
 c98:	971ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 c9c:	00000013          	addi	x0,x0,0
 ca0:	0001650b          	bn.mov         w10, w2
 ca4:	0001e58b          	bn.mov         w11, w3
 ca8:	961ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 cac:	0030117b          	loopi          2, 4
 cb0:	0008650b          	bn.mov         w10, w16
 cb4:	0008e58b          	bn.mov         w11, w17
 cb8:	951ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 cbc:	00000013          	addi	x0,x0,0
 cc0:	000ee50b          	bn.mov         w10, w29
 cc4:	000f658b          	bn.mov         w11, w30
 cc8:	941ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 ccc:	0008600b          	bn.mov         w0, w16
 cd0:	0008e08b          	bn.mov         w1, w17
 cd4:	000ce50b          	bn.mov         w10, w25
 cd8:	000d658b          	bn.mov         w11, w26
 cdc:	92dff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 ce0:	00086c8b          	bn.mov         w25, w16
 ce4:	0008ed0b          	bn.mov         w26, w17
 ce8:	000de50b          	bn.mov         w10, w27
 cec:	000e658b          	bn.mov         w11, w28
 cf0:	0000680b          	bn.mov         w16, w0
 cf4:	0000e88b          	bn.mov         w17, w1
 cf8:	911ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 cfc:	00086d8b          	bn.mov         w27, w16
 d00:	0008ee0b          	bn.mov         w28, w17
 d04:	00008067          	jalr	x0,0(x1)

00000d08 <_otbn_local_app_ecc_p384_store_proj_randomize>:
 d08:	001fc12b          	bn.addi        w2, w31, 1
 d0c:	000fc1ab          	bn.addi        w3, w31, 0
 d10:	803fb1fb          	bn.rshi        w3, w31, w3 >> 128
 d14:	00c1152b          	bn.sub         w10, w2, w12
 d18:	00d1b5ab          	bn.subb        w11, w3, w13
 d1c:	00a1010b          	bn.sel         w2, w2, w10, c
 d20:	00b1818b          	bn.sel         w3, w3, w11, c
 d24:	0001650b          	bn.mov         w10, w2
 d28:	0001e58b          	bn.mov         w11, w3
 d2c:	00a00513          	addi	x10,x0,10
 d30:	00b00593          	addi	x11,x0,11
 d34:	08a9500b          	bn.sid         x10, 128(x18)
 d38:	0ab9500b          	bn.sid         x11, 160(x18)
 d3c:	01000613          	addi	x12,x0,16
 d40:	01100693          	addi	x13,x0,17
 d44:	00ca400b          	bn.lid         x12, 0(x20)
 d48:	02da400b          	bn.lid         x13, 32(x20)
 d4c:	8bdff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 d50:	00c9500b          	bn.sid         x12, 0(x18)
 d54:	02d9500b          	bn.sid         x13, 32(x18)
 d58:	00cac00b          	bn.lid         x12, 0(x21)
 d5c:	02dac00b          	bn.lid         x13, 32(x21)
 d60:	0001650b          	bn.mov         w10, w2
 d64:	0001e58b          	bn.mov         w11, w3
 d68:	8a1ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 d6c:	04c9500b          	bn.sid         x12, 64(x18)
 d70:	06d9500b          	bn.sid         x13, 96(x18)
 d74:	00008067          	jalr	x0,0(x1)

00000d78 <_otbn_local_app_ecc_p384_scalar_mult_int_p384>:
 d78:	00a00b13          	addi	x22,x0,10
 d7c:	00b00b93          	addi	x23,x0,11
 d80:	01000c13          	addi	x24,x0,16
 d84:	01100c93          	addi	x25,x0,17
 d88:	00000113          	addi	x2,x0,0
 d8c:	0028c08b          	bn.lid         x2++, 0(x17)
 d90:	0228c08b          	bn.lid         x2++, 32(x17)
 d94:	0029c08b          	bn.lid         x2++, 0(x19)
 d98:	0229c08b          	bn.lid         x2++, 32(x19)
 d9c:	c000b0fb          	bn.rshi        w1, w1, w0 >> 192
 da0:	c1f0307b          	bn.rshi        w0, w0, w31 >> 192
 da4:	c021b1fb          	bn.rshi        w3, w3, w2 >> 192
 da8:	c1f1317b          	bn.rshi        w2, w2, w31 >> 192
 dac:	00000113          	addi	x2,x0,0
 db0:	0c2f508b          	bn.sid         x2++, 192(x30)
 db4:	0e2f508b          	bn.sid         x2++, 224(x30)
 db8:	1c2f508b          	bn.sid         x2++, 448(x30)
 dbc:	1e2f508b          	bn.sid         x2++, 480(x30)
 dc0:	000f0913          	addi	x18,x30,0
 dc4:	f45ff0ef          	jal	x1,d08 <_otbn_local_app_ecc_p384_store_proj_randomize>
 dc8:	000f0db3          	add	x27,x30,x0
 dcc:	000f0d33          	add	x26,x30,x0
 dd0:	851ff0ef          	jal	x1,620 <_otbn_local_app_ecc_p384_proj_add_p384>
 dd4:	01900113          	addi	x2,x0,25
 dd8:	102f508b          	bn.sid         x2++, 256(x30)
 ddc:	122f508b          	bn.sid         x2++, 288(x30)
 de0:	142f508b          	bn.sid         x2++, 320(x30)
 de4:	162f508b          	bn.sid         x2++, 352(x30)
 de8:	182f508b          	bn.sid         x2++, 384(x30)
 dec:	1a2f508b          	bn.sid         x2++, 416(x30)
 df0:	200f0d13          	addi	x26,x30,512
 df4:	01e00113          	addi	x2,x0,30
 df8:	001fcf2b          	bn.addi        w30, w31, 1
 dfc:	042d508b          	bn.sid         x2++, 64(x26)
 e00:	002d500b          	bn.sid         x2, 0(x26)
 e04:	022d500b          	bn.sid         x2, 32(x26)
 e08:	062d500b          	bn.sid         x2, 96(x26)
 e0c:	082d500b          	bn.sid         x2, 128(x26)
 e10:	0a2d500b          	bn.sid         x2, 160(x26)
 e14:	0547107b          	loopi          448, 85
 e18:	000d0db3          	add	x27,x26,x0
 e1c:	805ff0ef          	jal	x1,620 <_otbn_local_app_ecc_p384_proj_add_p384>
 e20:	01900113          	addi	x2,x0,25
 e24:	002d508b          	bn.sid         x2++, 0(x26)
 e28:	022d508b          	bn.sid         x2++, 32(x26)
 e2c:	042d508b          	bn.sid         x2++, 64(x26)
 e30:	062d508b          	bn.sid         x2++, 96(x26)
 e34:	082d508b          	bn.sid         x2++, 128(x26)
 e38:	0a2d508b          	bn.sid         x2++, 160(x26)
 e3c:	00000113          	addi	x2,x0,0
 e40:	0e2f408b          	bn.lid         x2++, 224(x30)
 e44:	1e2f400b          	bn.lid         x2, 480(x30)
 e48:	0010647b          	bn.xor         w8, w0, w1
 e4c:	7c0021f3          	csrrs	x3,0x7c0,x0
 e50:	fff1c193          	xori	x3,x3,-1
 e54:	0021f193          	andi	x3,x3,2
 e58:	00719d93          	slli	x27,x3,0x7
 e5c:	01ed8db3          	add	x27,x27,x30
 e60:	ea9ff0ef          	jal	x1,d08 <_otbn_local_app_ecc_p384_store_proj_randomize>
 e64:	fbcff0ef          	jal	x1,620 <_otbn_local_app_ecc_p384_proj_add_p384>
 e68:	00000113          	addi	x2,x0,0
 e6c:	0c2f408b          	bn.lid         x2++, 192(x30)
 e70:	0e2f408b          	bn.lid         x2++, 224(x30)
 e74:	1c2f408b          	bn.lid         x2++, 448(x30)
 e78:	1e2f408b          	bn.lid         x2++, 480(x30)
 e7c:	0030c47b          	bn.or          w8, w1, w3
 e80:	00400113          	addi	x2,x0,4
 e84:	002d408b          	bn.lid         x2++, 0(x26)
 e88:	022d408b          	bn.lid         x2++, 32(x26)
 e8c:	042d408b          	bn.lid         x2++, 64(x26)
 e90:	062d408b          	bn.lid         x2++, 96(x26)
 e94:	082d408b          	bn.lid         x2++, 128(x26)
 e98:	0a2d408b          	bn.lid         x2++, 160(x26)
 e9c:	024c8c8b          	bn.sel         w25, w25, w4, m
 ea0:	025d0d0b          	bn.sel         w26, w26, w5, m
 ea4:	026d8d8b          	bn.sel         w27, w27, w6, m
 ea8:	027e0e0b          	bn.sel         w28, w28, w7, m
 eac:	028e8e8b          	bn.sel         w29, w29, w8, m
 eb0:	029f0f0b          	bn.sel         w30, w30, w9, m
 eb4:	01900113          	addi	x2,x0,25
 eb8:	002d508b          	bn.sid         x2++, 0(x26)
 ebc:	022d508b          	bn.sid         x2++, 32(x26)
 ec0:	042d508b          	bn.sid         x2++, 64(x26)
 ec4:	062d508b          	bn.sid         x2++, 96(x26)
 ec8:	082d508b          	bn.sid         x2++, 128(x26)
 ecc:	0a2d508b          	bn.sid         x2++, 160(x26)
 ed0:	0000002b          	bn.add         w0, w0, w0
 ed4:	0010a0ab          	bn.addc        w1, w1, w1
 ed8:	0021012b          	bn.add         w2, w2, w2
 edc:	0031a1ab          	bn.addc        w3, w3, w3
 ee0:	00000113          	addi	x2,x0,0
 ee4:	0c2f508b          	bn.sid         x2++, 192(x30)
 ee8:	0e2f508b          	bn.sid         x2++, 224(x30)
 eec:	1c2f508b          	bn.sid         x2++, 448(x30)
 ef0:	1e2f508b          	bn.sid         x2++, 480(x30)
 ef4:	001fc12b          	bn.addi        w2, w31, 1
 ef8:	000fc1ab          	bn.addi        w3, w31, 0
 efc:	803fb1fb          	bn.rshi        w3, w31, w3 >> 128
 f00:	00c1152b          	bn.sub         w10, w2, w12
 f04:	00d1b5ab          	bn.subb        w11, w3, w13
 f08:	00a1010b          	bn.sel         w2, w2, w10, c
 f0c:	00b1818b          	bn.sel         w3, w3, w11, c
 f10:	01000113          	addi	x2,x0,16
 f14:	01100193          	addi	x3,x0,17
 f18:	0001650b          	bn.mov         w10, w2
 f1c:	0001e58b          	bn.mov         w11, w3
 f20:	102f400b          	bn.lid         x2, 256(x30)
 f24:	123f400b          	bn.lid         x3, 288(x30)
 f28:	ee0ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 f2c:	102f500b          	bn.sid         x2, 256(x30)
 f30:	123f500b          	bn.sid         x3, 288(x30)
 f34:	0001650b          	bn.mov         w10, w2
 f38:	0001e58b          	bn.mov         w11, w3
 f3c:	142f400b          	bn.lid         x2, 320(x30)
 f40:	163f400b          	bn.lid         x3, 352(x30)
 f44:	ec4ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 f48:	142f500b          	bn.sid         x2, 320(x30)
 f4c:	163f500b          	bn.sid         x3, 352(x30)
 f50:	0001650b          	bn.mov         w10, w2
 f54:	0001e58b          	bn.mov         w11, w3
 f58:	182f400b          	bn.lid         x2, 384(x30)
 f5c:	1a3f400b          	bn.lid         x3, 416(x30)
 f60:	ea8ff0ef          	jal	x1,608 <_otbn_local_app_ecc_p384_p384_mulmod_p>
 f64:	182f500b          	bn.sid         x2, 384(x30)
 f68:	1a3f500b          	bn.sid         x3, 416(x30)
 f6c:	00008067          	jalr	x0,0(x1)

Disassembly of section .rodata.otbn.data:

00000000 <_otbn_local_app_ecc_p384__dmem_data_start>:
   0:	d3ec2aef          	jal	x21,fffc253e <_otbn_remote_app_ecc_p384__checksum+0xedefa26a>
   4:	c8ed                	c.beqz	x9,f6 <_otbn_local_app_ecc_p384__setup_p384+0x26>
   6:	2a85                	c.jal	176 <_otbn_remote_app_ecc_p384_scalar_d+0x16>
   8:	d19d                	c.beqz	x11,ffffff2e <_otbn_remote_app_ecc_p384__checksum+0xedf37c5a>
   a:	8a2e                	c.mv	x20,x11
   c:	398d                	c.jal	fffffc7e <_otbn_remote_app_ecc_p384__checksum+0xedf379aa>
   e:	c656                	c.swsp	x21,12(x2)
  10:	875a                	c.mv	x14,x22
  12:	088f5013          	unshfli	x0,x30,0x8
  16:	0314                	c.addi4spn	x13,x2,384
  18:	4112                	c.lwsp	x2,4(x2)
  1a:	fe81                	c.bnez	x13,ffffff32 <_otbn_remote_app_ecc_p384__checksum+0xedf37c5e>
  1c:	9c6e                	c.add	x24,x27
  1e:	181d                	c.addi	x16,-25
  20:	2d19                	c.jal	636 <_otbn_local_app_ecc_p384_proj_add_p384+0x16>
  22:	e3f8                	c.fsw	f14,68(x15)
  24:	988e056b          	0x988e056b
  28:	e7e4                	c.fsw	f9,76(x15)
  2a:	e23e                	c.fswsp	f15,4(x2)
  2c:	b3312fa7          	fsw	f19,-1217(x2)
	...

00000040 <_otbn_local_app_ecc_p384_p384_p>:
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

00000080 <_otbn_local_app_ecc_p384_p384_n>:
  80:	ccc52973          	csrrs	x18,0xccc,x10
  84:	196a                	c.slli	x18,0x3a
  86:	ecec                	c.fsw	f11,92(x9)
  88:	a77a                	c.fsdsp	f30,392(x2)
  8a:	48b0                	c.lw	x12,80(x9)
  8c:	0db2                	c.slli	x27,0xc
  8e:	581a                	c.lwsp	x16,164(x2)
  90:	2ddf f437 4d81      	0x4d81f4372ddf
  96:	ffffc763          	blt	x31,x31,fffff884 <_otbn_remote_app_ecc_p384__checksum+0xedf375b0>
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

000000c0 <_otbn_local_app_ecc_p384_p384_gx>:
  c0:	72760ab7          	lui	x21,0x72760
  c4:	5e38                	c.lw	x14,120(x12)
  c6:	3a54                	c.fld	f13,176(x12)
  c8:	296c                	c.fld	f11,208(x10)
  ca:	bf55                	c.j	7e <_otbn_local_app_ecc_p384__store_aff_proj+0xe>
  cc:	f25d                	c.bnez	x12,72 <_otbn_local_app_ecc_p384__store_aff_proj+0x2>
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

00000100 <_otbn_local_app_ecc_p384_p384_gy>:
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
 120:	dc29                	c.beqz	x8,7a <_otbn_local_app_ecc_p384__store_aff_proj+0xa>
 122:	9292                	c.add	x5,x4
 124:	5d9e98bf 96262c6f 	0x96262c6f5d9e98bf
 12c:	de4a                	c.swsp	x18,60(x2)
 12e:	00003617          	auipc	x12,0x3
	...

