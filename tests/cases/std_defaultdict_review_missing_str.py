import collections
from collections import defaultdict


def main() -> None:
    q = collections.defaultdict(str)
    a: dict[str, str] = defaultdict(str)
    x = q["new"]
    y = a["new"]
    print(len(q), len(a))
    print(x == str(), y == str())
    print("new" in q, "other" in a)


if __name__ == "__main__":
    main()
