# 12_ecc_p256_pointops_verify

## 目的

在 P-256 点运算固件基础上新增**通用双标量乘** `R = a*P + b*Q`（Shamir，变时，公开标量），
用于 ECDSA verify 等。原 `07_ecc_p256_pointops` 未改。

## 文件

```
src/main.s               # 模式分发 + 点运算 + do_double_scalar -> Shamir
src/p256_base.s          # 沿用（域运算 / proj_add / proj_to_affine / ladder）
src/p256_double_scalar.s # 新增：通用 Shamir 双标量乘
test_contract_vectors.py # 契约向量自测
```

## DMEM（小端；现有模式偏移不变）

| 符号 | 偏移 | 大小 | 说明 |
|---|---|---|---|
| mode | 0xe0 | 4 | 操作模式 |
| curve_id | 0xe4 | 4 | 曲线 ID |
| ok | 0xe8 | 4 | 成功位 |
| fw_version | 0xec | 4 | 0x4F544253 ('OTBS') |
| scalar_d | 0x100 | 64 | a（低 32 B 有效） |
| scalar_u | 0x140 | 64 | b（低 32 B 有效） |
| x / y | 0x180 / 0x1a0 | 32 | P（affine） |
| point_q_x / point_q_y | 0x1c0 / 0x1e0 | 32 | Q（affine） |
| d0 / d1 | 0x200 / 0x240 | 64 | 私钥 share（模式 1/5） |
| rx / ry | 0x280 / 0x2a0 | 32 | **新增** R |
| ds_sp | 0x2c0 | 288 | P/Q/P+Q 射影暂存 |

mode 3 输入：`scalar_d, scalar_u, x, y, point_q_x, point_q_y`；输出 `rx, ry`。
无穷远返回 (0,0)、`ok=1`。

## 结果（OTBN ISS）

| 用例 | insn |
|---|---|
| 契约向量范围 | 239,736 – 384,858 |
| 预计芯片（2.2 cyc/insn @600cyc/µs） | **≈0.88 – 1.41 ms** |

空间：IMEM **3,252 B**（+204 vs 07）、DMEM **1,472 B**（+352）。

## 测试

```bash
python3 ls_otbn/12_ecc_p256_pointops_verify/test_contract_vectors.py --curve p256
```
契约 P-256 向量 **8/8 PASS**（含 2 个无穷远用例）；另回归 `point_add`、`base_mult` PASS。
