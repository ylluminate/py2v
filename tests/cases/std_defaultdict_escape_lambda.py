from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    d["a"] = 1
    read = lambda: d["zz"]
    print(read(), len(d))


if __name__ == "__main__":
    main()
