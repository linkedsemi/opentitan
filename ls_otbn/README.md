# ls_otbn — OTBN 密码学固件模块

将 OpenTitan OTBN 的密码学汇编实现封装为独立的、可单独编译的固件模块，对外提供与 TPM/OpenSSL 风格对应的 C API。

**核心前提**：OTBN 的 DMEM 仅有 **4096 字节**（4KB）硬上限，每个模块的资源占用受 DMEM 空间严格限制。

---

## OTBN 硬件资源约束

| 资源 | 容量 |
|------|------|
| IMEM | 4096 条指令 (16 KB) |
| DMEM | 4096 字节 (4 KB) |
| WDR  | 32 个 × 256-bit |
| GPR  | 32 个 × 32-bit |

**位宽单位**：1 limb = 256 bit = 32 字节。`nlimbs` 参数决定大数运算位宽。

---

## 目录结构

```
ls_otbn/
├── README.md              # 本文件
├── test_framework.py      # Python 仿真测试框架
│
├── 07_ecc_p256/           # EC_POINT_*_P256
├── 08_ecc_p384/           # EC_POINT_*_P384
├── 09_ecc_p521_atomic/    # EC_POINT_*_P521 (原子操作)
├── 10_ecc_sm2/            # EC_POINT_*_SM2
└── 14_rsa_modexp_modes/   # RSA 通用模幂：1024 / 1536 位模长档
```

---

## 一、ECC 运算（固定位宽）

> ECC 模块的位宽由曲线固定，不支持可变位宽。

### 07_ecc_p256 — P-256 椭圆曲线

| 项目 | 说明 |
|------|------|
| **位宽** | **256 bit** (`FIELD_BYTES = 32`) |
| **ScalarMult** | `void HAL_OTBN_P256_ScalarMult_Polling(const uint8_t *scalar_d, const uint8_t *px, const uint8_t *py, uint8_t *rx, uint8_t *ry);` — `R = d * S` |
| **BaseMult** | `void HAL_OTBN_P256_BaseMult_Polling(const uint8_t *scalar_d, uint8_t *rx, uint8_t *ry);` — `R = d * G` |
| **PointAdd** | `void HAL_OTBN_P256_PointAdd_Polling(const uint8_t *px, const uint8_t *py, const uint8_t *qx, const uint8_t *qy, uint8_t *rx, uint8_t *ry);` — `R = S + Q` |
| **固件模式** | 1=ScalarMult, 2=PointAdd, 3=DoubleScalar, 4=CurveInit, 5=BaseMult |
| **依赖汇编** | `p256_base.s`, `p256_isoncurve.s` 等 |

### 08_ecc_p384 — P-384 椭圆曲线

| 项目 | 说明 |
|------|------|
| **位宽** | **384 bit** (`FIELD_BYTES = 48`) |
| **ScalarMult** | `void HAL_OTBN_P384_ScalarMult_Polling(const uint8_t *scalar_d, const uint8_t *px, const uint8_t *py, uint8_t *rx, uint8_t *ry);` |
| **BaseMult** | `void HAL_OTBN_P384_BaseMult_Polling(const uint8_t *scalar_d, uint8_t *rx, uint8_t *ry);` |
| **PointAdd** | `void HAL_OTBN_P384_PointAdd_Polling(const uint8_t *px, const uint8_t *py, const uint8_t *qx, const uint8_t *qy, uint8_t *rx, uint8_t *ry);` |
| **固件模式** | 同 P-256 |
| **依赖汇编** | `p384_base.s`, `p384_internal_mult.s` |

### 09_ecc_p521 — P-521 椭圆曲线（原子操作）

| 项目 | 说明 |
|------|------|
| **位宽** | **521 bit** (`FIELD_BYTES = 66`, `COORD_BYTES = 96`) |
| **ScalarMult** | `void HAL_OTBN_P521_ScalarMult_Polling(const uint8_t *k, const uint8_t *px, const uint8_t *py, uint8_t *rx, uint8_t *ry);` |
| **BaseMult** | `void HAL_OTBN_P521_BaseMult_Polling(const uint8_t *k, uint8_t *rx, uint8_t *ry);` |
| **PointAdd** | `void HAL_OTBN_P521_PointAdd_Polling(const uint8_t *px, const uint8_t *py, const uint8_t *qx, const uint8_t *qy, uint8_t *rx, uint8_t *ry);` |
| **⚠️ 架构特殊** | OTBN 固件**仅暴露原子操作**（`FIELD_ADD/SUB/MUL`, `POINT_DBL/ADD`），**标量乘主循环在 C 层实现**。这是唯一一个 C 代码参与核心算法的模块。 |
| **⚠️ 对齐注意** | 66 字节坐标**不是 4 字节对齐**。HAL 层使用 **96 字节零填充**写入/读取 DMEM。严禁直接用 66 字节做 `memcpy32`。 |
| **依赖汇编** | `p521_base.s`, `p521_point.s` |

### 10_ecc_sm2 — SM2 椭圆曲线

| 项目 | 说明 |
|------|------|
| **位宽** | **256 bit** (`FIELD_BYTES = 32`) |
| **ScalarMult** | `void HAL_OTBN_SM2_ScalarMult_Polling(const uint8_t *scalar_d, const uint8_t *px, const uint8_t *py, uint8_t *rx, uint8_t *ry);` |
| **BaseMult** | `void HAL_OTBN_SM2_BaseMult_Polling(const uint8_t *scalar_d, uint8_t *rx, uint8_t *ry);` |
| **PointAdd** | `void HAL_OTBN_SM2_PointAdd_Polling(const uint8_t *px, const uint8_t *py, const uint8_t *qx, const uint8_t *qy, uint8_t *rx, uint8_t *ry);` |
| **说明** | SM2 与 P-256 使用相同的素域，但曲线参数 `b` 不同 |
| **依赖汇编** | `sm2.s`, `sm2_base.s` 等 |

---

## 二、RSA 通用模幂

### 14_rsa_modexp_modes — RSA 通用模幂

在现有 RSA 通用模幂固件上增加 **128 B / 192 B 模长档（4 / 6 limbs）**，覆盖 1024 / 1536 位模数的单次模幂；256 / 384 / 512 B 档行为不变。

| 项目 | 说明 |
|------|------|
| **新增 mode** | `MODE_RSA_1024_MODEXP = 0x2a7`（4 limbs）、`MODE_RSA_1536_MODEXP = 0x7c3`（6 limbs） |
| **接口** | `mode @ 0x000`、`n @ 0x020`、`d @ 0x220`、`inout @ 0x420`（独立编译 ELF 的链接器布局） |
| **前置条件** | `n` 为奇数，`0 <= inout < n`，各操作数按模长宽度左侧补零 |
| **固件体积** | `rsa_imem` 1592 B → 1624 B |
| **依赖汇编** | `run_rsa_modexp.s`（`modexp.s`、`montmul.s` 未改动） |

详见 [14_rsa_modexp_modes/README.md](14_rsa_modexp_modes/README.md)。

---

## 三、位宽能力速查表

| 模块 | 类型 | 位宽 |
|------|------|------|
| `07_ecc_p256` | 固定 | **256 bit** |
| `08_ecc_p384` | 固定 | **384 bit** |
| `09_ecc_p521_atomic` | 固定 | **521 bit** |
| `10_ecc_sm2` | 固定 | **256 bit** |
| `14_rsa_modexp_modes` | 固定模长档 | **1024 / 1536 / 2048 / 3072 / 4096 bit** |

---

## 四、已知限制

1. **09_ecc_p521** 的 66 字节坐标不是 4 字节对齐，HAL 使用 96 字节填充。硬件 `memcpy32` 驱动写入时必须按 96 字节处理。

2. ECC 坐标输入按 **little-endian** 字节序，长度固定为 `FIELD_BYTES`。

3. RSA 模幂输入按 **little-endian** limb 序，`n` 必须为奇数。

---

## 五、编译方法

```bash
# 编译单个 ECC 模块
python3 util/otbn_build.py -o ls_otbn/07_ecc_p256/ -a -v -n start \
  ls_otbn/07_ecc_p256/src/*.s

# Python 仿真测试
cd ls_otbn/07_ecc_p256 && python3 test_ecc_p256.py
```
