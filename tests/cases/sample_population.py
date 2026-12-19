import random


def check():
    deck = [1, 2, 3]
    values = random.sample(deck, 2)
    alias = values
    alias.append(10)
    values.append(11)
    print(values is alias)
    print(len(values))
    print(values[-2])
    print(alias[-1])
    print(deck)


check()
