import sys


def under() -> int:
    return top() - 1


def top() -> int:
    return sys.maxsize


near = top() - 1
print(near, under())
print(under() + 2)
