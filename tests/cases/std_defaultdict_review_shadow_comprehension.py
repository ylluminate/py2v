from string import digits


def main() -> None:
    names: list[str] = ["ab", "cd"]
    print([digits for digits in names])
    print([digits[0] for digits in names if "a" in digits])


if __name__ == "__main__":
    main()
