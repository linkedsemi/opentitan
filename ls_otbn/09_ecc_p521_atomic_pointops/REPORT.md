# P-521 ECC Atomic Operations — 验证报告

> 日期：2026-06-02

## 一、根因确认

### 1.1 旧固件卡住的原因

旧固件 `scalar_mult_int_p521` 中使用了 `loopi 521`（以及 `loopi 256` / `loopi 9`），**循环体内调用了 `jal`**（调用 `proj_add_p521` / `proj_dbl_p521`）。

**OTBN ISA 明确禁止：loop/loopi 的循环体中不能包含任何跳转指令**。Python ISS 仿真器**已检测**此限制并返回 `ERR_BITS = 0x10`（ILLEGAL_INSN）。真实硬件遇到同样错误后停止执行，C 层的 polling 永远等不到 done，表现为**卡住**。

复现固件：`src/test_loop_jal.s` + `test_loop/start.elf` 可在 ISS 上复现相同报错。

### 1.2 旧固件 point_add 结果错误

`proj_add_p521` 的 scratchpad 布局与 DMEM 常量区域 `p521_p` 重叠（scratchpad 仅 1280 bytes，但 `proj_add` 需要 1536 bytes），导致运算过程中覆盖模数常量，结果错误。

---

## 二、新架构验证

### 2.1 OTBN 原子操作固件（5 个模式）

| 模式 | 操作 | 验证结果 |
|------|------|---------|
| `0x100` | FIELD_ADD | 200 组随机测试 ✓ |
| `0x101` | FIELD_SUB | 200 组随机测试 ✓ |
| `0x102` | FIELD_MUL | 200 组随机测试 ✓ |
| `0x200` | POINT_DBL | 100 组连续倍点测试 ✓ |
| `0x201` | POINT_ADD | 100 组随机点加测试 ✓ |

**总计：1200/1200 通过**

### 2.2 DMEM 布局（无重叠）

```
mode    @ 0x000   (4 bytes)
P       @ 0x020   (288 bytes)
Q       @ 0x140   (288 bytes)
R       @ 0x260   (288 bytes)
scratch @ 0x380   (1728 bytes)
p521_p  @ 0xA40   (96 bytes)
p521_gx @ 0xAA0   (96 bytes)
p521_gy @ 0xB00   (96 bytes)
```

scratchpad (1728 bytes) > 最大使用 (1536 bytes)，**无重叠**。

### 2.3 Montgomery Ladder 算法（纯 Python 验证）

| 测试场景 | 结果 |
|---------|------|
| k = 1, 2, 3, 5 | ✓ |
| k = n-1（曲线阶 - 1） | ✓ |
| k = 随机小值 (0x123456789ABCDEF) | ✓ |
| k = 随机大值 x10 | ✓ |

**总计：16/16 通过**

### 2.4 C HAL 代码审查

| 检查项 | 状态 |
|--------|------|
| G 坐标硬编码（66 bytes LE） | ✓ 已与 Python 参考交叉验证 |
| p521_one 常量 | ✓ |
| DMEM 缓冲区 4 字节对齐（uint32_t buf[24]） | ✓ |
| Montgomery Ladder swap（指针交换，恒定时间） | ✓ |
| 标量位提取（k[byte_idx] >> bit_idx） | ✓ |
| Jacobian→Affine 转换（C 实现） | ✓ |
| Public API（ScalarMult / BaseMult / PointAdd） | ✓ |

### 2.5 固件尺寸

| 区域 | 大小 |
|------|------|
| IMEM (.text) | 2776 bytes / 16 KB |
| DMEM (.data) | 2912 bytes / 4 KB |

均在 OTBN 空间限制内。

---

## 三、待办事项（真实设备验证）

Phase 4 需要在你有真实设备访问权限时进行：

1. 烧录运行 `test_atomic.py` 中的单个原子操作（FIELD_MUL、POINT_DBL、POINT_ADD）
2. 运行 `ecc_p521_test.c` 中的 3 个集成测试用例
3. 测量单次 OTBN 调用耗时，评估 521 次迭代总时间
4. 如性能不足，执行 Phase 5 优化（合并 point_add+point_dbl 为 `LADDER_STEP` 模式）

---

## 四、文件清单

```
09_ecc_p521_atomic/
├── src/
│   ├── main.s              # 入口：5 个原子模式
│   ├── p521_base.s         # 域运算（add/sub/mul）
│   └── p521_point.s        # 点运算（dbl/add），无 scalar_mult
│   └── test_loop_jal.s     # 最小复现：loopi+jal
├── test_loop/              # 复现固件编译输出
│   └── start.elf
├── ecc_p521_firmware.h     # 固件二进制（自动生成）
├── ecc_p521_hal.h          # C HAL 头文件
├── ecc_p521_hal.c          # C HAL 实现
├── ecc_p521_test.c         # 硬件集成测试
├── test_atomic.py          # 原子操作单元测试
├── test_atomic_exhaustive.py # 1200 组随机测试
├── test_hal_simulation.py  # HAL 仿真（Montgomery Ladder）
├── test_loop_jal.py        # 复现验证脚本
├── cmd.txt
└── compile_file.txt
```
