from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    d["a"] = 1
    other = d
    print(other)


if __name__ == "__main__":
    main()
