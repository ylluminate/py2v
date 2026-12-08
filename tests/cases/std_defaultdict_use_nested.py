from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    keys: list[str] = ["p", "q"]
    print([d[k] for k in keys], len(d))
    print(sum(d[k] for k in ["r", "p"]), len(d))
    print(d["s"] + 5, str(d["t"]) + "!", len(d))
    if d["u"] == 0 and len(d) > 2:
        print("inserted", len(d))
    i = 0
    while d["w" + str(i)] == 0 and i < 2:
        i += 1
    print(f"{len(d)} {d['v']} {len(d)}")
    d["a"] = d["b"] + 1
    print(len(d), d["a"], "z" in d)
    n: dict[int, int] = defaultdict(int)
    n[3] += 1
    print(n[3], n[4], len(n))


if __name__ == "__main__":
    main()
