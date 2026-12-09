from collections import defaultdict
def mark(s: str) -> str:
    print(s)
    return s
def main():
    d: dict[str, str] = defaultdict(str)
    d[mark("key")] = mark("value")
if __name__ == "__main__":
    main()
