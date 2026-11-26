# `modules/crypto/mbedtls/library/rsa_alt.c` 改动

> 按**符号**定位，不按行号。以下代码是改动语义，函数名/返回类型以你们树里为准。

## 1. `rsa_otbn_select_mode()`：增加 128 / 192 两档

在现有按模长选择 mode 的分支里补两项：

```c
switch (num_bytes) {
case 128:
    return MODE_RSA_1024_MODEXP;
case 192:
    return MODE_RSA_1536_MODEXP;
case 256:
    return MODE_RSA_2048_MODEXP;
case 384:
    return MODE_RSA_3072_MODEXP;
case 512:
    return MODE_RSA_4096_MODEXP;
default:
    return -EINVAL;
}
```

## 2. `mbedtls_ls_otbn_rsa_modexp()`：放开长度判断

把原来的 `256 / 384 / 512` 白名单扩成五档：

```c
if (num_bytes != 128 && num_bytes != 192 &&
    num_bytes != 256 && num_bytes != 384 && num_bytes != 512) {
    return -EINVAL;
}
```

**顺序要求**：必须先让板上的 OTBN IMEM 换成新的 `rsa_imem`（含 128/192 档），
再放这个判断。否则 128/192 请求会被送进没有对应 `beq` 的固件，落到 `unimp`。

## 3. （可选，建议）`rsa_otbn_load_app()` 加缓存判断

Miller-Rabin 每轮都会调用一次模幂。如果加载函数每次都重写 IMEM：

```c
if (ls_otbn_imem_firmware_get() == OTBN_FIRMWARE_RSA_MODEXP) {
    return 0;
}
```

这是性能优化，不是正确性要求。

## 4. 不改的部分

- `montmul` / `modexp` 的大小逻辑：limb 数由固件入口的 `x30` 决定。
- DMEM 布局：与现有 256/384/512 档完全一致，只是实际使用的长度更短。
- `rsa_imem` 数组之外，`RSA_IMEM_SIZE` 用 `sizeof(rsa_imem)` 自动跟随。
