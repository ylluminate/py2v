from string import digits


def main() -> None:
    sizes = {digits: len(digits) for digits in ["ab", "cde"]}
    print(sizes["ab"], sizes["cde"])


if __name__ == "__main__":
    main()
