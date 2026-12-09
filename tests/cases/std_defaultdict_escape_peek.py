from collections import defaultdict


def peek(x: dict[str, int]) -> None:
    print(x["zz"])


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    peek(d)
    print(len(d))


if __name__ == "__main__":
    main()
