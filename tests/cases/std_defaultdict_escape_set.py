from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    d["a"] = 1
    try:
        print(len({d}))
    except TypeError:
        print("unhashable")


if __name__ == "__main__":
    main()
