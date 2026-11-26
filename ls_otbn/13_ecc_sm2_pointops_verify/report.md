# 13_ecc_sm2_pointops_verify

## 目的

在 SM2 点运算固件基础上新增**通用双标量乘** `R = a*P + b*Q`（Shamir，变时，公开标量）。
原 `10_ecc_sm2` 未改。SM2 与 P-256 使用**不同素域**（p = FFFFFFFE…），本工程沿用 sm2_base.s 的常量。

## 文件

```
src/main.s             # 模式分发 + 点运算 + do_double_scalar -> Shamir
src/sm2_base.s         # 沿用（SM2 域运算 / proj_add / proj_to_affine / ladder）
src/sm2_double_scalar.s# 新增：通用 Shamir 双标量乘（含 ds_setup_sm2）
test_contract_vectors.py
```

## DMEM（小端；现有模式偏移不变）

与 P-256 工程相同的布局：mode 0xe0 … d1 0x240，**新增** fw_version@0xec、rx@0x280、
ry@0x2a0、ds_sp@0x2c0(288B)。mode 3 输入 `scalar_d, scalar_u, x, y, point_q_x, point_q_y`，
输出 `rx, ry`；无穷远 (0,0)、`ok=1`、`fw_version=0x4F544253`。

## 结果（OTBN ISS）

| 用例 | insn |
|---|---|
| 契约向量范围 | 315,410 – 518,261 |
| 预计芯片 | **≈1.16 – 1.90 ms** |

空间：IMEM **2,348 B**（+268 vs 10）、DMEM **1,440 B**（+352）。

## 测试

```bash
python3 ls_otbn/13_ecc_sm2_pointops_verify/test_contract_vectors.py --curve sm2
```
契约 SM2 向量 **8/8 PASS**（含 2 个无穷远用例）；另回归 `point_add`、`base_mult` PASS。
