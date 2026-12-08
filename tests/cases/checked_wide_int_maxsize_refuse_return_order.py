import sys


def above() -> int:
    return lowest([]) + 1


def lowest(numbers: list[int]) -> int:
    best = sys.maxsize
    for x in numbers:
        best = min(best, x)
    return best


print(above())
