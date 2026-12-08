from collections import defaultdict


def reset() -> None:
    global d
    d = {"z": 0}


d: dict[str, int] = defaultdict(int)


def main() -> None:
    d["a"] = 1
    reset()
    print(d)


if __name__ == "__main__":
    main()
