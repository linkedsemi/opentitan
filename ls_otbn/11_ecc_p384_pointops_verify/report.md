# 11_ecc_p384_pointops_verify

## 目的

在 `08_ecc_p384_pointops` 的通用点运算基础上，新增一个 **通用双标量乘**
`R = a*P + b*Q`（Shamir's trick），把"软件拼两次常数时间点乘 ≈ 11 ms"的 verify
降到"固件一次变时联合乘法 ≈ 3.9 ms"，同时**不引入任何 ECDSA 专用语义**。

`a*P + b*Q` 是通用原语：ECDSA verify 由主机计算 `u1 = z*s^-1`、`u2 = r*s^-1 (mod n)`，
再以 `P = G, Q = 公钥` 调用本模式。sm2/其他曲线验签同理。

固件部分 ≈ **3.6 ms**（984k insn），加上主机一次 `s^-1`（软件 safegcd），总 verify
≈ 3.6–3.8 ms，与 fix 专用 verify 持平。

**原工程 `08_ecc_p384_pointops` 未改动**；本目录是独立、自包含的新工程。

## 文件

```
src/
├── main.s                  # 模式分发 + 点运算模式 + 通用 EccDoubleScalar
├── p384_base.s             # 域运算 / proj_add / proj_to_affine（沿用）
├── p384_internal_mult.s    # 常数时间标量乘 ladder（沿用）
├── p384_modinv.s           # 通用 Fermat 模逆（末尾把 C 转仿射用）
└── p384_double_scalar.s    # 通用 Shamir 双标量乘
test_p384_pointops.py       # Python 黄金参考 + OTBN ISS
cmd.txt / compile_file.txt
```

## 模式

| mode | 名称 | 运算 | 时间特性 |
|---|---|---|---|
| 1 | EccScalarMult | `R = d*S` | 常数时间（秘密标量） |
| 2 | EccPointAdd | `R = S+Q` | 常数时间 |
| 3 | **EccDoubleScalar** | **`R = a*P + b*Q`** | **变时（公开标量）** |
| 4 | EccCurveInit | 校验 curve_id | — |
| 5 | EccBaseMult | `R = d*G` | 常数时间（秘密标量） |

> mode 3 的标量是**公开**的（verify 的 u1/u2），因此可用变时 Shamir；
> 秘密标量仍走 mode 1/5 的常数时间 ladder。这一点在源码注释里已写明。

## 结果（OTBN ISS，`collect_stats=True`）

| 路径 | insn | 预计芯片 |
|---|---:|---:|
| **EccDoubleScalar（通用 a*P+b*Q，随机 a,b）** | **984,360** | **≈3.6 ms** |
| 契约向量范围（稀疏→稠密标量） | 646,431 – 1,073,860 | ≈2.4 – 3.9 ms |
| 对照：fix `p384_verify`（ECDSA 专用） | 1,042,565 | 3.8 ms |
| 对照：pointops 单次常数时间标量乘 | 1,443,682 | 5.32 ms |
| 原 pointops+软件 verify（2×点乘） | — | 11 ms |

> 统计口径：`collect_stats=True` 的 `get_insn_count()`。测试脚本里 `run()` 的步数计数
> 含启动/wipe，数值略高（1,066,090）。ECDSA verify 的固件部分 = 本模式 984k insn，
> 主机额外做一次 `s^-1 mod n`（软件 safegcd，~0.05–0.2 ms）。

芯片标定：`cycles ≈ 2.20 × insn @600 cycles/µs`。双标量乘对 a/b 的 bit 型敏感（变时），
与芯片文档实测的 4.6% 离散度一致。

## 空间（相对 pointops）

| | IMEM | DMEM |
|---|---:|---:|
| `08_ecc_p384_pointops` | 3,952 B | 1,696 B |
| **本工程** | **4,296 B (+344)** | **1,888 B (+192)** |
| 上限（本仓 OTBN） | 8,192 B | 3,072 B |

> 通用版比之前的 ECDSA 专用 verify（4,796 B / 2,272 B）更小：去掉了读 r/s/msg、
> `s^-1` 和 u1/u2 计算，只保留 Shamir 循环与末尾仿射化。

## 测试

```bash
# 快速套件
python3 ls_otbn/11_ecc_p384_pointops_verify/test_p384_pointops.py
# 全量：额外回归 scalar_mult 黄金向量
python3 ls_otbn/11_ecc_p384_pointops_verify/test_p384_pointops.py --full
```

结果（快速套件 7/7 PASS）：

| 用例 | 结果 |
|---|---|
| curve_init | PASS |
| point_add G+G（黄金向量） | PASS |
| base_mult d*G（黄金向量） | PASS |
| double_scalar a*G+b*G（黄金向量） | PASS |
| double_scalar 任意 a,b,P,Q（Python 参考） | PASS |
| ECDSA verify（主机算 u1/u2） ×2 | PASS |

## 接口契约符合性（对照 `OTBN-双标量乘-接口契约与测试向量-2026-11-25.md`）

| # | 契约项 | 本固件 |
|---|---|---|
| 1 | 模式字 / 冲突 | 复用 **mode 3**，与 1/2/5 无冲突（当前仅 P-384 固件提供） |
| 2 | DMEM 布局 | `scalar_d@0x160, scalar_u@0x1a0, px@0x1e0, py@0x220, qx@0x260, qy@0x2a0, rx@0x2e0, ry@0x320`，**与 08 完全一致、未移动**；总 DMEM 1,888 B |
| 3 | 字节序 | **小端**（与现有 pointops 一致）；契约里的大端 hex 由驱动转换 |
| 4 | 标量/点格式 | P-384 值 48 字节，写入 **64 字节 cell（32 字节对齐）**，低 48 字节有效、高 16 字节置 0 |
| 5 | 无穷远 | `R=O` 返回 **(0,0)** 且 `ok=1`、`ERR_BITS=0`；无单独 inf 位，靠 `(rx,ry)==(0,0)` 判定 |
| 6 | 非法输入 | 固件**不校验**曲线/无穷远输入；调用方须保证 P、Q 为曲线上非无穷远仿射点 |
| 7 | 常量时间 | **变时**（公开标量）；时间随 `popcount(a|b)` 变化 |
| 8 | 版本/魔数 | `fw_version @0x14c = 0x4F544253`（'OTBS'），启动时写入，驱动可据此判定能力 |
| 9 | 曲线范围 | 目前 **仅 P-384**；P-256/SM2 需各自的 pointops 固件按同样方式加 mode 3（未做） |
| 10 | 性能 | 实测 646k–1.07M insn；@600cyc/µs、2.2cyc/insn → **≈2.4–3.9 ms**（典型 ≈3.6） |
| 11 | 尺寸 | IMEM **4,296 B（+344 vs 08）**、DMEM **1,888 B（+192）**，均在 8 KB/3 KB 内 |

### P-384 契约向量结果（`test_contract_vectors.py --curve p384`）

| # | 用例 | 结果 | insn |
|---|---|---|---|
| 1 | a=1,b=1 | PASS | 647,908 |
| 2 | a=2,b=3 | PASS | 649,385 |
| 3 | a=n-1,b=1 | PASS | 1,073,860 |
| 4 | a=1,b=n-1 | PASS | 1,073,286 |
| 5 | a=0,b=1 | PASS | 647,908 |
| 6 | a=1,b=0 | PASS | 647,910 |
| 7 | a=0,b=0 → O | PASS | 646,431 |
| 8 | P=Q=G, a=1,b=n-1 → O | PASS | 1,073,286 |

**8/8 PASS**，含 2 个无穷远用例；每次 `fw_id=0x4F544253`、`ok=1`。

> 额外补测（向量表未列）：`P=G, Q=-G, a=1, b=1` → 返回 **(0,0), ok=1, PASS**。
> 覆盖契约明确要求的 `P == -Q` 输入。

> P-256 / SM2 的向量已在 JSON 中，但需要对应的 `07_ecc_p256_pointops` / `10_ecc_sm2`
> 固件先按本模式改造后才能跑。需要的话我可以照此移植。

## 编译

见 `cmd.txt`（需要 RV32 工具链环境变量，同 CLAUDE.md）。
