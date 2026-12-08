import collections


def main() -> None:
    d = collections.defaultdict(int)
    for w in ["a", "b", "a"]:
        d[w] += 1
    print(d["a"], d["b"])
    g: dict[str, list[int]] = collections.defaultdict(list)
    g["x"].append(1)
    g["x"].append(2)
    print(g["x"])
    for k, n in d.items():
        print(k, n)
    print(d["q"], g["y"])


main()
