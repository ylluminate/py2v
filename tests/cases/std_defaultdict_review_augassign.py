import collections
from collections import defaultdict


def main() -> None:
    q = collections.defaultdict(int)
    a: dict[str, int] = defaultdict(int)
    s: dict[str, str] = defaultdict(str)
    f: dict[str, float] = defaultdict(float)
    q["x"] += 2
    q["x"] += 3
    a["y"] += 1
    s["z"] += "ab"
    f["w"] += 0.5
    print(len(q), q["x"])
    print(len(a), a["y"])
    print(s["z"], f["w"])


if __name__ == "__main__":
    main()
