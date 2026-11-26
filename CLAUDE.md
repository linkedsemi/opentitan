# ls_otbn 工程说明

## 工程目标

将 OpenTitan OTBN 现有的密码学汇编实现，封装为独立的、可单独编译的固件模块，
对外提供与 TPM/OpenSSL 风格对应的密码学 API。

## 设计原则

1. **一接口一目录**：每个接口（或每类紧密相关的接口）独占一个子目录，单独编译，
   避免单个固件超出 OTBN IMEM(16KB)/DMEM(4KB) 空间限制。

2. **自包含编译**：每个子目录 `src/` 下必须包含该模块所需的**全部**汇编源文件，
   包括从 `sw/otbn/crypto/` 复制过来的已有实现。`compile_file.txt` 只引用本目录文件，
   不依赖外部路径。

3. **OpenSSL 风格命名 + 曲线展开**：
   - 大数运算：`BN_mul`、`BN_div`、`BN_gcd`、`BN_mod_mul`、`BN_mod_exp`、`BN_mod_inverse`
   - ECC 运算按曲线展开：`EC_POINT_mul_P256`、`EC_POINTs_mul_P384`、`EC_POINT_add_SM2` 等
   - 不在接口清单中的功能（如 SHA、RSA 通用模幂外的功能）不额外添加

4. **Python 黄金参考测试**：每个子目录下需创建 Python 测试脚本，用 Python `int`
   的任意精度运算作为黄金参考，与 OTBN 固件输出对比验证正确性。

## 接口清单与位宽限制

### 大数运算（可变位宽）

| 目录 | TPM 接口 | OpenSSL | 位宽范围 | 依赖汇编 | 状态 |
|------|----------|---------|----------|----------|------|
| `01_bn_mul` | `BnMult(r,a,b)` | `BN_mul` | 1 bit ~ ~7936 bit | `mul.s` | OK |
| `02_bn_div` | `BnDiv(q,r,n,d)` | `BN_div` | 1 bit ~ ~10752 bit | `div.s` | OK |
| `03_bn_modmult` | `BnModMult(r,a,b,m)` | `BN_mul+BN_div` | 1 bit ~ ~5120 bit | `mul.s`, `div.s` | OK |
| `04_bn_gcd` | `BnGcd(g,a,b)` | `BN_gcd` | 1 bit ~ ~15360 bit | `gcd.s` | OK |
| `05_bn_modexp` | `BnModExp(r,n,e,m)` | `BN_mod_exp` | 256 bit ~ 4096 bit | `modexp.s`, `montmul.s` | OK |
| `06_bn_modinv` | `BnModInverse(r,n,m)` | `BN_mod_inverse` | gcd:~15360 bit / modexp:256~4096 bit | `gcd.s` 或 `modexp.s` + 新增 | NEW |

### ECC 运算（固定位宽）

| 目录 | TPM 接口 | OpenSSL (按曲线) | 位宽 | 状态 |
|------|----------|-----------------|------|------|
| `07_ecc_p256` | `BnEccModMult/ModMult2/Add/CurveInit/Free` | `EC_POINT_*_P256` | 256 bit | OK |
| `08_ecc_p384` | `BnEccModMult/ModMult2/Add/CurveInit/Free` | `EC_POINT_*_P384` | 384 bit | OK |
| `09_ecc_p521` | `BnEccModMult/ModMult2/Add/CurveInit/Free` | `EC_POINT_*_P521` | 521 bit | OK（point_add 通过，scalar_mult 已修复越界读写） |
| `10_ecc_sm2` | `BnEccModMult/ModMult2/Add/CurveInit/Free` | `EC_POINT_*_SM2` | 256 bit | OK |

### 位宽计算说明（DMEM 4096 字节硬上限）

- `BN_mul`: 结果 2n + 输入 2n = 4n limbs -> n<=31 -> ~7936 bit
- `BN_div`: 被除数 + 除数 + 商 = 3n limbs -> n<=42 -> ~10752 bit
- `BN_mod_mul`: 乘积 + 模数 + 结果 = ~6n limbs -> n<=20 -> ~5120 bit
- `BN_mod_exp`: 底数+指数+模数+结果+RR+m0' = ~6n，且 modexp.s 注释限制 256~4096 bit

## 目录与文件规范

每个子目录结构：
```raw
xx_name/
├── src/
│   ├── main.s              # 入口: 模式分发 + DMEM 读写封装
│   └── *.s                 # 依赖汇编（从 sw/otbn/crypto/ 复制或自行开发）
├── test_xx.py              # Python 测试脚本: 生成随机向量 -> Python 参考计算 -> OTBN 仿真 -> 对比
├── cmd.txt                 # 编译/仿真/反汇编命令参考
└── compile_file.txt        # 编译文件列表（只含本目录 src/ 下文件）
```

cmd.txt 内容模板：
```bash
# 编译
util/otbn_build.py -o xx_name/ -a -v -n start xx_name/src/*.s

# 仿真
hw/ip/otbn/dv/otbnsim/standalone.py xx_name/xx_name.elf --dump-dmem xx_name/out_dmem --dump-regs xx_name/out_regs

# 反汇编
hw/ip/otbn/util/otbn_objdump.py xx_name/xx_name.rv32embed.o > xx_name/xx_name.asm -g -e -t -G -s -S -x -D -r
```

## 测试框架

通用测试框架位于 `ls_otbn/test_framework.py`，提供 `OtbnSimulator` 类：
- `write_u32/write_u256/write_int_as_limbs`: 写入 DMEM 输入
- `read_u32/read_u256/read_int_from_limbs`: 读取 DMEM 输出
- `run()`: 运行仿真并检查 ERR_BITS

测试脚本 `test_xx.py` 需实现：
1. 用 Python `int` 的 `*、//、%、pow、gcd、pow(..., -1, mod)` 等计算黄金参考结果
2. 生成随机测试向量（覆盖边界值和随机大数）
3. 通过 `OtbnSimulator` 加载 .elf、写输入、运行、读输出
4. 逐 case 对比，输出 `[PASS]` / `[FAIL]` 报告

## 关键缺口

1. **06_bn_modinv**: 需实现通用位宽模逆（扩展欧几里得或费马小定理方案）
2. **09_ecc_p521**: OTBN 无 P-521 汇编实现，需全新开发域运算 + 点运算 + 标量乘

## 编译/仿真/反汇编工具链

- **编译**: `util/otbn_build.py`（需要正确的 RISC-V 工具链环境变量）
- **仿真**: `hw/ip/otbn/dv/otbnsim/standalone.py`（Python ISS 仿真器）
- **反汇编**: `hw/ip/otbn/util/otbn_objdump.py`

**注意**: 当前环境中 `hw/ip/otbn/util/shared/toolchain.py` 的 `find_tool()` 函数在 Linux/WSL
下会优先搜索 `.exe` 后缀的可执行文件（因 PATH 包含 Windows 路径），
可能导致找到错误的 Windows 工具链。解决方案：
- 显式设置 `RV32_TOOL_AS/LD/AR/OBJCOPY` 环境变量指向 Linux 工具链，或
- 修改 `toolchain.py` 使其在 Linux 下也搜索无 `.exe` 后缀的可执行文件。

## 环境变量的配置
export RV32_TOOL_OBJDUMP=/home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump 
export RV32_TOOL_LD=/home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-ld
export RV32_TOOL_AS=/home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-as
export RV32_TOOL_OBJCOPY=/home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objcopy
export RV32_TOOL_AR=/home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-ar

## HAL 接口对齐要求（重要）

真实 OTBN 硬件的 HAL 驱动（如 `otbn_hal.c`）内部通常使用 **32-bit 存取**（`memcpy32` 或 32-bit MMIO 写入）。因此，所有通过 `HAL_OTBN_xxxx` 接口传入的 **offset 和 length 必须 4 字节对齐**。

### 规则

| 要求 | 说明 |
|------|------|
| `offset` 4 字节对齐 | DMEM/IMEM 写入起始地址必须是 4 的倍数 |
| `len` 4 字节对齐 | 写入/读取的字节数必须是 4 的倍数 |

### 各模块对齐检查

- **大数运算（01~06）**：`nlimbs` 决定长度，`nlimbs * 32` 天然 4 字节对齐 ✓
- **ECC P-256/P-384/SM2（07/08/10）**：`FIELD_BYTES = 32/48/32`，均为 4 的倍数 ✓
- **ECC P-521（09）**：`FIELD_BYTES = 66`，**不是 4 的倍数** ⚠️
  - HAL 层必须使用 **零填充到 96 字节**（`p521_write_coord` / `p521_read_coord`）
  - 严禁直接 `DMEM_Write(offset, k, 66)`，否则 memcpy32 会截断或越界
  - DMEM 布局中每个坐标占 96 字节（3 WDRs = 96 bytes），写入/读取长度必须按 96 处理
- **DMEM 清零**：`HAL_OTBN_DMEM_Set(0, 0, DMEM_TOTAL)` 的 `DMEM_TOTAL` 必须是 4 的倍数

### P-521 固件 DMEM 布局参考

```
mode @ 0x000   (4 bytes)    ← 4 字节对齐 ✓
k    @ 0x020   (96 bytes)   ← 32 对齐 ✓
P    @ 0x080   (288 bytes)  ← 32 对齐 ✓
Q    @ 0x1A0   (288 bytes)  ← 32 对齐 ✓
R    @ 0x2C0   (288 bytes)  ← 32 对齐 ✓
```

## 参考资料

- **OTBN ISA 官方文档**: https://opentitan.org/book/hw/ip/otbn/doc/isa.html
  - 指令集、CSR、WDR 等细节参考此文档
- **OTBN 仿真器**: `hw/ip/otbn/dv/otbnsim/standalone.py`（Python ISS）
- **OTBN 汇编器**: `hw/ip/otbn/util/otbn_as.py`
- **OTBN 反汇编器**: `hw/ip/otbn/util/otbn_objdump.py`

## 实施优先级

1. `01_bn_mul` / `02_bn_div` / `04_bn_gcd` — 最简单，直接调用现有汇编
2. `07_ecc_p256` / `10_ecc_sm2` — 已有完整汇编，封装入口
3. `03_bn_modmult` — 组合 mul + div
4. `05_bn_modexp` — 调用现有 modexp
5. `08_ecc_p384` — 代码量大，可能需要按模式拆分多个固件
6. `06_bn_modinv` — 需新增通用模逆
7. `09_ecc_p521` — 需全套新汇编
