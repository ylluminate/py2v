# A starred str unpacks into characters, and mixed scalar or nested item types hold mixed Python types.
ints = [1, 2]
print([*ints, 1.5])
print([*ints, [3]])
print([*"ab", "c"])
