from collections import defaultdict


def add(items: list[int]) -> None:
    items.append(5)


def borrow() -> None:
    g: dict[str, list[int]] = defaultdict(list)
    add(g["a"])
    print(g["a"])


def pop() -> None:
    g: dict[str, list[int]] = defaultdict(list)
    g["a"].append(3)
    g["a"].append(1)
    g["a"].pop(0)
    print(g["a"])


def sliced() -> None:
    g: dict[str, list[int]] = defaultdict(list)
    g["a"].append(3)
    x = g["a"][:]
    x[0] = 9
    print(x, g["a"])


def loops() -> None:
    d: dict[str, int] = defaultdict(int)
    keys: list[str] = ["a", "b"]
    print(len([d[a] for a in keys for b in keys]))


def main() -> None:
    borrow()
    pop()
    sliced()
    loops()


if __name__ == "__main__":
    main()
