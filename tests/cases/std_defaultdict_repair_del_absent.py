from collections import defaultdict
def main():
    d: dict[str, int] = defaultdict(int)
    del d["absent"]
    print("survived")
if __name__ == "__main__":
    main()
