import sys as s
from sys import maxsize


def near() -> int:
    return above() - 2


def above() -> int:
    return s.maxsize


def below() -> int:
    return -maxsize


low = -s.maxsize - 1
flipped = -(maxsize - 1)
lo, hi = -maxsize, s.maxsize
print(low, low + 1, flipped, flipped - 1, +low + hi)
print(lo - 1, hi - 1 + 1, lo + hi)
print(above(), near() + 2, below() - 1, -below())
