from collections import defaultdict


def make() -> dict[str, int]:
    d: dict[str, int] = defaultdict(int)
    d["a"] = 1
    return d


def main() -> None:
    print(make())


if __name__ == "__main__":
    main()
