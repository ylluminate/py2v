import collections
from collections import defaultdict


def main() -> None:
    q = collections.defaultdict(float)
    a: dict[str, float] = defaultdict(float)
    x = q["new"]
    y = a["new"]
    print(len(q), len(a))
    print(x == float(), y == float())
    print("new" in q, "other" in a)


if __name__ == "__main__":
    main()
