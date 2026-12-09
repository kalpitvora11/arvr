# import hashlib

# def trailing_zeros(n):
#     count = 0
#     while n != 0 and n % 2 == 0:
#         count += 1
#         n //= 2
#     return count

# stream = input("Enter elements: ").split()
# max_zero = 0

# print("Actual Distinct Elements =", len(set(stream)))
# print("Element\tHash\tBinary\t\tTrailing Zeros")
# for item in stream:
#     h = int(hashlib.md5(item.encode()).hexdigest(), 16)
#     zeros = trailing_zeros(h)
#     print(item, h % 100000, bin(h)[-8:], zeros, sep="\t")
#     max_zero = max(max_zero, zeros)

# print("Maximum Trailing Zeros =", max_zero)
# print("Estimated Distinct Count =", 2 ** max_zero)



def trailing_zeros(n):
    count = 0
    while n != 0 and n % 2 == 0:
        count += 1
        n //= 2
    return count

stream = list(map(int, input("Enter elements: ").split()))
max_zero = 0

print("Actual Distinct Elements =", len(set(stream)))
print("Element\tHash\tBinary\tTrailing Zeros")
for x in stream:
    h = (3 * x + 1) % 32   # replace with whatever formula is given
    zeros = trailing_zeros(h)
    print(x, h, bin(h)[2:], zeros, sep="\t")
    max_zero = max(max_zero, zeros)

print("Maximum Trailing Zeros =", max_zero)
print("Estimated Distinct Count =", 2 ** max_zero)