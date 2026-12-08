from collections import defaultdict


def main() -> None:
    g: dict[str, list[int]] = defaultdict(list)
    g["x"].extend([3, 1])
    g["x"].extend(i * 2 for i in range(3))
    g["new"]
    print(len(g))
    print(sorted(g["x"]))
    print(sum(g["x"]))
    print(g["x"][-1], 3 in g["x"])
    for i, v in enumerate(g["x"]):
        print(i, v)
    g["x"][0] = 8
    print(g["x"])
    print(g)


if __name__ == "__main__":
    main()
