from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(lambda: 7)
    print(d["x"])


if __name__ == "__main__":
    main()
