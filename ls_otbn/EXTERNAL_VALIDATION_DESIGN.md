# 外部验证设计方案

## 设计原则

**核心思想**：将随机数验证和输入校验移到 OTBN 外部（主机端/Ibex 代码），OTBN 固件只负责计算，不负责重试。

### 优势
1. **避免卡死**：OTBN 内部不再有 retry 循环
2. **灵活性更好**：外部代码可以采用更复杂的验证策略
3. **代码更简单**：OTBN 固件更简洁、更易于审计
4. **安全性更高**：可以在多个层面进行验证

---

## 验证层级

### 第一层：输入验证（OTBN 外部）

在写入 DMEM 之前，外部代码验证所有输入：

```c
// 伪代码示例
int p256_sign_wrapper(const uint8_t *privkey, const uint8_t *msg, 
                      uint8_t *sig_r, uint8_t *sig_s) {
    // 1. 验证私钥有效性
    if (!p256_scalar_valid(privkey)) {
        return ERROR_INVALID_PRIVATE_KEY;
    }
    
    // 2. 生成安全的临时密钥 k
    uint8_t k[32];
    do {
        // 从硬件 TRNG 获取随机数
        hw_rng_generate(k, 32);
    } while (!p256_scalar_valid(k));  // 确保 k 有效
    
    // 3. 写入 DMEM
    otbn_write_dmem("k", k, 32);
    otbn_write_dmem("d", privkey, 32);
    otbn_write_dmem("msg", msg, 32);
    
    // 4. 执行 OTBN
    otbn_execute();
    
    // 5. 读取结果并验证
    otbn_read_dmem("r", sig_r, 32);
    otbn_read_dmem("s", sig_s, 32);
    
    // 6. 验证签名有效性
    if (!p256_signature_valid(sig_r, sig_s)) {
        return ERROR_INVALID_SIGNATURE;
    }
    
    return OK;
}
```

### 第二层：OTBN 内部验证（可选）

OTBN 固件可以添加简单的检查，但**不重试**，直接返回错误：

```asm
# 在 p256_sign 中添加输入检查
p256_sign:
  # ... 初始化 ...
  
  # 检查 k0 是否为 0（快速检查）
  bn.cmp    w0, w31
  bn.cmp    w1, w31
  bn.or     w2, w0, w1
  bn.cmp    w2, w31
  csrrs     x2, FG0, x0
  andi      x2, x2, 8
  bne       x2, x0, p256_invalid_input  # 直接返回错误，不重试
  
  # ... 继续计算 ...
```

### 第三层：输出验证（OTBN 外部）

执行完成后，外部代码验证结果：

```c
int p256_verify_signature(const uint8_t *pubkey_x, const uint8_t *pubkey_y,
                          const uint8_t *msg, const uint8_t *sig_r, 
                          const uint8_t *sig_s) {
    // 1. 验证公钥在曲线上
    if (!p256_point_on_curve(pubkey_x, pubkey_y)) {
        return ERROR_INVALID_PUBLIC_KEY;
    }
    
    // 2. 验证 r, s 范围
    if (!p256_scalar_valid(sig_r) || !p256_scalar_valid(sig_s)) {
        return ERROR_INVALID_SIGNATURE;
    }
    
    // 3. 调用 OTBN 验证
    otbn_write_dmem("x", pubkey_x, 32);
    otbn_write_dmem("y", pubkey_y, 32);
    otbn_write_dmem("r", sig_r, 32);
    otbn_write_dmem("s", sig_s, 32);
    otbn_write_dmem("msg", msg, 32);
    
    otbn_execute();
    
    // 4. 读取验证结果
    uint32_t ok = otbn_read_dmem_u32("ok");
    uint8_t x_r[32];
    otbn_read_dmem("x_r", x_r, 32);
    
    // 5. 最终验证：ok == true && x_r == r
    return (ok && memcmp(x_r, sig_r, 32) == 0);
}
```

---

## 具体验证函数实现

### 1. 标量有效性检查

```c
// 检查标量是否有效：0 < scalar < n
int p256_scalar_valid(const uint8_t *scalar) {
    // 检查是否为全零
    int is_zero = 1;
    for (int i = 0; i < 32; i++) {
        if (scalar[i] != 0) {
            is_zero = 0;
            break;
        }
    }
    if (is_zero) return 0;
    
    // 检查是否小于 n (P-256 曲线阶)
    static const uint8_t p256_n[32] = {
        0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0x00, 0x00, 0x00,
        0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFE,
        0xBC, 0xE6, 0xFA, 0xAD, 0xA7, 0x17, 0x9E, 0x84,
        0xF3, 0xB9, 0xCA, 0xC2, 0xFC, 0x61, 0xE5, 0x21
    };
    
    // 大端比较
    for (int i = 0; i < 32; i++) {
        if (scalar[i] < p256_n[i]) return 1;
        if (scalar[i] > p256_n[i]) return 0;
    }
    return 0;  // scalar == n，无效
}
```

### 2. 曲线点有效性检查

```c
// 检查点是否在 P-256 曲线上
// 验证：y^2 ≡ x^3 + ax + b (mod p)
int p256_point_on_curve(const uint8_t *x, const uint8_t *y) {
    // 加载曲线参数
    bigint_p256 p, a, b, x_bi, y_bi, lhs, rhs;
    
    bigint_p256_from_bytes(&p, p256_p);
    bigint_p256_from_bytes(&a, p256_a);
    bigint_p256_from_bytes(&b, p256_b);
    bigint_p256_from_bytes(&x_bi, x);
    bigint_p256_from_bytes(&y_bi, y);
    
    // 计算左边：y^2 mod p
    bigint_p256_mulmod(&lhs, &y_bi, &y_bi, &p);
    
    // 计算右边：x^3 + ax + b mod p
    bigint_p256 tmp1, tmp2;
    bigint_p256_mulmod(&tmp1, &x_bi, &x_bi, &p);  // x^2
    bigint_p256_mulmod(&tmp2, &tmp1, &x_bi, &p);  // x^3
    bigint_p256_mulmod(&tmp1, &a, &x_bi, &p);     // ax
    bigint_p256_addmod(&rhs, &tmp2, &tmp1, &p);   // x^3 + ax
    bigint_p256_addmod(&rhs, &rhs, &b, &p);       // x^3 + ax + b
    
    // 比较
    return bigint_p256_equal(&lhs, &rhs);
}
```

### 3. 签名有效性检查

```c
// 检查 ECDSA 签名是否有效
int p256_signature_valid(const uint8_t *r, const uint8_t *s) {
    // 1. 检查 r != 0
    if (is_zero(r, 32)) return 0;
    
    // 2. 检查 s != 0
    if (is_zero(s, 32)) return 0;
    
    // 3. 检查 r < n
    if (!p256_scalar_valid(r)) return 0;
    
    // 4. 检查 s < n
    if (!p256_scalar_valid(s)) return 0;
    
    return 1;
}
```

---

## 完整的 API 设计

### P-256 API

```c
// 初始化
int p256_init(void);

// 密钥生成
int p256_keygen(uint8_t *privkey, uint8_t *pubkey_x, uint8_t *pubkey_y);

// 签名
int p256_sign(const uint8_t *privkey, const uint8_t *msg, 
              uint8_t *sig_r, uint8_t *sig_s);

// 验证
int p256_verify(const uint8_t *pubkey_x, const uint8_t *pubkey_y,
                const uint8_t *msg, const uint8_t *sig_r, const uint8_t *sig_s);

// ECDH 共享密钥
int p256_ecdh_shared_key(const uint8_t *privkey, 
                         const uint8_t *pubkey_x, const uint8_t *pubkey_y,
                         uint8_t *shared_key);
```

### P-384 API

```c
// 类似 P-256，但使用 48 字节坐标
int p384_init(void);
int p384_keygen(uint8_t *privkey, uint8_t *pubkey_x, uint8_t *pubkey_y);
int p384_sign(const uint8_t *privkey, const uint8_t *msg, 
              uint8_t *sig_r, uint8_t *sig_s);
int p384_verify(const uint8_t *pubkey_x, const uint8_t *pubkey_y,
                const uint8_t *msg, const uint8_t *sig_r, const uint8_t *sig_s);
int p384_ecdh_shared_key(const uint8_t *privkey, 
                         const uint8_t *pubkey_x, const uint8_t *pubkey_y,
                         uint8_t *shared_key);
```

---

## 错误码定义

```c
typedef enum {
    OK = 0,
    ERROR_INVALID_PRIVATE_KEY = 1,   // 私钥无效（0 或 >= n）
    ERROR_INVALID_PUBLIC_KEY = 2,    // 公钥不在曲线上
    ERROR_INVALID_SIGNATURE = 3,     // 签名无效（r 或 s 为 0 或 >= n）
    ERROR_INVALID_MESSAGE = 4,       // 消息无效
    ERROR_OTBN_EXECUTION = 5,        // OTBN 执行错误
    ERROR_OTBN_TIMEOUT = 6,          // OTBN 超时
    ERROR_INTERNAL = 7,              // 内部错误
} ecc_status_t;
```

---

## 实施步骤

1. **Phase 1：外部验证函数**
   - 实现 `p256_scalar_valid()`
   - 实现 `p256_point_on_curve()`
   - 实现 `p256_signature_valid()`

2. **Phase 2：包装函数**
   - 实现 `p256_sign_wrapper()`
   - 实现 `p256_verify_wrapper()`
   - 移除 OTBN 内部的 retry 循环

3. **Phase 3：安全随机数**
   - 集成硬件 TRNG
   - 实现安全的随机数生成和验证

4. **Phase 4：测试**
   - 添加边界测试
   - 添加安全性测试
   - 添加性能测试
