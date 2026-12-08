from collections import defaultdict


def main() -> None:
    d: dict[str, int] = defaultdict(int)
    d["é"] += 1
    print(f"{d!a}")


if __name__ == "__main__":
    main()
