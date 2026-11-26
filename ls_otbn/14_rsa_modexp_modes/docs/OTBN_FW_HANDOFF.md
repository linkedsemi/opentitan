# OTBN 模幂固件交接单：新增 1024 / 1536 位模长档

> **收件方**：OTBN 固件侧（`ls_otbn_rsa4096_*` 工程）
> **发起方**：TPM 主密钥加速（裸模幂方案）
> **目标**：让 OTBN 的**通用底数模幂**支持 **128 字节 / 192 字节** 模长，
> 从而覆盖 RSA-2048 / RSA-3072 主密钥的 Miller-Rabin 模幂（素数 p 的长度）。
> **本单只包含固件改动**；CPU 侧配套改动由发起方负责，且**必须等本单落地后再放**（见 §6 顺序）。

---

## 0. 一句话背景

TPM 主密钥要求"同种子 ⇒ 同一把密钥"，所以算法必须与 TPM 软件逐位一致。
唯一可行的加速方式是把**单次模幂** `z = b^m mod w` 交给 OTBN，其余（候选值、sieve、MR 底数、
重试判定）全部留在 CPU 软件。因此 OTBN 只需要做**通用模幂**，不需要知道"素数""密钥"这些概念。

现状：模幂固件只支持 256 / 384 / 512 字节模长（8 / 12 / 16 limbs）。
Miller-Rabin 的模是**素数 p**，长度是 128 / 192 / 256 字节 ⇒ **128 和 192 两档缺失**。
（256 字节那档已有：RSA-4096 主密钥的 MR 用 `MODE_RSA_2048_MODEXP` 就能跑。）

---

## 1. 接口契约（这就是要新增的"标准接口"）

### 1.1 新增两个 mode 常量

| 用途 | 常量名 | 建议值 | 模长 | limbs | 指数 |
|---|---|---|---|---|---|
| 1024-bit 模幂 | `MODE_RSA_1024_MODEXP` | `0x2a7` | 128 B | **4** | 任意（通用，非 F4） |
| 1536-bit 模幂 | `MODE_RSA_1536_MODEXP` | `0x7c3` | 192 B | **6** | 任意（通用，非 F4） |

- **值可以换**，但必须与 CPU 侧 `modules/hal/linkedsemi/hal_driver/inc/ls_otbn_rsa.h` 一致。
- **只加通用档，不加 F4 档**：MR 的指数是随机数，永远不会等于 65537。

### 1.2 语义（与现有 `MODE_RSA_*_MODEXP` 完全相同，只是 N 不同）

```
输入：
  DMEM 0x720 = mode                    （RSA_KEYGEN_OFFSET_MODE，沿用现有偏移）
  DMEM 0x020 = n    ，N*32 字节，小端 limb 序（limb0 = 最低 256 位）
  DMEM 0x220 = d    ，N*32 字节，小端 limb 序（指数）
  DMEM 0x420 = inout，N*32 字节，小端 limb 序（底数）
输出：
  DMEM 0x420 = out  ，N*32 字节，小端 limb 序（= inout^d mod n）
完成：
  ecall（沿用现有 do_modexp 的收尾）
```

**前置条件（调用方保证，固件不必检查）**：
- `n` 为**奇数**（素数的 p / RSA 模数都满足）；
- `0 ≤ inout < n`；
- 指数任意非负整数；操作数一律按模长宽度左侧补零。

**字节序**：DMEM 侧是**小端**（limb0 最低）。CPU 侧的导出封装
`mbedtls_ls_otbn_rsa_modexp()` 收/发**大端**并自行翻转，所以**固件侧不用管"大端"**。

---

## 2. 改动清单（只改一个文件）

### 2.1 `src/run_rsa_modexp.s` —— 约 12 行

**(a) 常量定义**（现有 `.equ` 块，第 36–41 行附近）

```asm
.equ MODE_RSA_2048_MODEXP,     0x76b
...
.equ MODE_RSA_4096_MODEXP_F4,  0x0ee

+ .equ MODE_RSA_1024_MODEXP,    0x2a7    /* 128-byte modulus = 4 limbs  */
+ .equ MODE_RSA_1536_MODEXP,    0x7c3    /* 192-byte modulus = 6 limbs  */
```

**(b) 分发链**（在最后一条 `beq` 之后、三个 `unimp` 之前）

```asm
  addi    x3, x0, MODE_RSA_4096_MODEXP_F4
  beq     x2, x3, rsa_4096_modexp_f4

+ addi    x3, x0, MODE_RSA_1024_MODEXP
+ beq     x2, x3, rsa_1024_modexp

+ addi    x3, x0, MODE_RSA_1536_MODEXP
+ beq     x2, x3, rsa_1536_modexp

  /* Unsupported mode; fail. */
  unimp
```

**(c) 两个新入口**（放在 `rsa_2048_modexp:` 之前的任意位置）

```asm
+ rsa_1024_modexp:
+   /* Set the number of limbs for the modulus (1024 / 256 = 4). */
+   li      x30, 4
+   /* Tail-call the generic modexp (NOT the F4 variant). */
+   jal     x0, do_modexp
+
+ rsa_1536_modexp:
+   /* Set the number of limbs for the modulus (1536 / 256 = 6). */
+   li      x30, 6
+   jal     x0, do_modexp
+
  rsa_2048_modexp:
    /* Set the number of limbs for the modulus (2048 / 256 = 8). */
    li      x30, 8
    jal     x0, do_modexp
```

### 2.2 **不需要改**（重要）

| 文件 | 为什么不用改 |
|---|---|
| `src/montmul.s` | **N 是运行时参数**：注释 `@param[in] x30: N, number of limbs`，循环 `loop x30, N`。没有编译期展开 |
| `src/modexp.s` | 尺寸相关计算统一走 `x30`（如 `slli x24, x30, 8` 算 R = 2^(256N)）；无硬编码 limb 数 |
| DMEM 布局 / 链接脚本 | 缓冲地址是**符号化**的（`la x16, n` / `work_buf` / `m0d` / `RR`），各区域按 512 B 预留 ⇒ 小 N 只用低段，不会越界或重叠 |
| `primality.s` / `check_p` / CHECK_PRIME | 本方案**完全不用** CHECK_PRIME（见 §3 红线） |

### 2.3 重新生成固件镜像

```bash
# 工作副本里改，别动原始备份
util/otbn_build.py -o ls_otbn_rsa4096 -a -n rsa4096 \
    ls_otbn_rsa4096/src/run_rsa_modexp.s \
    ls_otbn_rsa4096/src/modexp.s \
    ls_otbn_rsa4096/src/montmul.s
```

- 产物：`rsa4096.rv32embed.o` / `rsa4096.asm`
- 然后把新的 IMEM 数组同步到
  `modules/hal/linkedsemi/hal_driver/src/otbn/text_array/otbn_rsa.c` 的 **`rsa_imem`**
  （**注意是 `rsa_imem`，不是 `rsa_keygen_imem`**；`RSA_IMEM_SIZE` 由 `sizeof` 自动跟随）
- **请回报新的 `rsa_imem` 字节数和 IMEM 是否够用**（预计增加 ~64 B）

> Windows 提示（若你在 Windows 上编）：`otbn_build.py` 的 `run_tool()` 会把未关闭的临时文件交给
> `os.replace()`，报 `WinError 32`。Linux 上无此问题。需要的话发起方有一个 `otbn_build_win.py` 包装可提供。

---

## 3. 红线：这些**不要**做

1. **不要改现有 6 个 mode 的任何行为**。hash / ECC / pointops / 现有 RSA modepx 都在用，必须逐字节不变。
2. **不要动 `primality.s`、`check_p`、CHECK_PRIME**，也**不要**给 CHECK_PRIME 加"底数输入口"——
   本方案不需要它（TPM 的 MR 判定在 CPU 软件里做，OTBN 只算模幂）。
3. **不要给新档加 F4 变体**。
4. **不要顺手优化 montmul / modexp**（改动面越小越好，本次只加分发条目）。
5. 若发现 N=4/6 在 `do_modexp` 里还有别的隐含假设（例如某处假设 N≥8），**停下来报告**，不要自行改算法。

---

## 4. 验收判据

### 4.1 固定向量（发起方已生成，可直接断言）

文件：**`modexp_test_vectors.txt`**（与本单同目录）。8 组，全部**大端**十六进制：

| 组 | 模长 | 用途 |
|---|---|---|
| `N128B_random` | 128 B（4 limbs） | **新增档主用例**（模数是 1024-bit 素数） |
| `N192B_random` | 192 B（6 limbs） | **新增档主用例**（1536-bit 素数） |
| `N256B_random` | 256 B（8 limbs） | **回归**：现有档必须仍正确 |
| `N4B_base1` / `N4B_base0` / `N4B_exp0` / `N4B_exp1` / `N4B_basenm1` | 128 B | 边界：in=1、in=0、exp=0、exp=1、in=n−1 |

每组四行：`n_be` / `base_be` / `exp_be` / `out_be`，断言 `base^exp mod n == out`。
（生成脚本见 `gen_modexp_vectors.py`：确定性 SHA256 流 + 素性筛选，可自行复算核对。）

### 4.2 必须同时满足

1. **新增两档**：8 组向量全部通过（`N128B_*`、`N192B_*`）。
2. **回归**：`N256B_random` 通过 ⇒ 现有 8-limb 档未受影响。
3. **另外两档回归**（384 B / 512 B，用你们现有的测试或任意已知向量）**必须仍通过**。
4. **未知 mode 仍然 `unimp`**（不要为了加档把 else 分支改掉）。
5. 报告新的 IMEM 大小，以及每条 mode 的 **OTBN 指令计数**变化（若你们的流程会统计）。

### 4.3 建议的验证方式（按性价比）

- **优先 ISS**（`hw/ip/otbn/util` 那一套 + `dv/otbnsim`）：跑向量比对，不用上板，最快。
- 其次上板：CPU 侧还**不要**放开长度判断（见 §6），可以写一个临时用例：直接按 mode 写 DMEM → `EXECUTE` → 读回 `0x420` 比对。

---

## 5. 证据分级（发起方核到什么程度）

**已核实（源码直读，`/d/OTBN/opentitan/ls_otbn_rsa4096_{encry,sign}/src/`）**
- `montmul.s`：`@param[in] x30: N, number of limbs`，循环 `loop x30, N` ⇒ **N 是运行时参数**
- `run_rsa_modexp.s`：分发是 `beq` 链，每条只做 `li x30, 8/12/16` + `jal do_modexp`
- `modexp.s` / `do_modexp`：无其它硬编码 limb 数（全文件 grep，只有上述 6 处分发）
- `modexp.s:125` `slli x24, x30, 8` ⇒ R 的指数按 N 计算
- 缓冲访问全部符号化（`la x16, n` / `work_buf` / `m0d` / `RR`）
- `ls_otbn_rsa4096_encry` 与 `ls_otbn_rsa4096_sign` 的 `modexp.s`、`run_rsa_modexp.s` **逐字节相同**
- CPU 侧导出封装 `mbedtls_ls_otbn_rsa_modexp()`：大端进出、内部翻转到小端；`is_public` 只在指数确为
  65537 时才走 F4；长度守卫目前是 `256/384/512`

**未验证（假设，请以实测为准）**
- ⚠️ `N=4/6` 运行时**确实正确**：没有任何代码路径假设 N≥8（grep 支持），但**没有实跑过**
- ⚠️ IMEM 容量：新增约 12 条指令（~64 B），估够用，需实测
- ⚠️ `do_modexp` 的中间缓冲地址间距是否为固定预留（符号化布局 ⇒ 应无问题，但请确认 `work_buf` 不会被
  小 N 的 R/RR 计算越界写）

---

## 6. 落地顺序（关键）

```
① 固件侧：按本单加两档 → ISS/上板用 §4 向量验证 → 回报新的 rsa_imem 字节数
② 发起方：同步新的 rsa_imem 到 otbn_rsa.c
③ 发起方：在 CPU 侧放开长度判断 + 加两个 mode 常量 + select_mode 两档
（⚠️ ③ 必须等 ① 完成后再做，否则 128 字节的请求会被送进没有该档的固件 → unimp 陷阱）
④ 双方：跑 TPM 主密钥一致性验证（同种子 → 主密钥逐字节相同）
```

---

## 7. 交付物清单（我方已备好，供参考）

| 文件（`rsa_keygen/tpm_otbn_hook/`） | 作用 |
|---|---|
| `OTBN_FW_HANDOFF.md` | 本单 |
| `modexp_test_vectors.txt` | 8 组固定向量（大端） |
| `gen_modexp_vectors.py` | 向量生成脚本（可复算） |
| `tpm_otbn_modexp.{h,c}` + `README.md` | **CPU 侧**的裸模幂 hook（不属本单，供了解上下文） |
