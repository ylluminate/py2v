"""Starred list displays of one item type build a new V array, as in Project Euler 109."""


def checkouts(limit: int) -> int:
    singles: list[int] = [*list(range(1, 21)), 25]
    doubles: list[int] = [2 * x for x in range(1, 21)] + [50]
    count = 0
    for single in singles:
        for double in doubles:
            if single + double < limit:
                count += 1
    return count


def framed(xs: list[int], ys: list[int]) -> list[int]:
    return [0, *xs, *ys, 9]


def quoted(words: list[str]) -> list[str]:
    return ["a", *words, "z"]


def nested(rows: list[int]) -> list[int]:
    inner = [*rows, len(rows)]
    return [*inner, *[r * 10 for r in rows]]


xs = [1, 2, 3]
ys = [4]
empty: list[int] = []
print([*list(range(1, 6)), 25])
print(framed(xs, ys), framed(empty, empty))
base = [1, 2, 3]
copied = [*base]
base.append(7)
copied[0] = 100
print(copied, base)
print([*empty, 1], [*empty])
print(quoted(["m", "n"]), quoted([]))
print(nested([5, 6]))
print(checkouts(30))
