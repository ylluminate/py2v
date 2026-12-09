from string import digits


def main() -> None:
    names: list[str] = ["ab", "cd"]
    if (digits := names[0]) == "ab":
        print(digits, digits[0])


if __name__ == "__main__":
    main()
