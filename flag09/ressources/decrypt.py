f = open("token", "rb").read().strip()
print("".join([chr(f[i] - i) for i in range(len(f))]))
