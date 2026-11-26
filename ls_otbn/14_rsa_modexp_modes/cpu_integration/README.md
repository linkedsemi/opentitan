# CPU 侧接入包

配合 `ls_otbn/14_rsa_modexp_modes/` 的新固件（新增 128 B / 192 B 模长档）。
整个 `cpu_integration/` 目录可以直接拷到目标工程再按下面放到对应位置。

## 1. 文件去向

| 本目录文件 | 目标位置（按你们树里的实际路径） |
|------------|----------------------------------|
| `otbn_firmware/rsa_imem.c` | 替换 `modules/hal/linkedsemi/hal_driver/src/otbn/text_array/otbn_rsa.c` 里的 `rsa_imem` 数组 |
| `otbn_firmware/rsa_imem.h` | 可选用；若 `otbn_rsa.c` 已自带 size 定义，只需参考，不必拷 |
| `otbn_firmware/rsa_imem.bin` | 用于和板上/旧镜像做二进制对比，不参与编译 |
| `hal/ls_otbn_rsa.h.snippet` | 把两个 `MODE_RSA_*` 常量加到 `modules/hal/linkedsemi/hal_driver/inc/ls_otbn_rsa.h` |
| `hal/rsa_alt.c.changes.md` | 对照修改 `modules/crypto/mbedtls/library/rsa_alt.c` |
| `tpm/tpm_otbn_modexp.c` / `.h` | 加入 TPM 工程编译，include path 指向该目录 |
| `tpm/insert_points.md` | TPM 侧两处 `ExtMath_ModExp` 替换 + 验证方法 |
| `test/modexp_test_vectors.txt` | 可选，CPU/硬件侧做已知向量核对 |

## 2. 接入顺序（不可颠倒）

```
① 换 rsa_imem（新固件含 0x2a7 / 0x7c3）
② 加 ls_otbn_rsa.h 的两个 mode 常量
③ rsa_alt.c：select_mode 加两档 + 放开长度白名单
④ 编译、烧录/加载新固件，确认 OTBN 能执行 128/192 请求
⑤ TPM 侧替换 ExtMath_ModExp（Miller-Rabin、试加密）
⑥ 同种子 A/B 验证（hook 关 vs 开，密钥逐字节相同）
```

**③ 必须在 ①+④ 之后**：否则 128/192 的请求会进没有对应 `beq` 的固件，
落到 `unimp` 陷阱。

## 3. 固件镜像信息

| 项 | 值 |
|----|----|
| IMEM / `rsa_imem` 长度 | **1624 B**（原 1592 B，+32 B） |
| 固件校验和符号 | `0x49dbea57` |
| `rsa_imem.bin` SHA-256 | `6ebd2b94e1855f53a500e13d9259793812e4c09c27440d820e50a4557a6a01ce` |
| 新增 mode | `MODE_RSA_1024_MODEXP = 0x2a7`（4 limbs）<br>`MODE_RSA_1536_MODEXP = 0x7c3`（6 limbs） |
| 固件验证 | 8/8 固定向量 PASS；256 B 回归 PASS；384 B 回归 PASS；未知 mode 仍 `unimp` |

`rsa_imem.c` 里已经带 `RSA_IMEM_SIZE` 与 `RSA_IMEM_CHECKSUM`。
如果目标 `otbn_rsa.c` 本身就用 `sizeof(rsa_imem)` 定义大小，**只替换数组本体**，
不要重复定义；两种用法见 `rsa_imem.h` 顶部注释。

## 4. 已替你改好的地方

`tpm/tpm_otbn_modexp.c` 相对压缩包原件有一处必要修正：

```c
/* 原： */
#define OTBN_MOD_BYTES_MIN   256
/* 改： */
#define OTBN_MOD_BYTES_MIN   128
```

原文件的注释说“固件加档后本文件不用改”，但长度守卫会把 128/192 B 挡在
OTBN 之外、直接走软件。这一行必须改，否则 hook 对新档完全不生效。

## 5. 风险提示

- 512 B 档（`0x70b`）的完整 ISS 回归本次没有等到结果（Python 仿真约 2 小时）。
  该档代码本次未改动；256 B、384 B 已实跑通过，静态反汇编也确认
  `0x70b` 仍指向 `li x30, 16`。风险低，但建议在发布前用原有 4096 位工程
  的已知向量或硬件再补一次。
- 新 `rsa_imem` 和 CPU 侧长度判断必须同批发布，避免“固件旧、CPU 新”。
