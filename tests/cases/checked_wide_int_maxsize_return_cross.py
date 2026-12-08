import sys


def over() -> int:
    return top() + 1


def top() -> int:
    return sys.maxsize


print(over())
