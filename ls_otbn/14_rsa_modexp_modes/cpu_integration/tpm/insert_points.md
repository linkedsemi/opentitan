# TPM 裸模幂 hook 接入点

> 原则：**TPM 算法一行不改**，只把 `ExtMath_ModExp()` 这一个原语换成
> `TpmOtbn_ModExp()`。OTBN 失败时 hook 内部自动回退到 `ExtMath_ModExp()`，
> 因此同种子仍生成同一把主密钥。

## 0. 构建接入

1. 把 `tpm_otbn_modexp.c` 加进 TPM 工程的编译列表；
2. 让 `tpm_otbn_modexp.h` 所在目录出现在 include path；
3. 确认 `mbedtls_otbn_rsa_mbox.h` 在 include path 中（Zephyr 侧声明
   `mbedtls_ls_otbn_rsa_modexp()` 的头文件）。

## 1. 必改的两处

### ① Miller-Rabin 轮（收益最大）

文件：`CryptPrime.c`，函数：Miller-Rabin 判定循环。

```c
/* 原： */
ExtMath_ModExp(bnZ, bnB, bnM, bnW);

/* 改： */
TpmOtbn_ModExp(bnZ, bnB, bnM, bnW);
```

`bnM` 是候选素数 p，长度 = 主密钥位宽 / 2：

| 主密钥 | p 的长度 | 对应固件 mode |
|--------|---------|---------------|
| RSA-2048 | 128 B | `MODE_RSA_1024_MODEXP` (0x2a7) |
| RSA-3072 | 192 B | `MODE_RSA_1536_MODEXP` (0x7c3) |
| RSA-4096 | 256 B | `MODE_RSA_2048_MODEXP` (0x76b，现有档) |

### ② 试加密（零风险，收益小）

文件：`CryptRsaKey.c`，函数：`CryptRsaGenerateKey()`。

```c
/* 原： */
ExtMath_ModExp(temp2, temp1, bnPubExp, bnN);

/* 改： */
TpmOtbn_ModExp(temp2, temp1, bnPubExp, bnN);
```

`bnN` 长度 = 主密钥字节数（256 / 384 / 512 B），全部走现有档。

### ③ 试解密（暂不做）

`RsaPrivateKeyOp()` 是 CRT 形态（模 p、模 q 两次模幂 + 组合），不是单次
`modexp`。需要单独接入，不属于本次交付。

## 2. 头文件 / 编译期检查

- `TpmMath_IntTo2B` / `TpmMath_2BToInt`：本 hook 按 TCG 参考实现命名；
  若你们树里函数名不同，只改 `tpm_otbn_modexp.c` 里对应的两处调用。
- `TBUF/TSIZE/T2B` 三个宏假定 `TPM2B` 的 `{size, buffer}` 在 `.b` 联合成员里；
  若布局不同，只改这三个宏。
- `MAX_RSA_KEY_BITS` 必须 ≥ 实际主密钥位宽（决定 4 个静态缓冲区的 512 B 上限）。
- 静态缓冲区假定 TPM 命令串行执行（TCG 参考实现如此）。若有重入，改成传入上下文。

## 3. 验证（同种子一致性）

```c
TpmOtbn_ModExpStats st;

/* A 组：关闭 hook */
TpmOtbn_ModExpSetEnabled(FALSE);
/* 固定 seed 生成主密钥 A */

/* B 组：打开 hook */
TpmOtbn_ModExpSetEnabled(TRUE);
TpmOtbn_ModExpResetStats();
/* 同一 seed 生成主密钥 B */

/* 断言：N / P / Q / dP / dQ / qInv 逐字节相同 */
TpmOtbn_ModExpGetStats(&st);
/* 期望：st.otbn_calls > 0；st.fallbacks 只应覆盖不支持的长度 */
```

若 A != B，第一嫌疑不是 OTBN 算错，而是 TPM 走了不同的软件路径；
先对比 `otbn_calls` 与软件侧实际调用次数。

## 4. 上线前必须处理

- **移除运行时的 `atpm otbn_primary` 之类的切换开关。** 主密钥只能有一条路径，
  否则切换会换密钥、废掉已签发的 EK 证书。
- 确认新的 `rsa_imem` 已经随固件发布，并且 CPU 侧放开 128/192 判断是在它之后。
