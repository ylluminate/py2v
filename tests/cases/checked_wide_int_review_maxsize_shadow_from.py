from sys import maxsize


def f(maxsize: int) -> int:
    return maxsize + 1


def g() -> int:
    maxsize = 3
    return maxsize * 2


print(f(10), g(), maxsize)
