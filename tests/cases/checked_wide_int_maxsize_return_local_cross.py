import sys


def lowest(numbers: list[int]) -> int:
    best = sys.maxsize
    for x in numbers:
        best = min(best, x)
    return best


print(lowest([]) + 1)
