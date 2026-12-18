import math
from math import comb, perm


def pascal_row(n: int) -> list[int]:
    return [comb(n, k) for k in range(n + 1)]


def arrangements(n: int, k: int) -> int:
    return math.perm(n, k) // math.factorial(k)


print(math.comb(0, 0), math.comb(5, 0), math.comb(5, 2), math.comb(5, 5), math.comb(5, 6))
print(math.comb(60, 30), comb(66, 33))
print(math.perm(0), math.perm(5), math.perm(5, None), math.perm(5, 0))
print(math.perm(5, 2), math.perm(5, 6), perm(20), perm(7, 3))
print(pascal_row(6))
total = 0
for size in range(4):
    total += comb(10, size) + perm(4, size)
print(total, arrangements(9, 4) == comb(9, 4))
print(comb(5, 1) / 2, math.perm(5, 1) / 2)
