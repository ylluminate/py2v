import sys


def shortest_run(target: int, numbers: list[int]) -> int:
    left = right = total = 0
    best = sys.maxsize
    while right < len(numbers):
        total += numbers[right]
        while total >= target and left <= right:
            best = min(best, right - left + 1)
            total -= numbers[left]
            left += 1
        right += 1
    return 0 if best == sys.maxsize else best


def largest_product(digits: str) -> int:
    largest = -sys.maxsize - 1
    for i in range(len(digits) - 1):
        product = int(digits[i]) * int(digits[i + 1])
        if product > largest:
            largest = product
    return largest


def spare(digits: str) -> int:
    return largest_product(digits) + 1


print(shortest_run(7, [2, 3, 1, 2, 4, 3]), shortest_run(70, [2, 3, 1, 2, 4, 3]))
print(largest_product("7316"), largest_product("7") + 1, spare("7"))
found = largest_product("")
print(found, found + 2, f"{largest_product('98') - 1}")
