from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    for w in ["b", "a", "b"]:
        d[w] += 1
    for k, n in d.items():
        print(k, n)
    for k in d.keys():
        print(k)
    total = 0
    for n in d.values():
        total += n
    print(total)
    print(d.get("b", 9), d.get("zz", 9), len(d))
    print("a" in d, "zz" not in d, len(d))


if __name__ == "__main__":
    main()
