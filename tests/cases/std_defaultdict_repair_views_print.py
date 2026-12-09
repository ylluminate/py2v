from collections import defaultdict
def main():
    d: dict[str, int] = defaultdict(int)
    d["a"] = 1
    print(d.keys())
if __name__ == "__main__":
    main()
