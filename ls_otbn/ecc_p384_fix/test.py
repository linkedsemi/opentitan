




# P-384 (secp384r1) 曲线参数
p = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFF0000000000000000FFFFFFFF  # 模数
a = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFF0000000000000000FFFFFFFC  # 系数a
b = 0xB3312FA7E23EE7E4988E056BE3F82D19181D9C6EFE8141120314088F5013875AC656398D8A2ED19D2A85C8EDD3EC2AEF  # 系数b
n = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC7634D81F4372DDF581A0DB248B0A77AECEC196ACCC52973  # 阶n
Gx = 0xAA87CA22BE8B05378EB1C71EF320AD746E1D3B628BA79B9859F741E082542A385502F25DBF55296C3A545E3872760AB7  # 基点Gx
Gy = 0x3617DE4A96262C6F5D9E98BF9292DC29F8F41DBD289A147CE9DA3113B5F0B8C00A60B1CE1D7E819D7A431D7C90EA0E5F  # 基点Gy



def mod_inv(k, p):
    """模逆元：k^-1 mod p (费马小定理)"""
    return pow(k, p-2, p)

def point_add(x1, y1, x2, y2, p, a):
    """椭圆曲线点加：P + Q"""
    if x1 == 0 and y1 == 0:
        return x2, y2
    if x2 == 0 and y2 == 0:
        return x1, y1
    if x1 == x2 and y1 != y2:
        return 0, 0  # 无穷远点
    if x1 == x2:
        l = (3 * x1 * x1 + a) * mod_inv(2 * y1, p) % p  # 切线斜率
    else:
        l = (y2 - y1) * mod_inv(x2 - x1, p) % p  # 割线斜率
    x3 = (l * l - x1 - x2) % p
    y3 = (l * (x1 - x3) - y1) % p
    return x3, y3

def point_mul(k, x, y, p, a):
    """标量乘法：k * P (快速幂法)"""
    rx, ry = 0, 0
    while k > 0:
        if k % 2 == 1:
            rx, ry = point_add(rx, ry, x, y, p, a)
        x, y = point_add(x, y, x, y, p, a)
        k = k // 2
    return rx, ry



import secrets

def generate_keypair():
    """生成P-384密钥对 (私钥d, 公钥Q)"""
    d = secrets.randbelow(n - 1) + 1  # 随机私钥 d ∈ [1, n-1]
    Qx, Qy = point_mul(d, Gx, Gy, p, a)  # 公钥 Q = d * G
    return d, (Qx, Qy)

# 示例：生成Alice和Bob的密钥对
# dA, QA = generate_keypair()  # Alice的私钥和公钥
# dB, QB = generate_keypair()  # Bob的私钥和公钥
# print("Alice私钥:", hex(dA))
# print("Alice公钥:", (hex(QA[0]), hex(QA[1])))
# print("Bob私钥:", hex(dB))
# print("Bob公钥:", (hex(QB[0]), hex(QB[1])))

dA = 0x1514131211100f0e0d0c0b0a09080706238c127432812e2020b2a6ee9ed517192fe026185e9abeda7b757138938e1b1c
Qx = 0x8e79b1e1b84007df6b71f862464fd4d173624e85ea5c46d23bb4db167fb89b47965a31bf99825a6c6273950ee0d12040
Qy = 0xc58d25fe40921fb06ae53c227314f352e20880881d152c1cacaa2f9e2091f67f6685807581a330e88fbfabcba01f1993
QB = (Qx, Qy)


def compute_shared_secret(d, Q, p, a):
    """计算共享密钥：S = d * Q"""
    Sx, Sy = point_mul(d, Q[0], Q[1], p, a)
    return Sx  # 通常取x坐标作为共享密钥

# Alice计算共享密钥
SA = compute_shared_secret(dA, QB, p, a)
# Bob计算共享密钥
# SB = compute_shared_secret(dB, QA, p, a)

print("Alice计算的共享密钥:", hex(SA))
# print("Bob计算的共享密钥:  ", hex(SB))
# print("共享密钥是否一致:", SA == SB)  # 必须为True


# # 验证密钥交换
# if SA == SB:
#     print("ECDH成功！共享密钥的x坐标:")
#     print(hex(SA))
# else:
#     print("错误：共享密钥不一致！")



# 验证公钥是否在曲线上
def is_on_curve(x, y, p, a, b):
    return (y * y) % p == (x * x * x + a * x + b) % p

# print("Alice公钥在曲线上:", is_on_curve(QA[0], QA[1], p, a, b))
print("Bob公钥在曲线上:  ", is_on_curve(QB[0], QB[1], p, a, b))


R = 0xb15f34fcaede59020c78a088650f15c0c2ecb0a0a661c4c332f6b198ed351658ef45737ebbe6b7842055344c431902af
R_M = 0x34b8cf0d07af8bbd4aeb0901727ad9f75238e263f410f9ebdf461cbedb852a1d7239172f1898fca162685d566d9bf395
print("Alice计算的共享密钥:", hex(R+R_M))