# 14_rsa_modexp_modes — RSA 通用模幂：新增 1024 / 1536 位模长档

需求来源：[`docs/OTBN_FW_HANDOFF.md`](docs/OTBN_FW_HANDOFF.md)。

目标：在现有 RSA 通用模幂固件上增加 **128 B / 192 B 模长档（4 / 6 limbs）**，
覆盖 1024 / 1536 位模数的单次模幂；现有 256 / 384 / 512 B 档行为不变。

---

## 1. 改动范围

只改 [`src/run_rsa_modexp.s`](src/run_rsa_modexp.s)：

| 改动 | 内容 |
|------|------|
| 常量 | `MODE_RSA_1024_MODEXP = 0x2a7`，`MODE_RSA_1536_MODEXP = 0x7c3` |
| 导出 | 两个常量 `.globl`，供 Ibex 侧同步 |
| 分发 | 在现有 `beq` 链末尾追加两条，未知 mode 仍落到 `unimp` |
| 入口 | `rsa_1024_modexp` / `rsa_1536_modexp`：`li x30, 4/6` 后尾调用 `do_modexp` |

`modexp.s`、`montmul.s` **未改动**：limb 数由运行时寄存器 `x30` 传递。
现有 6 个 mode 的常量、分发顺序和入口保持原样；新档不加 F4 变体。

固件体积：IMEM / `rsa_imem` `1592 B -> 1624 B`（+32 B），远低于 4096 B 上限。
反汇编确认新增分发自 `0x40` 起，两个入口分别执行 `li x30, 4/6` 后尾调用
`do_modexp`。

相对原工程的补丁见
[`docs/run_rsa_modexp_short_modes.patch`](docs/run_rsa_modexp_short_modes.patch)。

---

## 2. 接口契约

与现有 `MODE_RSA_*_MODEXP` 相同，仅 limb 数不同：

| mode | 值 | 模长 | limbs | 指数 |
|------|----|------|-------|------|
| `MODE_RSA_1024_MODEXP` | `0x2a7` | 128 B | 4 | 任意（通用） |
| `MODE_RSA_1536_MODEXP` | `0x7c3` | 192 B | 6 | 任意（通用） |

```
输入：
  mode    DMEM 0x000
  n       DMEM 0x020   N*32 B  小端 limb 序
  d       DMEM 0x220   N*32 B  小端 limb 序（指数）
  inout   DMEM 0x420   N*32 B  小端 limb 序（底数）
输出：
  inout   DMEM 0x420   N*32 B  = inout^d mod n
完成：
  ecall
```

前置条件：`n` 为奇数，`0 <= inout < n`，各操作数按模长宽度左侧补零。

> DMEM 偏移说明：Handoff §1.2 中的 `mode @ 0x720` 是**部署固件/HAL** 的偏移；
> 本目录独立编译出的 ELF 由链接器布局决定，实测为
> `mode 0x000 / n 0x020 / d 0x220 / inout 0x420 / m0d 0x620 / RR 0xc00 /
> work_buf 0xe00`。CPU 侧必须使用其部署镜像自己的偏移。

---

## 3. 目录内容

| 文件 | 作用 |
|------|------|
| `src/run_rsa_modexp.s` | 入口 + 模式分发（本次唯一改动的固件文件） |
| `src/modexp.s`、`src/montmul.s` | 原样复制，无改动 |
| `test_rsa_modexp_modes.py` | ISS 向量测试 |
| `modexp_test_vectors.txt` | 8 组固定向量（大端），来自交接单 |
| `gen_modexp_vectors.py` | 向量生成脚本（可复算） |
| `cmd.txt` / `compile_file.txt` | 编译、仿真、测试命令 |
| `docs/` | 交接单、TPM 方案说明、固件补丁 |
| `cpu_integration/` | **CPU 侧接入包**：新 `rsa_imem`、mode 常量、`rsa_alt.c` 改法、TPM hook |

---

## 4. 编译与测试

```bash
# 按仓库 CLAUDE.md 导出 RV32_TOOL_* 环境变量后：
python3 util/otbn_build.py -o ls_otbn/14_rsa_modexp_modes/ -a -v -n rsa_modexp_modes \
  ls_otbn/14_rsa_modexp_modes/src/run_rsa_modexp.s \
  ls_otbn/14_rsa_modexp_modes/src/modexp.s \
  ls_otbn/14_rsa_modexp_modes/src/montmul.s

# 默认：8 组固定向量 + 未知 mode（ISS 下约 30 分钟）
python3 ls_otbn/14_rsa_modexp_modes/test_rsa_modexp_modes.py

# 单点复验
python3 ls_otbn/14_rsa_modexp_modes/test_rsa_modexp_modes.py --only N128B_random

# 追加 384/512 B 档回归（ISS 下 384 B 约 45 分钟、512 B 约 2 小时）
python3 ls_otbn/14_rsa_modexp_modes/test_rsa_modexp_modes.py --with-legacy
```

测试脚本用 `pow(base, exp, mod)` 交叉校验向量文件，再与 OTBN 输出逐 bit 比对；
结果同时写入 `report.md`。

### 运行时间说明

Python ISS 的速度约 2.6 万指令/秒，通用模幂的指令数约为 `O(N^3)`
（N = limb 数）。实测 128 B 单次约 102 秒、265 万条指令。
因此默认套件不含 384/512 B 档；这两档的现有代码路径本次未改动，
可用 `--with-legacy` 或原有 4096 位工程的测试做完整回归。

---

## 5. 验收判据与结果

| 用例 | 模长 | mode | 结果 |
|------|------|------|------|
| `N128B_random` | 128 B | `0x2a7` | PASS（2,650,162 insns，101.9 s） |
| `N4B_base1` / `base0` / `exp0` / `exp1` / `basenm1` | 128 B | `0x2a7` | PASS（各 2,650,162 insns） |
| `N192B_random` | 192 B | `0x7c3` | PASS（8,284,177 insns，345.4 s） |
| `N256B_random` | 256 B | `0x76b` | PASS（回归，18,890,712 insns） |
| 未知 mode `0x5a5` | — | — | PASS（触发 `unimp`） |
| 384 B 回归 | 384 B | `0x378` | PASS（`--with-legacy`，约 1 小时 ISS） |
| 512 B 回归 | 512 B | `0x70b` | 运行中（`--with-legacy`，约 2 小时 ISS） |

默认套件结果：**9/9 PASS**，完整输出见 [`report.md`](report.md)。

---

## 6. 后续（不在本目录）

按交接单 §6 的顺序，固件侧通过后还需要：

1. 重新生成 `rsa_imem`，同步到 `modules/hal/.../otbn_rsa.c`；
2. CPU 侧 `ls_otbn_rsa.h` 加两个 mode 常量；
3. `rsa_alt.c` 的 `rsa_otbn_select_mode()` 增加两档，并放开长度判断；
4. 跑 TPM 主密钥一致性验证（同种子 → 密钥逐字节相同）。
