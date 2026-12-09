import collections
from collections import defaultdict


def main() -> None:
    q = collections.defaultdict(int)
    print(q)
    x = q["new"]
    q["x"] += 2
    print(q)
    print(x, q, "end")
    print(str(q))
    print(repr(q))
    print(f"v={q}")
    print(f"{q!r} {q!s}")
    s: dict[str, str] = defaultdict(str)
    s["it's"] = "a\nb"
    s['say "hi"'] = ""
    print(s)
    f: dict[str, float] = defaultdict(float)
    f["a"] += 2.0
    f["b"] = 1e20
    print(f)
    b = collections.defaultdict(bool)
    b["t"] = True
    seen = b["f"]
    print(b, seen)
    n: dict[str, list[int]] = defaultdict(list)
    n["a"].append(1)
    m = len(n["empty"])
    print(n, m)
    w: dict[str, list[str]] = defaultdict(list)
    w["k"].append("it's")
    text = str(w)
    print(text)


if __name__ == "__main__":
    main()
