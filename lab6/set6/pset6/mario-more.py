from cs50 import get_int

while True:
    height = get_int("Height: ")
    if 1 <= height <= 8:
        break

for i in range(height):
    # Left pyramid
    print(" " * (height - i - 1), end="")   # Leading spaces
    print("#" * (i + 1), end="")            # Left hashes

    print("  ", end="")                     # Two spaces

    print("#" * (i + 1))                    # Right hashes, end normally
