class Node:
    def __init__(self, value: int) -> None:
        self.value = value


class Table:
    def __init__(self) -> None:
        self.rows: dict[str, list[int]] = {"a": [1, 2, 3]}

    def slot(self, key: str) -> int:
        self.rows[key].append(0)
        return len(self.rows[key]) - 1

    def fill(self, key: str, back: int) -> None:
        for i in range(len(self.rows[key])):
            self.rows[key][i] = self.rows[key][i] * 10
        self.rows[key][-back] = 8
        self.rows[key][self.slot(key)] = 9


def pick(key: int) -> int:
    print("key", key)
    return key


def show(value: int) -> int:
    print("value", value)
    return value


def put(table: dict[str, int], value: int) -> int:
    table["b"] = value
    return value


rows: dict[int, list[int]] = {1: [10, 20, 30], 2: [5]}
back = 2
print(rows[pick(1)][-1], rows[pick(1)][-back], rows[pick(2)][0])
rows[pick(1)][-1] = show(31)
rows[pick(1)][-back] = back
rows[pick(1)][pick(0)] = show(11)
rows[pick(2)][-1] = 6
rows[1][-1] += 1
rows[2][0] = 7
print(rows)

named: dict[int, list[int]] = {1: [1, 2], 2: [3]}
other = named[1]
other.append(4)
named[pick(1)][-back] = show(5)
print(named[pick(1)][-back], other, named)

grid: dict[str, dict[int, list[str]]] = {"x": {1: ["a", "b"]}}
grid["x"][pick(1)][-1] = "c" * show(2)
print(grid, grid["x"][pick(1)][-1])

nodes: dict[int, list[Node]] = {1: [Node(1), Node(2)]}
nodes[1][-1].value = 3
print(nodes[1][-1].value)
lists: dict[int, list[list[int]]] = {1: [[1], [2]]}
lists[pick(1)][-1] = [show(3), 4]
lists[1][-1].append(5)
print(lists)

table = Table()
table.fill("a", 3)
print(table.rows, table.rows["a"][-1])

order: dict[str, int] = {"a": 1, "b": 2}
# V would read order["b"] before put() changes it if this block handed on a missing key.
try:
    print(rows[1][-1], put(order, order["a"] + 10) + order["b"])
except KeyError:
    print("unreachable")
# The other blocks still take their own missing keys.
try:
    print(rows[pick(1)][-1])
    rows[pick(4)][-1] = show(7)
except KeyError as error:
    print("missing", error)
try:
    print(rows[pick(5)][-1])
except KeyError as error:
    print("missing", error)
