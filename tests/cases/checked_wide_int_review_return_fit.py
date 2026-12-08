def large() -> int:
    return 9223372036854775807


def small() -> int:
    return -9223372036854775807


print(large() - 1 + 1, small() + 0, -small(), small() - 1)
