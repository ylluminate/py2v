def side(log: list[str], tag: str, value: str) -> str:
    log.append(tag)
    return value


def count_of(log: list[str], tag: str, value: int) -> int:
    log.append(tag)
    return value


def main() -> None:
    log: list[str] = []
    print(side(log, 'a', '') or 'fallback', log)
    print(side(log, 'b', 'kept') or 'fallback', log)
    print(side(log, 'c', '') and 'tail', log)
    print(side(log, 'd', 'x') and 'tail', log)
    spare = 'spare'
    print(side(log, 'e', '') or spare or 'last', log)
    print(count_of(log, 'n', 0) or 8, count_of(log, 'm', 4) or 8)
    print(count_of(log, 'p', 6) and 1)
    print(log)
    table: dict[str, str] = {'a': 'b', 'e': ''}
    print(table.get('q') or 'zero')
    print(table.get('a') or 'zero')
    print(table.get('e') or 'zero')
    minus = -1
    numbers: dict[str, int] = {'a': 5, 'z': 0}
    print(numbers.get('q') or minus)
    print(numbers.get('a') or minus)
    print(numbers.get('z') or minus)
    text = '   '
    print(int(text.strip() or 0))
    padded = ' 12 '
    print(int(padded.strip() or 0))
    print(int(side(log, 'f', '') or 5))
    print(int(side(log, 'g', '41') or 5))


main()
