from string import digits
def main():
    try:
        raise ValueError("why")
    except ValueError as digits:
        print(str(digits))
if __name__ == "__main__":
    main()
