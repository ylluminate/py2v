import sys


class Best:
    def lowest(self, numbers: list[int]) -> int:
        best = sys.maxsize
        for x in numbers:
            best = min(best, x)
        return best


print(Best().lowest([]) + 1)
