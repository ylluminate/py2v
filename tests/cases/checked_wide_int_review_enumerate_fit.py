xs = [9223372036854775806, 5]
ys = [9223372036854775806, 5]
for i, x in enumerate(xs):
    print(i, x + 1)
for a, b in zip(xs, ys):
    print(a + 1, b - 1)
