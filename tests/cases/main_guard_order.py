# Python runs the block of a main guard where it stands. Code after it comes later.
def main() -> None:
    print("main")


def twice(n: int) -> int:
    return 2 * n


total = 1
print("first", total)
if __name__ == "__main__":
    main()
    total = twice(4)
print("after", total)
if __name__ == "__main__":
    print("last", twice(total))
