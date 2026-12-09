from collections import defaultdict


def grow() -> None:
    g: dict[str, list[int]] = defaultdict(list)
    g["a"].append(len(g))
    print(g)


def add() -> None:
    d: dict[str, int] = defaultdict(int)
    d["a"] += d["b"] + 1
    print(d)


def show() -> None:
    d: dict[str, int] = defaultdict(int)
    print(d, d["new"])


def main() -> None:
    grow()
    add()
    show()


if __name__ == "__main__":
    main()
