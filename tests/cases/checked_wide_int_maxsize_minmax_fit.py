import sys
from sys import maxsize


def shortest_run(target: int, numbers: list[int]) -> None:
    left = right = total = 0
    best = sys.maxsize
    while right < len(numbers):
        total += numbers[right]
        while total >= target and left <= right:
            best = min(best, right - left + 1)
            total -= numbers[left]
            left += 1
        right += 1
    print(0 if best == sys.maxsize else best)


def largest_sum(numbers: list[int]) -> None:
    best = -maxsize - 1
    current = 0
    for x in numbers:
        current = max(x, current + x)
        best = max(best, current)
    print(best, max(best, maxsize) - 1, min(-maxsize, best, 5) + 1)


shortest_run(7, [2, 3, 1, 2, 4, 3])
shortest_run(70, [2, 3, 1, 2, 4, 3])
largest_sum([-2, 1, -3, 4, -1, 2, 1, -5, 4])
largest_sum([])
pair = [-maxsize - 1, maxsize]
print(max(pair) - 1, min(pair) + 1)
