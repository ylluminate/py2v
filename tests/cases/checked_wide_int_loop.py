total = 9223372036854775800
for _ in range(7):
    total += 1
print(total)


def climb(steps: int) -> None:
    value = -9223372036854775800
    for _ in range(steps):
        value = value - 1
    print(value)


climb(8)
sizes = [3000000000, 4000000000]
running = 5000000000
for size in sizes:
    running += size * 2
    print(size * 1000000000, -size, sizes[0] + size)
print(running)
