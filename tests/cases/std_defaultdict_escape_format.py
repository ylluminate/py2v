from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    d["a"] = 1
    print("{}".format(d))


if __name__ == "__main__":
    main()
