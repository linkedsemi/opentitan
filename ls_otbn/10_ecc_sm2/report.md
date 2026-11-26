# Test Report: 10_ecc_sm2

## Summary

- **Date**: 2026-05-27 21:24:31
- **Duration**: 169.548s
- **Total**: 8
- **Passed**: 8
- **Failed**: 0

## Result: PASS

## Test Method

本测试使用 **Python `ecdsa` 库自定义的 SM2 曲线** 作为黄金参考，与 OTBN 固件 `EC_POINT_*_SM2` 的计算结果进行逐 bit 对比。

SM2 曲线参数（与国标 GM/T 0003.1-2012 一致）：
- p = 0xFFFFFFFE...FFFFFFFFFFFFFFFF
- a = 0xFFFFFFFE...FFFFFFFFFFFFFFFC
- b = 0x28E9FA9E...D940E93
- Gx = 0x32C4AE2C...34C74C7
- Gy = 0xBC3736A2...39F0A0

测试流程：
1. Python 使用 ecdsa 库计算参考结果
2. 将输入写入 DMEM，运行 OTBN 对应模式
3. 读取 OTBN 输出与 Python 参考值对比
4. 断言相等，否则标记为 FAIL

## DMEM Layout

| Address | Symbol | Size | Description |
|---------|--------|------|-------------|
| 0x0E0   | mode   | 4 B  | 操作模式 |
| 0x0E4   | curve_id | 4 B | 曲线标识 (0x200 = SM2) |
| 0x0E8   | ok     | 4 B  | 状态返回值 |
| 0x100   | scalar_d | 64 B | 标量 d（前 32 字节有效） |
| 0x140   | scalar_u | 64 B | 标量 u（前 32 字节有效） |
| 0x180   | x      | 32 B | 点坐标 x |
| 0x1A0   | y      | 32 B | 点坐标 y |
| 0x1C0   | point_q_x | 32 B | 第二个点 Q 的 x |
| 0x1E0   | point_q_y | 32 B | 第二个点 Q 的 y |

## Test Results

| # | Name | Status | Error |
|---|------|--------|-------|
| 1 | curve_init | PASS |  |
| 2 | curve_init_invalid | PASS |  |
| 3 | base_mult_d1 | PASS |  |
| 4 | base_mult_rand | PASS |  |
| 5 | base_mult_rand2 | PASS |  |
| 6 | scalar_mult_rand | PASS |  |
| 7 | point_add_g_g | PASS |  |
| 8 | double_scalar | PASS |  |

## Input / Output Comparison

### curve_init

**Inputs:**
```
  type         = curve_init
```

**Expected (Python reference):**
```
  ok           = 0x1
```

**Actual (OTBN firmware output):**
```
  ok           = 0x1
```


### curve_init_invalid

**Inputs:**
```
  type         = curve_init_invalid
```

**Expected (Python reference):**
```
  ok           = 0x0
```

**Actual (OTBN firmware output):**
```
  ok           = 0x0
```


### base_mult_d1

**Inputs:**
```
  type         = base_mult
  d            = 0x1
```

**Expected (Python reference):**
```
  x            = 0x32c4ae2c1f1981195f9904466a39c9948fe30bbff2660be1715a4589334c74c7  (254 bit)
  y            = 0xbc3736a2f4f6779c59bdcee36b692153d0a9877cc62a474002df32e52139f0a0  (256 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x32c4ae2c1f1981195f9904466a39c9948fe30bbff2660be1715a4589334c74c7  (254 bit)
  y            = 0xbc3736a2f4f6779c59bdcee36b692153d0a9877cc62a474002df32e52139f0a0  (256 bit)
```


### base_mult_rand

**Inputs:**
```
  type         = base_mult
  d            = 0x6247eb01e3eebcf50588059fd8c2b191e2869e1c1b0e4af2823c5a2c1593578c  (255 bit)
```

**Expected (Python reference):**
```
  x            = 0xd25be8630368f994e8b931e5d0e05c3fb6ec228839ce0068f07f21f46a5f9ba  (252 bit)
  y            = 0x1896e348b7ef02d3e44019ad5bc0a3601e78a112f80f34cb9c236244f866257c  (253 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0xd25be8630368f994e8b931e5d0e05c3fb6ec228839ce0068f07f21f46a5f9ba  (252 bit)
  y            = 0x1896e348b7ef02d3e44019ad5bc0a3601e78a112f80f34cb9c236244f866257c  (253 bit)
```


### base_mult_rand2

**Inputs:**
```
  type         = base_mult
  d            = 0x9b0588e4716ed30ea92c7c377fe97e452f5d030e4d9073f105dd8848af707111  (256 bit)
```

**Expected (Python reference):**
```
  x            = 0x2bcfd25c494028eae7585a47b5ffdfa0127844cc82262bcd9da92aa0806a5756  (254 bit)
  y            = 0x1d7a1b8b596b7d581336800ebb2cd68a92e2c9720c7dd6384ccccb2ce7735a3  (249 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x2bcfd25c494028eae7585a47b5ffdfa0127844cc82262bcd9da92aa0806a5756  (254 bit)
  y            = 0x1d7a1b8b596b7d581336800ebb2cd68a92e2c9720c7dd6384ccccb2ce7735a3  (249 bit)
```


### scalar_mult_rand

**Inputs:**
```
  type         = scalar_mult
  d            = 0x24abd744fcca73b21c002fba61efc7535d527fba6207d5c0893a4e32ee0eb0bf  (254 bit)
  sx           = 0x32424f43734650b1418348236db383a060ecd822c74e0ba2d006e8737825b7ce  (254 bit)
  sy           = 0x244ae192be991e41d1299a626a4ce9f24c03b302205fcd9d701eb1950c4d5ef  (250 bit)
```

**Expected (Python reference):**
```
  x            = 0xc44478bf9e7b946fe8c083ab7a929345d0c824ab8faf4f501513c60c0469c26b  (256 bit)
  y            = 0x811ccac5dd1c168b0ce9c37a7d0f3add482af1b578d48edaca1a8b876868293c  (256 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0xc44478bf9e7b946fe8c083ab7a929345d0c824ab8faf4f501513c60c0469c26b  (256 bit)
  y            = 0x811ccac5dd1c168b0ce9c37a7d0f3add482af1b578d48edaca1a8b876868293c  (256 bit)
```


### point_add_g_g

**Inputs:**
```
  type         = point_add
  s1x          = 0x32c4ae2c1f1981195f9904466a39c9948fe30bbff2660be1715a4589334c74c7  (254 bit)
  s1y          = 0xbc3736a2f4f6779c59bdcee36b692153d0a9877cc62a474002df32e52139f0a0  (256 bit)
  s2x          = 0x32c4ae2c1f1981195f9904466a39c9948fe30bbff2660be1715a4589334c74c7  (254 bit)
  s2y          = 0xbc3736a2f4f6779c59bdcee36b692153d0a9877cc62a474002df32e52139f0a0  (256 bit)
```

**Expected (Python reference):**
```
  x            = 0x56cefd60d7c87c000d58ef57fa73ba4d9c0dfa08c08a7331495c2e1da3f2bd52  (255 bit)
  y            = 0x31b7e7e6cc8189f668535ce0f8eaf1bd6de84c182f6c8e716f780d3a970a23c3  (254 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x56cefd60d7c87c000d58ef57fa73ba4d9c0dfa08c08a7331495c2e1da3f2bd52  (255 bit)
  y            = 0x31b7e7e6cc8189f668535ce0f8eaf1bd6de84c182f6c8e716f780d3a970a23c3  (254 bit)
```


### double_scalar

**Inputs:**
```
  type         = double_scalar
  d            = 0x914ce9a4468ea39d8bd1b1bb87ed81d8a7deb52ebc4f0f0a27824e80927b1aa3  (256 bit)
  u            = 0x128aa942b69ba8043c8223df93a43933d0beb9b11c583a7e54fe031b8c877c11  (253 bit)
  sx           = 0x32c4ae2c1f1981195f9904466a39c9948fe30bbff2660be1715a4589334c74c7  (254 bit)
  sy           = 0xbc3736a2f4f6779c59bdcee36b692153d0a9877cc62a474002df32e52139f0a0  (256 bit)
  q1x          = 0x32c4ae2c1f1981195f9904466a39c9948fe30bbff2660be1715a4589334c74c7  (254 bit)
  q1y          = 0xbc3736a2f4f6779c59bdcee36b692153d0a9877cc62a474002df32e52139f0a0  (256 bit)
```

**Expected (Python reference):**
```
  x            = 0x969d03f76f8ae2c25bbcf4d037c9787b08a48869c37d557237956ed30aa1025  (252 bit)
  y            = 0x9c78762aaef1883b83259025904d160d40008888ef25b4ef986757fd8373a45f  (256 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x969d03f76f8ae2c25bbcf4d037c9787b08a48869c37d557237956ed30aa1025  (252 bit)
  y            = 0x9c78762aaef1883b83259025904d160d40008888ef25b4ef986757fd8373a45f  (256 bit)
```

