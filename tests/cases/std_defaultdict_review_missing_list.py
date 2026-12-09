from collections import defaultdict


def main() -> None:
    d: dict[str, list[int]] = defaultdict(list)
    print(len(d["new"]), len(d))
    d["a"].append(1)
    d["a"].append(2)
    print(len(d), d["a"])
    words: dict[str, list[str]] = defaultdict(list)
    words["w"].append("v")
    print(len(words["none"]), len(words), words["w"])


if __name__ == "__main__":
    main()
