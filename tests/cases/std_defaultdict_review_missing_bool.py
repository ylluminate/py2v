import collections
from collections import defaultdict


def main() -> None:
    q = collections.defaultdict(bool)
    a: dict[str, bool] = defaultdict(bool)
    x = q["new"]
    y = a["new"]
    print(len(q), len(a))
    print(x == bool(), y == bool())
    print("new" in q, "other" in a)


if __name__ == "__main__":
    main()
