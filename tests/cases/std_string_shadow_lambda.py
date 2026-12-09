from string import digits


def main() -> None:
    names: list[str] = ["ab", "cd"]
    print(list(map(lambda digits: digits.upper(), names)))


if __name__ == "__main__":
    main()
