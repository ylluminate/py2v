import sys


def bump(x: int) -> int:
    return x + 1


print(bump(sys.maxsize))
