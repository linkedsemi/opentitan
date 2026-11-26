# Test Report: 14_rsa_modexp_modes

## Summary

- **Date**: 2026-10-19 20:14:15
- **Duration**: 2487.956s
- **Total**: 9
- **Passed**: 9
- **Failed**: 0

## Result: PASS

## Test Method

向量来源：`modexp_test_vectors.txt`（`gen_modexp_vectors.py` 可复算），期望值同时用 Python `pow(base, exp, n)` 交叉校验。

模长到固件 mode 的映射：128 B -> `0x2a7` (4 limbs)，192 B -> `0x7c3` (6 limbs)，256 B -> `0x76b` (8 limbs)，384 B -> `0x378` (12 limbs)，512 B -> `0x70b` (16 limbs)。

384/512 B 回归：未包含（`--with-legacy` 开启；ISS 下 512 B 单次为小时级）。

额外用例：未知 mode `0x5a5` 必须触发 `unimp`。

## DMEM Layout

| Address | Symbol | Size | Description |
|---------|--------|------|-------------|
| 0x000 | mode  | 4 B   | 操作模式 |
| 0x020 | n     | 512 B | 模数（小端 limb 序，仅写 N*32 B） |
| 0x220 | d     | 512 B | 指数 |
| 0x420 | inout | 512 B | 输入底数 / 输出结果 |
| 0x620 | m0d   | 32 B  | Montgomery 常数 m0' |
| 0xc00 | RR    | 512 B | Montgomery 常数 RR（scratchpad） |
| 0xe00 | work_buf | 512 B | 中间结果（scratchpad） |

## Manual Test Guide

```python
from test_framework import OtbnSimulator
sim = OtbnSimulator("ls_otbn/14_rsa_modexp_modes/rsa_modexp_modes.elf")
sim.write_u32(0x000, 0x2a7)      # MODE_RSA_1024_MODEXP
sim.write_u256(0x020, 11)        # n  (4 limbs，128 B)
sim.write_u256(0x220, 5)         # d
sim.write_u256(0x420, 3)         # inout = base
sim.run()
print(sim.read_u256(0x420))      # pow(3, 5, 11) = 1
```

## Test Results

| # | Name | Status | Error |
|---|------|--------|-------|
| 1 | N128B_random | PASS |  |
| 2 | N192B_random | PASS |  |
| 3 | N256B_random | PASS |  |
| 4 | N4B_base1 | PASS |  |
| 5 | N4B_base0 | PASS |  |
| 6 | N4B_exp0 | PASS |  |
| 7 | N4B_exp1 | PASS |  |
| 8 | N4B_basenm1 | PASS |  |
| 9 | unknown_mode_unimp | PASS |  |

## Input / Output Comparison

### N128B_random

**Inputs:**
```
  nbytes       = 0x80
  mode         = 0x2a7
  n            = 0xf6db9b575f156db15d7521b7248407fb6cd395beb433aac9bb0cc5b9a0196fe4a4b11c5fb682e4323463a805a9f0a78ab606e1d1c251b89729debf3b526966537cd90070c345f6203d446075a1e29f396b1bcd2d06f0b8b1c013b1444eb4d25f7c79cdb13fc550d6a4def62b7d151e44df783cf4d5a70ab40a58f7b36252e2bd  (1024 bit)
  base         = 0x3c66a224816ffbff11966d8b5e9d1f199e44ada1d85ee36626a12990cf21a707d9f8e7e5b70c7709c4ddf902b348eecb0f8e2042a6884813576f4ecf35aa31d8c662866ad84cf328e92d124dd482dde9c5cc618b30146b25a3327f4a8244d5acab4d6d46b16b38cb8a2962679cffeb71b8004092f9e22b921b38eefa6bced786  (1022 bit)
  exp          = 0xd946d111e1b3dd75d89ef93a0414410ee52cec753f57f80f079e03318d619b094b86f3d7fbd46bc1df2cd35c0cee93edbb50d887f7d3d0f87a9f05df1ef65bc36d4f024a1e2be04907f14cba4d8c006d6e6bbdab531b31be83418144d61a971817c4ee5e2746437720b4179b06d59f4cb6ec7f9024a81c3301989b1fb87a2a06  (1024 bit)
```

**Expected (Python reference):**
```
  result       = 0x43a0a7be3c6bf5b9c8a4d0f6b5ac609ce0e5e4d559136f8b27da67de7bd5512c220384e5bcee1efbdb3691e24aa205cab47c53001637136b01147de5714de036adcc6e49eecbddd434fffb7fd2bf1ca7fd8fb29018d2357b24b5ea62a9db91533b582c4474b2b84b24fb9b858a426353cbfbac13b3674dbeb34fb83975ede3b  (1019 bit)
```

**Actual (OTBN firmware output):**
```
  result       = 0x43a0a7be3c6bf5b9c8a4d0f6b5ac609ce0e5e4d559136f8b27da67de7bd5512c220384e5bcee1efbdb3691e24aa205cab47c53001637136b01147de5714de036adcc6e49eecbddd434fffb7fd2bf1ca7fd8fb29018d2357b24b5ea62a9db91533b582c4474b2b84b24fb9b858a426353cbfbac13b3674dbeb34fb83975ede3b  (1019 bit)
  insn_count   = 0x287032
```


### N192B_random

**Inputs:**
```
  nbytes       = 0xc0
  mode         = 0x7c3
  n            = 0xdd3d26d044b2cf4e911b6d04510f8527ea755e4ce9eaee91265c766c2ecf49ddf4e6a467a710241d8b1c59532e59234aa36f572793ebf5199175a4f40a28d85cc41c7f13698a671e7c7d79366ccfb99a9b812cd0ff6590fe7fb8360eba51b1d8623c8224506c15b55d51774d7b0630992b29455d8731d21b25ed4c4954a63a804209d4a3e6a6298631f0e9810a1aaa272ecfd35a1e290023df9c2d4e83e1c84f8dd9c573b835296a83cbe246e43220f28f6a928aa727e10c75f46d0395c76d4d  (1536 bit)
  base         = 0x17f0d4a81770aa4edd5b1c98fc9f1fb2ef9ace3efd290bac49e39b97c884ca504301e34d0a44a6b9025406c9bc1a6364c2f86294c4e24fb0fd64b9e5bd0edb5a4c744670fbdd5d0b0cabb19545da2336009bfc3b4eb832d5079a2474df5c946567e4d652120984629605b44f26b0892fa27b18474f18c672fa42fe7cc34850e4e4d3f28a84990a81e625bc4535b00495c42192ad002d93dca8cb25ba529050a693dfb4b3ee4aae023485b84b032c273f71985eb13a8839190e4bd00558bc15e7  (1533 bit)
  exp          = 0xd936222a14b33852fda890855c3aff27211be5b82a4d8edb33f2d2dd61779952cf635e77fea59cb1e6eca7ae8732e00310a4528c978f825530e73ec6d5b0730f1922b747ff5aa8666d44628485703afe98a0bd9e8c5020f04167ae4cf27e888ef7036ae175eefafeb12a1d57b7fd03cf2f748dcaa515eb2990e15629a3c1d33ae1ea4da06923afc9c6c07a70865feb121b41b95267488f8753050dde5ad658367d3a73af60ac3dbd7338b17bcc6d2ab9020b9c8be715f6fb62c162349df2695e  (1536 bit)
```

**Expected (Python reference):**
```
  result       = 0x6cd71df11df3717ec1db5b88dafca6167b2306e767c98abf1f538161edd31db5cce3090e76ef0b3d4bd23915d82c04be6f7188b9b295cfc58951b1216dbcf0a9f8c420815e0ad3ee7ff222eb78798808122a7268ffd8c7726dd5de52c75ae136308153005e3aaf8ce2afe85cc06481d67ee787bf9e79d6988421507dddd52ae4e8a5378f3704168cc3b984639edf06faf7aa8d8198890c98ce51fb1d46b66aa8da76411eca26201c2453babc84c002152ee8d2d8aeb80a6966cc5a59be740030  (1535 bit)
```

**Actual (OTBN firmware output):**
```
  result       = 0x6cd71df11df3717ec1db5b88dafca6167b2306e767c98abf1f538161edd31db5cce3090e76ef0b3d4bd23915d82c04be6f7188b9b295cfc58951b1216dbcf0a9f8c420815e0ad3ee7ff222eb78798808122a7268ffd8c7726dd5de52c75ae136308153005e3aaf8ce2afe85cc06481d67ee787bf9e79d6988421507dddd52ae4e8a5378f3704168cc3b984639edf06faf7aa8d8198890c98ce51fb1d46b66aa8da76411eca26201c2453babc84c002152ee8d2d8aeb80a6966cc5a59be740030  (1535 bit)
  insn_count   = 0x7e6811
```


### N256B_random

**Inputs:**
```
  nbytes       = 0x100
  mode         = 0x76b
  n            = 0x97a9e5af46eecfd829788243c8e47998d58d575291a7f649c84d5e278e4149122962ef12ceac0de0109f2b49d71a896de0e5cf7acfb272f5740acf545ea72a94fc729fc1fdab7cca2cfd68f8baa9916f34a600169aaedff0f47ec6b618011e107356bb0c4be3b3983ff6d4a52779b7883a609a22bfd71ede743b03320b461029492519c5962f21803640cd3ca88419f3358047a18a096164b1bfd8d92a821c1ad67b494749f60d59c7020f3c92124b34ca54a9ff4e76b2315d88dd947bb38bfcf9da5407ed917c0dd307e5fec2bb0cd8ff724925863419a6809afa60291691f8feaf47d7a6fecc6327daaacdb2d01bf5b8547fbd9053397ac22458bcd623bceb  (2048 bit)
  base         = 0x209042fee6851111c610bdec57590ad14cc53886731f2346b8e3de2a705f5f611a7f2c5bd44d67bbede7a3573ae22351e253ea7d3fa7e1e65f50ce9939527456c8a0cc5625c8585d188d89c0dde361941b824530598fd79f601618e03ae241c1fd0bdd721a7e73c8bc08990924ae05b837bfbe440a67f5e58956140e259270687c349d8838e3ee614204439253ea771ede4a8f88ca7d4a778a0b60a502e9a47eab53372c58435c6a978053a01cd672c9fc66ce02975f8fb3ac9dd15cdf9d70f12444fb01d3bdc021b6214042a94cc30ef34de6440ce235401a3a8d85ecdb2606c447a6fbb54b9c5214b67b93571d9d6a71f2223ff559a0f9f65923cd85132c87  (2046 bit)
  exp          = 0x8edfb7d29e7d60b272510df00343c75764f191386656f5d6f8f35a22d07b63f025ca7e58b6e2272a81437ef23f6b75a6f3269d92ce44f9917e8c99303de71579d79f0451bb2ca4524004a23357bf3ef5abe0ae4dfc6a791ba87c7ffbb42fa02c0cfb4949438000a5da91dcd795542cb88f9d0bf5bb97b71089bf00fcbbd109f76f5828fcf349e443f5263c3f549fe149e98773c6d7a893452416ce31349c3174b985f9f761ffc33503e1177a24becc39dda505d68dc50088d80afcaab1d3f028aa7c3221a05853035825e84405bc6d7214197bea6973b9f33705756b506e7510d303db61c34a751e2ae239002a5c798519ef5d97ae588b574a3df30084e60304  (2048 bit)
```

**Expected (Python reference):**
```
  result       = 0x8866d8cc553043a5ea924867eff9a17e42e4e5f02fe9a2558ce20a784a0c3bfc194a90540160305b641eaee92f0a84a55a3f0e9955d530fd9d72228ba96a6bd964fccea9ae263d5442fe15b681fcbd54f5fff9cb00f29c1a5b76f1f996fe26ac2a7c38e2874abbbc92e4dd405aec2acb5f06455817b42f03a3b36e2146e99188ae80e2411a7cfc69f0b704561691f2419a0c3f26ced83bc58dd0c0c4e8b5d7704b4858db2c1b1acf618b5af194e869e67259c341e84993ef836f016af26cb6dbf614f84c1b5af28752701fac0e6158ca305703168d4548efae8bd819979ac99fbd2ee5d7de8a1c98272ea47c79a916c29b8fea483409ec10922b3053a5b1b310  (2048 bit)
```

**Actual (OTBN firmware output):**
```
  result       = 0x8866d8cc553043a5ea924867eff9a17e42e4e5f02fe9a2558ce20a784a0c3bfc194a90540160305b641eaee92f0a84a55a3f0e9955d530fd9d72228ba96a6bd964fccea9ae263d5442fe15b681fcbd54f5fff9cb00f29c1a5b76f1f996fe26ac2a7c38e2874abbbc92e4dd405aec2acb5f06455817b42f03a3b36e2146e99188ae80e2411a7cfc69f0b704561691f2419a0c3f26ced83bc58dd0c0c4e8b5d7704b4858db2c1b1acf618b5af194e869e67259c341e84993ef836f016af26cb6dbf614f84c1b5af28752701fac0e6158ca305703168d4548efae8bd819979ac99fbd2ee5d7de8a1c98272ea47c79a916c29b8fea483409ec10922b3053a5b1b310  (2048 bit)
  insn_count   = 0x12039d8
```


### N4B_base1

**Inputs:**
```
  nbytes       = 0x80
  mode         = 0x2a7
  n            = 0xf6db9b575f156db15d7521b7248407fb6cd395beb433aac9bb0cc5b9a0196fe4a4b11c5fb682e4323463a805a9f0a78ab606e1d1c251b89729debf3b526966537cd90070c345f6203d446075a1e29f396b1bcd2d06f0b8b1c013b1444eb4d25f7c79cdb13fc550d6a4def62b7d151e44df783cf4d5a70ab40a58f7b36252e2bd  (1024 bit)
  base         = 0x1
  exp          = 0x3039
```

**Expected (Python reference):**
```
  result       = 0x1
```

**Actual (OTBN firmware output):**
```
  result       = 0x1
  insn_count   = 0x287032
```


### N4B_base0

**Inputs:**
```
  nbytes       = 0x80
  mode         = 0x2a7
  n            = 0xf6db9b575f156db15d7521b7248407fb6cd395beb433aac9bb0cc5b9a0196fe4a4b11c5fb682e4323463a805a9f0a78ab606e1d1c251b89729debf3b526966537cd90070c345f6203d446075a1e29f396b1bcd2d06f0b8b1c013b1444eb4d25f7c79cdb13fc550d6a4def62b7d151e44df783cf4d5a70ab40a58f7b36252e2bd  (1024 bit)
  base         = 0x0
  exp          = 0x3039
```

**Expected (Python reference):**
```
  result       = 0x0
```

**Actual (OTBN firmware output):**
```
  result       = 0x0
  insn_count   = 0x287032
```


### N4B_exp0

**Inputs:**
```
  nbytes       = 0x80
  mode         = 0x2a7
  n            = 0xf6db9b575f156db15d7521b7248407fb6cd395beb433aac9bb0cc5b9a0196fe4a4b11c5fb682e4323463a805a9f0a78ab606e1d1c251b89729debf3b526966537cd90070c345f6203d446075a1e29f396b1bcd2d06f0b8b1c013b1444eb4d25f7c79cdb13fc550d6a4def62b7d151e44df783cf4d5a70ab40a58f7b36252e2bd  (1024 bit)
  base         = 0x3ade68b1
  exp          = 0x0
```

**Expected (Python reference):**
```
  result       = 0x1
```

**Actual (OTBN firmware output):**
```
  result       = 0x1
  insn_count   = 0x287032
```


### N4B_exp1

**Inputs:**
```
  nbytes       = 0x80
  mode         = 0x2a7
  n            = 0xf6db9b575f156db15d7521b7248407fb6cd395beb433aac9bb0cc5b9a0196fe4a4b11c5fb682e4323463a805a9f0a78ab606e1d1c251b89729debf3b526966537cd90070c345f6203d446075a1e29f396b1bcd2d06f0b8b1c013b1444eb4d25f7c79cdb13fc550d6a4def62b7d151e44df783cf4d5a70ab40a58f7b36252e2bd  (1024 bit)
  base         = 0x3ade68b1
  exp          = 0x1
```

**Expected (Python reference):**
```
  result       = 0x3ade68b1
```

**Actual (OTBN firmware output):**
```
  result       = 0x3ade68b1
  insn_count   = 0x287032
```


### N4B_basenm1

**Inputs:**
```
  nbytes       = 0x80
  mode         = 0x2a7
  n            = 0xf6db9b575f156db15d7521b7248407fb6cd395beb433aac9bb0cc5b9a0196fe4a4b11c5fb682e4323463a805a9f0a78ab606e1d1c251b89729debf3b526966537cd90070c345f6203d446075a1e29f396b1bcd2d06f0b8b1c013b1444eb4d25f7c79cdb13fc550d6a4def62b7d151e44df783cf4d5a70ab40a58f7b36252e2bd  (1024 bit)
  base         = 0xf6db9b575f156db15d7521b7248407fb6cd395beb433aac9bb0cc5b9a0196fe4a4b11c5fb682e4323463a805a9f0a78ab606e1d1c251b89729debf3b526966537cd90070c345f6203d446075a1e29f396b1bcd2d06f0b8b1c013b1444eb4d25f7c79cdb13fc550d6a4def62b7d151e44df783cf4d5a70ab40a58f7b36252e2bc  (1024 bit)
  exp          = 0x309
```

**Expected (Python reference):**
```
  result       = 0xf6db9b575f156db15d7521b7248407fb6cd395beb433aac9bb0cc5b9a0196fe4a4b11c5fb682e4323463a805a9f0a78ab606e1d1c251b89729debf3b526966537cd90070c345f6203d446075a1e29f396b1bcd2d06f0b8b1c013b1444eb4d25f7c79cdb13fc550d6a4def62b7d151e44df783cf4d5a70ab40a58f7b36252e2bc  (1024 bit)
```

**Actual (OTBN firmware output):**
```
  result       = 0xf6db9b575f156db15d7521b7248407fb6cd395beb433aac9bb0cc5b9a0196fe4a4b11c5fb682e4323463a805a9f0a78ab606e1d1c251b89729debf3b526966537cd90070c345f6203d446075a1e29f396b1bcd2d06f0b8b1c013b1444eb4d25f7c79cdb13fc550d6a4def62b7d151e44df783cf4d5a70ab40a58f7b36252e2bc  (1024 bit)
  insn_count   = 0x287032
```


### unknown_mode_unimp

**Inputs:**
```
  mode         = 0x5a5
```

**Expected (Python reference):**
```
  error        = 0x1
```

**Actual (OTBN firmware output):**
```
  error        = OTBN execution error: ERR_BITS = 0x00000008
```

