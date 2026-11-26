# TPM 主密钥：裸模幂 hook（保持与软件逐位一致）

> 目标：**主密钥输出与 TPM 软件路径逐位一致**，同时把大数模幂交给 OTBN。
> 做法：**TPM 算法一行不改**，只替换"模幂"这一个原语。

## 1. 契约（为什么它能保证一致）

```
算法/随机流全部留在 TPM 软件：
  DRBG 抽字节 → RsaAdjustPrimeCandidate（0xB505）→ sieve → 每轮取 MR 底数
  → |P−Q| 检查 → 试加密自检 → CRT
                    │
                    └─ 只把「z = b^m mod w」这一步交给 OTBN
                       同底数 + 同指数 + 同模 ⇒ 结果在数学上唯一
                       ⇒ 每个候选的素性判定必然与软件相同
                       ⇒ 同种子必出同一把密钥

OTBN 任何失败（不支持的长度 / 忙 / 超时 / 执行错）→ 回退软件 ExtMath_ModExp
                       ⇒ 结果不变，密钥不变（这是与"整体 keygen 替换"最大的区别）
```

## 2. 三个文件

| 文件 | 作用 |
|---|---|
| `tpm_otbn_modexp.h` | 对外 API：`TpmOtbn_ModExp()` + 开关 + 统计 |
| `tpm_otbn_modexp.c` | 实现：大端转换 → 调 `mbedtls_ls_otbn_rsa_modexp()` → 失败回退 |
| 本 README | 接入点、现状矩阵、固件改动、验证方法 |

**这是给 TPM 工程用的 drop-in，不在本仓库编译。**

## 3. 插入点（按符号找，不按行号）

| # | 位置 | 现在写的是 | 改成 | 今天能否生效 |
|---|---|---|---|---|
| ① | `CryptPrime.c` 的 Miller-Rabin 轮 | `ExtMath_ModExp(bnZ, bnB, bnM, bnW)` | `TpmOtbn_ModExp(bnZ, bnB, bnM, bnW)` | **看主密钥位宽**（见 §4） |
| ② | `CryptRsaGenerateKey()` 的试加密 | `ExtMath_ModExp(temp2, temp1, bnPubExp, bnN)` | `TpmOtbn_ModExp(...)` | ✅ 全部位宽 |
| ③ | 试解密 `RsaPrivateKeyOp(temp2, Z)` | CRT 形态（模 p、模 q 两次模幂 + 组合） | 需另接（不是单次 modexp） | 模 p 长度 = MR 的模长，见 §4 |

> ① 是**收益最大的那一步**（MR 轮数 × 每轮模幂）；② 每次密钥生成只发生一次，收益小但零风险；③ 属于"锦上添花"，等固件加档后再做。

## 4. 现状矩阵：OTBN 模幂固件支持 256 / 384 / 512 字节模长

| 主密钥位宽 | MR 的模（素数 p） | ① MR 能走 OTBN 吗 | ② 试加密（模 N） | ③ 试解密（模 p/q） |
|---|---|---|---|---|
| **RSA-2048** | 128 B | ❌ 需固件加 4-limb 档 | ✅ 256 B 现成 | ❌ |
| RSA-3072 | 192 B | ❌ 需固件加 6-limb 档 | ✅ 384 B 现成 | ❌ |
| **RSA-4096** | **256 B** | ✅ **`MODE_RSA_2048_MODEXP` 直接可用** | ✅ 512 B 现成 | 256 B ✅ |

⇒ **如果主密钥是 4096 位，今天就能把 ① 接上，零固件改动**，主收益立刻拿到。
⇒ 2048 / 3072 位：先接 ②（零风险），① 等固件加档。

## 5. 固件改动（已核实：`montmul` 完全按 limb 参数化，**没有新数学**）

证据（`/d/OTBN/opentitan/ls_otbn_rsa4096_{encry,sign}/src/`）：

- `montmul.s`：`@param[in] x30: N, number of limbs`，循环用 `loop x30, N` —— **N 是运行时寄存器**，不是编译期常量。
- `run_rsa_modexp.s`：mode 分发就是一串 `beq`，每个分支只做 `li x30, N` 后 `jal do_modexp`（2048→8、3072→12、4096→16 limbs）。
- `modexp.s` / `do_modexp` 里**没有**其它硬编码尺寸（grep 只有那 6 处分发）。
- `ls_otbn_rsa4096_encry` 与 `ls_otbn_rsa4096_sign` 的 `modexp.s`、`run_rsa_modexp.s` **两份完全相同**。

### 补丁（`run_rsa_modexp.s`，约 12 行）

```asm
.equ MODE_RSA_1024_MODEXP, 0x???      ; 任选不与现有冲突的 12 位值
.equ MODE_RSA_1536_MODEXP, 0x???

  addi    x3, x0, MODE_RSA_1024_MODEXP
  beq     x2, x3, rsa_1024_modexp
  addi    x3, x0, MODE_RSA_1536_MODEXP
  beq     x2, x3, rsa_1536_modexp
  ...
rsa_1024_modexp:
  /* 1024 / 256 = 4 limbs */
  li      x30, 4
  jal     x0, do_modexp
rsa_1536_modexp:
  /* 1536 / 256 = 6 limbs */
  li      x30, 6
  jal     x0, do_modexp
```

**只加非 F4 的 `do_modexp`**（MR 的指数是随机数，永不走 F4）。

### 配套的三处 CPU 侧（很小）

| 文件 | 改动 |
|---|---|
| `modules/hal/linkedsemi/hal_driver/inc/ls_otbn_rsa.h` | 加两个 mode 常量 |
| `modules/crypto/mbedtls/library/rsa_alt.c` → `rsa_otbn_select_mode()` | 加 1024/1536 两档 |
| 同文件 → `mbedtls_ls_otbn_rsa_modexp()` | 放开 `num_bytes != 256/384/512` 的判断 |

### 改完必须做的两件事

1. **重新生成 IMEM blob**：`modules/hal/linkedsemi/hal_driver/src/otbn/text_array/otbn_rsa.c` 里的 `rsa_imem`
   （流程见 `otbn-rsa-keygen-record.md` §13.4）。
2. **重新跑一次一致性验证**（§6）。

## 6. 验证方法（用你们现有的 seed）

```
1) 关闭 hook（TpmOtbn_ModExpSetEnabled(FALSE)）→ 用固定 seed 生成主密钥 A
2) 打开 hook                                   → 同一 seed 生成主密钥 B
3) 断言 A == B（N / P / Q / dP / dQ / qInv 逐字节）
4) 查统计：TpmOtbn_ModExpGetStats() 里 otbn_calls 应该 > 0、fallbacks 记录剩余软件次数
```

预期：**A == B 恒成立**（这就是本方案的契约）。若不等，第一嫌疑是"某一步仍在软件里走了不同路径"，而不是 OTBN 算错——直接对比 `otbn_calls` 与软件侧的 draw 次数即可定位。

## 7. 注意 / 待你确认

1. **`TpmMath_2BToInt` 的函数名**：本骨架按 TCG 参考实现的命名写的（与你们代码里的 `TpmMath_IntTo2B` 配套）。若你那份版本里名字不同，只改这一处。
2. **TPM2B 布局**：`tpm_otbn_modexp.c` 顶上用 `TBUF/TSIZE/T2B` 三个宏包住了 `.b.buffer` / `.b.size`。按你们代码里 `&publicArea->unique.rsa.b` 的用法，应该是 `.b` 这一层；若不同，只改这三个宏。
3. **静态缓冲**：用了 4 个静态 `TPM2B_MODEXP_OPERAND`（每个 512 B，共 2 KB），假定 TPM 命令执行是串行的（TCG 参考实现如此）。若你们有多线程重入，改成传入上下文。
4. **每次调用都重写 IMEM**：`rsa_otbn_load_app()` 目前无缓存判断，MR 每轮一次调用会重复写 1592 字节。建议加一句
   `if (ls_otbn_imem_firmware_get() == OTBN_FIRMWARE_RSA_MODEXP) return 0;`（我在 keygen 模块里就是这么做的）。
5. **`is_public` 传 TRUE 是安全的**：封装只在指数确实等于 65537 时才走 F4，其余走通用模幂，结果一致。
6. **别忘了**：主密钥只能有一条路径 —— 无论走哪个方案，`atpm otbn_primary` 这种运行时开关都应当移除，否则切换就会换密钥、废掉已签发的 EK 证书。
