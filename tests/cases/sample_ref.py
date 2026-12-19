import random


def check():
    values: list[int] = random.sample(range(8), 2)
    alias = values
    alias.append(10)
    values.append(11)
    print(values is alias)
    print(len(values))
    print(values[-2])
    print(alias[-1])


check()
