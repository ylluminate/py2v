from collections import defaultdict


def main() -> None:
    d: dict[str, list[int]] = defaultdict(list)
    x = d["new"]
    print(len(d), len(x))
    x.append(1)
    d["new"].append(2)
    print(d["new"], x, len(d))
    d["other"].append(3)
    y = d["other"]
    y.append(4)
    print(d)
    words: dict[str, list[str]] = defaultdict(list)
    w = words["k"]
    w.append("a")
    print(words, w)


if __name__ == "__main__":
    main()
