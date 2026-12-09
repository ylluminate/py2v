from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int, {"old": 9})
    print(d["old"])


if __name__ == "__main__":
    main()
