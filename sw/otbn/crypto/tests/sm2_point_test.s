

.section .text.start


sm2_point_test:
  la    x21, x
  la    x22, y
  jal   x1,valid_point
  ecall

.section .data
/* public key x-coordinate */
.globl x
.balign 32
x:
  .word 0x331A8308
  .word 0x7EB00BEF
  .word 0xBB2FF631
  .word 0xEF5DDEB0
  .word 0x273747D7
  .word 0xBA880429
  .word 0x4E9C91F7
  .word 0xB9C9A6E0

/* public key y-coordinate */
.globl y
.balign 32
y:
  .word 0x24620207
  .word 0x347B483E
  .word 0x4162F5AF
  .word 0x87C018FB
  .word 0x1872266C
  .word 0x6EADDDB8
  .word 0x993F3F5D
  .word 0x1A6994B8
