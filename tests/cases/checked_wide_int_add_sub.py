high = 9223372036854775806
low = -9223372036854775807
one = 1
print(high + one, high - high, low - one, low + high)
print(high + 1, low - 1, one + high, -1 + low)
up = 9223372036854775806
up += 1
print(up)
down = -9223372036854775807
down -= one
print(down)
step = 9223372036854775805
for _ in range(2):
    step += one
print(step)
