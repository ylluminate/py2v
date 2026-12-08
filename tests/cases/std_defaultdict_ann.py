from collections import defaultdict


def main() -> None:
    count: defaultdict[str, int] = defaultdict(int)
    for w in ["a", "b", "a", "c", "a"]:
        count[w] += 1
    print(count["a"], len(count))
    groups: defaultdict[str, list[int]] = defaultdict(list)
    for i, k in enumerate(["x", "y", "x"]):
        groups[k].append(i)
    print(groups["x"], groups["y"])
    names: defaultdict[str, str] = defaultdict(str)
    names["k"] += "v"
    print(names["k"], names["missing"] == "")
    for k, n in count.items():
        print(k, n)
    print(count["zz"])


main()
