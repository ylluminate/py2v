import collections
from collections import defaultdict


def main() -> None:
    q = collections.defaultdict(int)
    a: dict[str, int] = defaultdict(int)
    x = q["new"]
    y = a["new"]
    print(len(q), len(a))
    print(x == int(), y == int())
    print("new" in q, "other" in a)


if __name__ == "__main__":
    main()
