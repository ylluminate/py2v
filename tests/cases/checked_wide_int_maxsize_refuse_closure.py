import sys


def outer() -> int:
    far = sys.maxsize

    def inner() -> int:
        return far + 1

    return inner()


print(outer())
