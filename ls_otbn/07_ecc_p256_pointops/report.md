# Test Report: 07_ecc_p256

## Summary

- **Date**: 2026-05-27 21:22:13
- **Duration**: 144.404s
- **Total**: 8
- **Passed**: 8
- **Failed**: 0

## Result: PASS

## Test Method

本测试使用 **Python `ecdsa` 库自定义的 SECP256R1 曲线** 作为黄金参考，与 OTBN 固件 `EC_POINT_*_P256` 的计算结果进行逐 bit 对比。

P-256 曲线参数（与 NIST SP 800-186 一致）：
- p = 0xFFFFFFFF...FFFFFFFFFFFFFFFF
- a = 0xFFFFFFFF...FFFFFFFC
- b = 0x5AC635D8...7D2604B
- Gx = 0x6B17D1F2...98C296
- Gy = 0x4FE342E2...F51F5

测试流程：
1. Python 使用 ecdsa 库计算参考结果
2. 将输入写入 DMEM，运行 OTBN 对应模式
3. 读取 OTBN 输出与 Python 参考值对比
4. 断言相等，否则标记为 FAIL

## DMEM Layout

| Address | Symbol | Size | Description |
|---------|--------|------|-------------|
| 0x0E0   | mode   | 4 B  | 操作模式 |
| 0x0E4   | curve_id | 4 B | 曲线标识 (0x100 = P256) |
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
  x            = 0x6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296  (255 bit)
  y            = 0x4fe342e2fe1a7f9b8ee7eb4a7c0f9e162bce33576b315ececbb6406837bf51f5  (255 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296  (255 bit)
  y            = 0x4fe342e2fe1a7f9b8ee7eb4a7c0f9e162bce33576b315ececbb6406837bf51f5  (255 bit)
```


### base_mult_rand

**Inputs:**
```
  type         = base_mult
  d            = 0x8b83e7fe774b012b492ea4cad4a05939cd1a505237add44fc1d2676b511af522  (256 bit)
```

**Expected (Python reference):**
```
  x            = 0xe805714820a9c83d99dc117f2b880db2f915bbfa30f9cd1ec648837886a9c9d8  (256 bit)
  y            = 0x6f07669ed6a77686f816ea7af2726a4edfc41c592a472b4f840b0ac662384faa  (255 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0xe805714820a9c83d99dc117f2b880db2f915bbfa30f9cd1ec648837886a9c9d8  (256 bit)
  y            = 0x6f07669ed6a77686f816ea7af2726a4edfc41c592a472b4f840b0ac662384faa  (255 bit)
```


### base_mult_rand2

**Inputs:**
```
  type         = base_mult
  d            = 0x86675ec642af9fa46ceeac3ccb47ad777624047973bfb0ec445cf6c2edd681d4  (256 bit)
```

**Expected (Python reference):**
```
  x            = 0x7cd242ea7eee8e4d99677c6860e3995bac8a4f6be3a8d71cd6c9c06c3320f757  (255 bit)
  y            = 0xb5de7f522dfa438194cd997f499c1d393e376d7d4a0ce3c36064a76ca8b6f9e8  (256 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x7cd242ea7eee8e4d99677c6860e3995bac8a4f6be3a8d71cd6c9c06c3320f757  (255 bit)
  y            = 0xb5de7f522dfa438194cd997f499c1d393e376d7d4a0ce3c36064a76ca8b6f9e8  (256 bit)
```


### scalar_mult_rand

**Inputs:**
```
  type         = scalar_mult
  d            = 0xfc60e1e66d242784a5feee4376e803f14dc0837b2c3c4de960030c14e3f5566f  (256 bit)
  sx           = 0x57d6e31b0ab67b84f7210ee03dc859a2a26949e7836d4b56c96ce3d3103da62b  (255 bit)
  sy           = 0x8ea8bb89808b33dae9cd45b9f6bc4bbe2514dabaa5f601729dba8975b94a6bf8  (256 bit)
```

**Expected (Python reference):**
```
  x            = 0x74737ef8e0b33e64eaae64c395d70893eecf11214859e18387ae8451797f07ed  (255 bit)
  y            = 0x4ddd85f95cf7b3a620a0c6c97e9208ff9cb1e23bb88ab84aef16624f5c3fc3da  (255 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x74737ef8e0b33e64eaae64c395d70893eecf11214859e18387ae8451797f07ed  (255 bit)
  y            = 0x4ddd85f95cf7b3a620a0c6c97e9208ff9cb1e23bb88ab84aef16624f5c3fc3da  (255 bit)
```


### point_add_g_g

**Inputs:**
```
  type         = point_add
  s1x          = 0x6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296  (255 bit)
  s1y          = 0x4fe342e2fe1a7f9b8ee7eb4a7c0f9e162bce33576b315ececbb6406837bf51f5  (255 bit)
  s2x          = 0x6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296  (255 bit)
  s2y          = 0x4fe342e2fe1a7f9b8ee7eb4a7c0f9e162bce33576b315ececbb6406837bf51f5  (255 bit)
```

**Expected (Python reference):**
```
  x            = 0x7cf27b188d034f7e8a52380304b51ac3c08969e277f21b35a60b48fc47669978  (255 bit)
  y            = 0x7775510db8ed040293d9ac69f7430dbba7dade63ce982299e04b79d227873d1  (251 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x7cf27b188d034f7e8a52380304b51ac3c08969e277f21b35a60b48fc47669978  (255 bit)
  y            = 0x7775510db8ed040293d9ac69f7430dbba7dade63ce982299e04b79d227873d1  (251 bit)
```


### double_scalar

**Inputs:**
```
  type         = double_scalar
  d            = 0x7c6133e2ca513b978d6301ceb864f1284d53f3aaffc0b62156addad86106330a  (255 bit)
  u            = 0xf16dc16e28de057d459e313114c5e855e687067bd0b78c8359bcfb0c37908d3  (252 bit)
  sx           = 0x6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296  (255 bit)
  sy           = 0x4fe342e2fe1a7f9b8ee7eb4a7c0f9e162bce33576b315ececbb6406837bf51f5  (255 bit)
  q1x          = 0x6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296  (255 bit)
  q1y          = 0x4fe342e2fe1a7f9b8ee7eb4a7c0f9e162bce33576b315ececbb6406837bf51f5  (255 bit)
```

**Expected (Python reference):**
```
  x            = 0x4f1116d3494258488ae1b16b595d61f38b44edd63af44e6b536a66f00b284f96  (255 bit)
  y            = 0xd5c8cafc7bbe899d2aa4ae2bd7fd49f783cecea6245d641e28b64865130d66fb  (256 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x4f1116d3494258488ae1b16b595d61f38b44edd63af44e6b536a66f00b284f96  (255 bit)
  y            = 0xd5c8cafc7bbe899d2aa4ae2bd7fd49f783cecea6245d641e28b64865130d66fb  (256 bit)
```

