from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    d["a"] = 1

    def reset() -> None:
        nonlocal d
        d = {"z": 0}

    reset()
    print(d)


if __name__ == "__main__":
    main()
