from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    for w in ["b", "a", "b"]:
        d[w] += 1
    for k in d:
        d[k] += 10
        print(k, d[k])
    print([k for k in d])
    print(len(d))
    g: dict[str, list[int]] = defaultdict(list)
    g["x"].append(1)
    g["y"].append(2)
    for k in g:
        print(k, g[k])


if __name__ == "__main__":
    main()
