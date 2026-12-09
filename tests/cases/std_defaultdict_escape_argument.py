from collections import defaultdict


def show(x: dict[str, int]) -> None:
    print(x)


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    d["a"] = 1
    show(d)


if __name__ == "__main__":
    main()
