# Test Report: 08_ecc_p384

## Summary

- **Date**: 2026-05-27 21:20:41
- **Duration**: 415.700s
- **Total**: 9
- **Passed**: 9
- **Failed**: 0

## Result: PASS

## Test Method

本测试使用 **Python `ecdsa` 库自定义的 SECP384R1 曲线** 作为黄金参考，与 OTBN 固件 `EC_POINT_*_P384` 的计算结果进行逐 bit 对比。

P-384 曲线参数（与 NIST SP 800-186 一致）：
- p = 0xFFFFFFFFFFFFFFFF...FFFFFFFF
- a = 0xFFFFFFFFFFFFFFFF...FFFFFFFC
- b = 0xB3312FA7...3EC2AEF
- Gx = 0xAA87CA22...2760AB7
- Gy = 0x3617DE4A...90EA0E5F

测试流程：
1. Python 使用 ecdsa 库计算参考结果
2. 将输入写入 DMEM，运行 OTBN 对应模式
3. 读取 OTBN 输出与 Python 参考值对比
4. 断言相等，否则标记为 FAIL

## DMEM Layout

| Address | Symbol | Size | Description |
|---------|--------|------|-------------|
| 0x140   | mode   | 4 B  | 操作模式 |
| 0x144   | curve_id | 4 B | 曲线标识 (0x200 = P384) |
| 0x148   | ok     | 4 B  | 状态返回值 |
| 0x160   | scalar_d | 64 B | 标量 d（前 48 字节有效） |
| 0x1A0   | scalar_u | 64 B | 标量 u（前 48 字节有效） |
| 0x1E0   | px     | 64 B | 输入点 S 坐标 x |
| 0x220   | py     | 64 B | 输入点 S 坐标 y |
| 0x260   | qx     | 64 B | 第二个点 Q 的 x |
| 0x2A0   | qy     | 64 B | 第二个点 Q 的 y |
| 0x2E0   | rx     | 64 B | 结果 x |
| 0x320   | ry     | 64 B | 结果 y |

## Test Results

| # | Name | Status | Error |
|---|------|--------|-------|
| 1 | curve_init | PASS |  |
| 2 | curve_init_invalid | PASS |  |
| 3 | base_mult_d1 | PASS |  |
| 4 | base_mult_d0 | PASS |  |
| 5 | base_mult_rand | PASS |  |
| 6 | base_mult_rand2 | PASS |  |
| 7 | scalar_mult_rand | PASS |  |
| 8 | point_add_g_g | PASS |  |
| 9 | double_scalar | PASS |  |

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
  x            = 0xaa87ca22be8b05378eb1c71ef320ad746e1d3b628ba79b9859f741e082542a385502f25dbf55296c3a545e3872760ab7  (384 bit)
  y            = 0x3617de4a96262c6f5d9e98bf9292dc29f8f41dbd289a147ce9da3113b5f0b8c00a60b1ce1d7e819d7a431d7c90ea0e5f  (382 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0xaa87ca22be8b05378eb1c71ef320ad746e1d3b628ba79b9859f741e082542a385502f25dbf55296c3a545e3872760ab7  (384 bit)
  y            = 0x3617de4a96262c6f5d9e98bf9292dc29f8f41dbd289a147ce9da3113b5f0b8c00a60b1ce1d7e819d7a431d7c90ea0e5f  (382 bit)
```


### base_mult_d0

**Inputs:**
```
  type         = base_mult
  d            = 0x0
```

**Expected (Python reference):**
```
  x            = 0x0
  y            = 0x0
```

**Actual (OTBN firmware output):**
```
  x            = 0x0
  y            = 0x0
```


### base_mult_rand

**Inputs:**
```
  type         = base_mult
  d            = 0x29930279d97a9ef815cc8f30644995044cbe3c7ca77e91f14052ff1a1b11caac7e096f0adec024c63cbb651dfd993839  (382 bit)
```

**Expected (Python reference):**
```
  x            = 0xffa490d261011587b01eaee2e3eb37dd8c64a07bc53b7de359863d66bd7d356fe954e58dc3280715664fe06b067c99c0  (384 bit)
  y            = 0x93a6460522bb9b32a2f7502ce3bc3a055c4e35f412316ecfe7ada1af9ae6681787adfaa6151a6c472ea801b6072b5516  (384 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0xffa490d261011587b01eaee2e3eb37dd8c64a07bc53b7de359863d66bd7d356fe954e58dc3280715664fe06b067c99c0  (384 bit)
  y            = 0x93a6460522bb9b32a2f7502ce3bc3a055c4e35f412316ecfe7ada1af9ae6681787adfaa6151a6c472ea801b6072b5516  (384 bit)
```


### base_mult_rand2

**Inputs:**
```
  type         = base_mult
  d            = 0x8705bae4ae14f3f56719d74d6d8a349da2553bba9ab581ccb158a7e26513422a833c121cc8b864970970da050fcdd415  (384 bit)
```

**Expected (Python reference):**
```
  x            = 0xce0f2b06cecb35ca478750b147eb3f68592840d7bbc7bf8abdfe21a1f570d23d7a485a3af646bc7b53ae39908b83ce2c  (384 bit)
  y            = 0xc0bfb7d6757403f7cc94c254beb15519772de78f540004e8dee650993dd79394e3da0f1061432d6827b88f48ac9a945f  (384 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0xce0f2b06cecb35ca478750b147eb3f68592840d7bbc7bf8abdfe21a1f570d23d7a485a3af646bc7b53ae39908b83ce2c  (384 bit)
  y            = 0xc0bfb7d6757403f7cc94c254beb15519772de78f540004e8dee650993dd79394e3da0f1061432d6827b88f48ac9a945f  (384 bit)
```


### scalar_mult_rand

**Inputs:**
```
  type         = scalar_mult
  d            = 0x5ba9a8c9f325f911f0ac6c2bbf73e13df6e95480ef7f1ab0ab916b81ddd8bb1f7bb46ecb4b30b7b87c5bb7af40b17b61  (383 bit)
  sx           = 0xbdfc335506d69976ab3531be2412fc34f675be7d0f774d02aacfdf5e0a10020976431910dd389ee021d67b813ca7366  (380 bit)
  sy           = 0x56a292e83776427a8213bf15e43e51f8d717f0f23ea001cdc7c561c990ee9f1e0cb94221d7d4742c8416e6c2e37414de  (383 bit)
```

**Expected (Python reference):**
```
  x            = 0xc3371b42a8ff79e38fc3a95645f89af92eb3a14c0eda51e1a39352fcc1ec789142e7d84f4edd12f9ae361987951745f9  (384 bit)
  y            = 0xaa4220db36b65357eed95285af566d4c97c8344da37f304f426e3dd2d6d23c635da29c219b4787dd88a09523c37594e0  (384 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0xc3371b42a8ff79e38fc3a95645f89af92eb3a14c0eda51e1a39352fcc1ec789142e7d84f4edd12f9ae361987951745f9  (384 bit)
  y            = 0xaa4220db36b65357eed95285af566d4c97c8344da37f304f426e3dd2d6d23c635da29c219b4787dd88a09523c37594e0  (384 bit)
```


### point_add_g_g

**Inputs:**
```
  type         = point_add
  s1x          = 0xaa87ca22be8b05378eb1c71ef320ad746e1d3b628ba79b9859f741e082542a385502f25dbf55296c3a545e3872760ab7  (384 bit)
  s1y          = 0x3617de4a96262c6f5d9e98bf9292dc29f8f41dbd289a147ce9da3113b5f0b8c00a60b1ce1d7e819d7a431d7c90ea0e5f  (382 bit)
  s2x          = 0xaa87ca22be8b05378eb1c71ef320ad746e1d3b628ba79b9859f741e082542a385502f25dbf55296c3a545e3872760ab7  (384 bit)
  s2y          = 0x3617de4a96262c6f5d9e98bf9292dc29f8f41dbd289a147ce9da3113b5f0b8c00a60b1ce1d7e819d7a431d7c90ea0e5f  (382 bit)
```

**Expected (Python reference):**
```
  x            = 0x8d999057ba3d2d969260045c55b97f089025959a6f434d651d207d19fb96e9e4fe0e86ebe0e64f85b96a9c75295df61  (380 bit)
  y            = 0x8e80f1fa5b1b3cedb7bfe8dffd6dba74b275d875bc6cc43e904e505f256ab4255ffd43e94d39e22d61501e700a940e80  (384 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x8d999057ba3d2d969260045c55b97f089025959a6f434d651d207d19fb96e9e4fe0e86ebe0e64f85b96a9c75295df61  (380 bit)
  y            = 0x8e80f1fa5b1b3cedb7bfe8dffd6dba74b275d875bc6cc43e904e505f256ab4255ffd43e94d39e22d61501e700a940e80  (384 bit)
```


### double_scalar

**Inputs:**
```
  type         = double_scalar
  d            = 0xa63d5977ba4e7929325bb9a69c7c8d30bf2dd749477ca0292f0b9c398e8787b414a0a8a2b68ccd6ca3bbd3f2eed68751  (384 bit)
  u            = 0xb36c3e44bb642aca0bba7c72500351336ca2c90459bfe57aad732e13f5ca067c20836b3260932055f01fa5f9bb2081db  (384 bit)
  sx           = 0xaa87ca22be8b05378eb1c71ef320ad746e1d3b628ba79b9859f741e082542a385502f25dbf55296c3a545e3872760ab7  (384 bit)
  sy           = 0x3617de4a96262c6f5d9e98bf9292dc29f8f41dbd289a147ce9da3113b5f0b8c00a60b1ce1d7e819d7a431d7c90ea0e5f  (382 bit)
  q1x          = 0xaa87ca22be8b05378eb1c71ef320ad746e1d3b628ba79b9859f741e082542a385502f25dbf55296c3a545e3872760ab7  (384 bit)
  q1y          = 0x3617de4a96262c6f5d9e98bf9292dc29f8f41dbd289a147ce9da3113b5f0b8c00a60b1ce1d7e819d7a431d7c90ea0e5f  (382 bit)
```

**Expected (Python reference):**
```
  x            = 0x3f06c20c72a3a21eb42ccce0e2c7d37c6dbf57a5e2db5828af7f6ef2d8c0b02ccda5e3faf342a932a7bb51a8a4714dfb  (382 bit)
  y            = 0xa1b3fb12a74213360ca8918e169957dbcefc9bf93107f3ddb1741887d57df1552f64687f1dc9a84b5b3be8aeb2318924  (384 bit)
```

**Actual (OTBN firmware output):**
```
  x            = 0x3f06c20c72a3a21eb42ccce0e2c7d37c6dbf57a5e2db5828af7f6ef2d8c0b02ccda5e3faf342a932a7bb51a8a4714dfb  (382 bit)
  y            = 0xa1b3fb12a74213360ca8918e169957dbcefc9bf93107f3ddb1741887d57df1552f64687f1dc9a84b5b3be8aeb2318924  (384 bit)
```

