import random


def check():
    deck = random.sample(range(4), 3)
    picked = random.sample(deck, 2)
    other = picked
    other.append(33)
    picked.append(44)
    print(picked is other)
    print(len(other))
    print(other[-1])
    print(len(deck))


check()
