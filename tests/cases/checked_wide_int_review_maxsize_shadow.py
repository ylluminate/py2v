import sys as s


def local(s: int) -> int:
    return s + 1


def inner() -> int:
    s = 7
    return s * 2


print(local(4), inner())
print(s.maxsize)
