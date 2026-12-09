def defaultdict(x: int) -> int:
    return x + 1


def main() -> None:
    print(defaultdict(2))
    two = 2
    print(defaultdict(two))


main()
