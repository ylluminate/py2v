class Store:
    def __init__(self) -> None:
        self.prefix = "item-"

    def get(self, key: str) -> str:
        return self.prefix + key


class Cache:
    def __init__(self) -> None:
        self.data: dict[str, int] = {"zero": 0}

    def contains(self, k: str) -> bool:
        return self.data.get(k) is not None

    def missing_default(self, k: str) -> bool:
        return self.data.get(k, None) is None

    def read_or(self, k: str) -> int:
        return self.data.get(k, 99)


def lookup(d: dict[str, int], key: str) -> str:
    val = d.get(key)
    if val is None:
        return "missing"
    else:
        return "found " + str(val)


def describe(d: dict[str, int], key: str) -> str:
    val = d.get(key, None)
    if val is not None:
        return key + "=" + str(val)
    return key + " absent"


def main() -> None:
    d: dict[str, int] = {"present": 5, "zero": 0}
    print(d.get("present") is not None)
    print(d.get("missing") is None)
    zero = d.get("zero")
    print(zero is not None)
    if zero is not None:
        print(zero == 0)
    print(d.get("missing", None) is None)
    print(d.get("missing", 42) == 42)
    print(d.get("present", 42))
    print(lookup(d, "present"))
    print(lookup(d, "zero"))
    print(lookup(d, "missing"))
    print(describe(d, "zero"))
    print(describe(d, "nope"))
    names: dict[str, str] = {"x": "ex", "empty": ""}
    print(names.get("x") is not None)
    print(names.get("empty") is not None)
    print(names.get("y") is None)
    print(names.get("y", "why"))
    s = Store()
    print(s.get("a"))
    c = Cache()
    print(c.contains("zero"), c.contains("missing"))
    print(c.missing_default("zero"), c.missing_default("missing"))
    print(c.read_or("zero"), c.read_or("missing"))
    print(c.data.get("zero") is not None, c.data.get("missing") is None)


if __name__ == "__main__":
    main()
