import sys


def fewest(coins: list[int], amount: int) -> None:
    need = [sys.maxsize] * (amount + 1)
    need[0] = 0
    for i in range(1, amount + 1):
        for c in coins:
            if c <= i:
                need[i] = min(need[i], need[i - c] + 1)
    print(need[amount])


fewest([1, 2, 5], 11)
fewest([2], 3)
