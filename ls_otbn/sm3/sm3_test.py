import struct

def cshift_left(x, l):
    """循环左移函数"""
    l = l % 32
    x = x & 0xFFFFFFFF
    return ((x << l) | (x >> (32 - l))) & 0xFFFFFFFF

def P0(x):
    """置换函数 P0"""
    return x ^ cshift_left(x, 9) ^ cshift_left(x, 17)

def P1(x):
    """置换函数 P1"""
    return x ^ cshift_left(x, 15) ^ cshift_left(x, 23)

def Tj(j):
    """轮常数函数"""
    if j < 16:
        return 0x79CC4519
    else:
        return 0x7A879D8A

def FFj(x, y, z, j):
    """布尔函数 FFj"""
    if j < 16:
        return x ^ y ^ z
    else:
        return (x & y) | (x & z) | (y & z)

def GGj(x, y, z, j):
    """布尔函数 GGj"""
    if j < 16:
        return x ^ y ^ z
    else:
        return (x & y) | ((~x) & z)

def padding(msg):
    """消息填充函数"""
    if isinstance(msg, str):
        msg = msg.encode('utf-8')
    
    msg_len = len(msg)
    bit_len = msg_len * 8
    
    # 添加比特"1"
    padded_msg = bytearray(msg)
    padded_msg.append(0x80)
    
    # 添加比特"0"直到长度满足条件
    while (len(padded_msg) * 8 + 64) % 512 != 0:
        padded_msg.append(0x00)
    
    # 添加原始消息长度（64位，大端序）
    padded_msg.extend(struct.pack('>Q', bit_len))
    
    return padded_msg

def sm3_with_steps(message):
    """SM3 哈希计算，带详细步骤输出"""
    # 初始化变量
    IV = [
        0x7380166F, 0x4914B2B9, 0x172442D7, 0xDA8A0600,
        0xA96F30BC, 0x163138AA, 0xE38DEE4D, 0xB0FB0E4E
    ]
    
    # 消息填充
    padded_msg = padding(message)
    print("=== 消息填充 ===")
    print(f"原始消息: {message}")
    print(f"填充后消息 (十六进制): {padded_msg.hex()}")
    print(f"填充后消息长度: {len(padded_msg)} 字节")
    print()
    
    # 分组处理
    blocks = []
    for i in range(0, len(padded_msg), 64):
        blocks.append(padded_msg[i:i+64])
    
    print(f"消息分组数: {len(blocks)}")
    print()
    
    # 初始化状态
    V = IV.copy()
    print("=== 初始化状态 ===")
    print(f"初始向量 IV: {[hex(x) for x in V]}")
    print()
    
    # 处理每个分组
    for block_idx, block in enumerate(blocks):
        print(f"=== 处理分组 {block_idx + 1} ===")
        
        # 将分组转换为字数组
        W = []
        for i in range(0, 64, 4):
            word = int.from_bytes(block[i:i+4], byteorder='big')
            W.append(word)
        
        print(f"分组数据 (16个字):")
        for i in range(16):
            print(f"  W[{i:2d}] = {hex(W[i])}")
        print()
        
        # 消息扩展
        print("=== 消息扩展 ===")
        for j in range(16, 68):
            term1 = P1(W[j-16] ^ W[j-9] ^ cshift_left(W[j-3], 15))
            term2 = cshift_left(W[j-13], 7)
            term3 = W[j-6]
            W.append(term1 ^ term2 ^ term3)
            # print("W[j-16]:",hex(W[j-16]))
            # print("W[j-9]:",hex(W[j-9]))
            # cccc = cshift_left(W[j-3], 15)
            # print("cshift_left(W[j-3], 15):",hex(cccc))
            # print("P1:",hex(term1))
            # print("P2:",hex(term2))
            # print("P3:",hex(term3))
            print(f"  W[{j:2d}] = P1(W[{j-16}] XOR W[{j-9}] XOR (W[{j-3}] <<< 15)) XOR (W[{j-13}] <<< 7) XOR W[{j-6}] = {hex(W[j])}")
            
        W_prime = []
        for j in range(64):
            W_prime.append(W[j] ^ W[j+4])
            print(f"  W'[{j:2d}] = W[{j}] XOR W[{j+4}] = {hex(W_prime[j])}")
        print()
        
        # 初始化工作变量
        A, B, C, D, E, F, G, H = V
        
        print("=== 压缩函数 ===")
        print("初始工作变量:")
        print(f"  A = {hex(A)}, B = {hex(B)}, C = {hex(C)}, D = {hex(D)}")
        print(f"  E = {hex(E)}, F = {hex(F)}, G = {hex(G)}, H = {hex(H)}")
        print()
        
        # 64轮迭代
        for j in range(64):
            print(f"--- 第 {j:2d} 轮 ---")
            
            # 计算SS1
            ss1_temp = cshift_left(A, 12) + E + cshift_left(Tj(j), j % 32)
            print("cshift_left(A, 12) == ",hex(cshift_left(A, 12)))
            print("E == ",hex(E))
            print("T_t << t == ", j,hex(cshift_left(Tj(j), j % 32)))

            ss1_temp &= 0xFFFFFFFF
            SS1 = cshift_left(ss1_temp, 7)
            
            # 计算SS2
            SS2 = SS1 ^ cshift_left(A, 12)
            
            # 计算TT1
            TT1 = FFj(A, B, C, j) + D + SS2 + W_prime[j]
            TT1 &= 0xFFFFFFFF
            
            # 计算TT2
            TT2 = GGj(E, F, G, j) + H + SS1 + W[j]
            TT2 &= 0xFFFFFFFF
            
            # 更新工作变量
            D = C
            C = cshift_left(B, 9)
            B = A
            A = TT1
            H = G
            G = cshift_left(F, 19)
            F = E
            E = P0(TT2)
            
            print(f"  SS1 = ((A <<< 12) + E + T{j} <<< {j % 32}) <<< 7 = {hex(SS1)}")
            print(f"  SS2 = SS1 XOR (A <<< 12) = {hex(SS2)}")
            print(f" FFj(A, B, C, j) = {hex(FFj(A, B, C, j))}")
            print(f"  TT1 = FF{j}(A,B,C) + D + SS2 + W'[{j}] = {hex(TT1)}")
            print(f"  TT2 = GG{j}(E,F,G) + H + SS1 + W[{j}] = {hex(TT2)}")
            print(f"  更新后: A = {hex(A)}, B = {hex(B)}, C = {hex(C)}, D = {hex(D)}")
            print(f"          E = {hex(E)}, F = {hex(F)}, G = {hex(G)}, H = {hex(H)}")
            print()
        
        # 更新状态向量
        V[0] ^= A
        V[1] ^= B
        V[2] ^= C
        V[3] ^= D
        V[4] ^= E
        V[5] ^= F
        V[6] ^= G
        V[7] ^= H
        
        print(f"分组 {block_idx + 1} 处理完成后状态向量:")
        print(f"  V = {[hex(x) for x in V]}")
        print()
    
    # 生成最终哈希值
    hash_result = b''
    for word in V:
        hash_result += word.to_bytes(4, byteorder='big')
    
    return hash_result.hex()

# 测试代码
if __name__ == "__main__":
    message = "abc"
    print("SM3 哈希计算详细步骤")
    print("====================")
    print(f"输入消息: '{message}'")
    print()
    
    hash_result = sm3_with_steps(message)
    
    print("=== 最终结果 ===")
    print(f"SM3('{message}') = {hash_result}")
    print()
    print("预期结果: 66c7f0f462eeedd9d1f2d46bdc10e4e24167c4875cf2f7a2297da02b8f4ba8e0")
    print(f"计算结果: {hash_result}")
    print(f"结果匹配: {hash_result == '66c7f0f462eeedd9d1f2d46bdc10e4e24167c4875cf2f7a2297da02b8f4ba8e0'}")