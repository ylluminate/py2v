def scale(n: int) -> int:
    big = 9223372036854775807
    w = big * n
    return w


print(scale(1) + 1)
