import collections
from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    d["a"] = 1
    d["b"] += 2
    x = d["c"]
    del d["a"]
    print(d, len(d), x)
    q = collections.defaultdict(str)
    q["k"] += "v"
    del q["k"]
    print(q, len(q))
    print(q["k"] == "", len(q))
    g: dict[str, list[int]] = defaultdict(list)
    g["x"].append(1)
    del g["x"]
    print(g)


if __name__ == "__main__":
    main()
