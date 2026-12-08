from collections import defaultdict


def main() -> None:
    d = defaultdict(int)
    print(d)
    x = d["new"]
    d["a"] += 2
    print(d, x, len(d))
    s = defaultdict(str)
    s["k"] += "v"
    print(s)


if __name__ == "__main__":
    main()
