# import hashlib

# size = int(input("Enter Bloom Filter size: "))
# bits = [0] * size

# def get_hashes(x):
#     b = x.encode()
#     h1 = int(hashlib.md5(b).hexdigest(), 16) % size
#     h2 = int(hashlib.sha1(b).hexdigest(), 16) % size
#     h3 = int(hashlib.sha256(b).hexdigest(), 16) % size
#     return [h1, h2, h3]

# insert_items = input("Enter elements to insert: ").split()
# check_items = input("Enter elements to check: ").split()

# print("\n==== BLOOM FILTER IMPLEMENTATION ====")
# print("\n--- Inserting Elements ---")
# for item in insert_items:
#     pos = get_hashes(item)
#     for p in pos:
#         bits[p] = 1
#     print(f"Inserted: {item}")
#     print("Hash indices:", ", ".join(map(str, pos)))
#     print("Bit Array:", bits, "\n")

# print("--- Membership Check ---")
# for item in check_items:
#     pos = get_hashes(item)
#     res = "Probably Present" if all(bits[p] == 1 for p in pos) else "Definitely Not Present"
#     print(f"Checking: {item}")
#     print("Hash indices:", ", ".join(map(str, pos)))
#     print(f"Result: {res}\n")



size = int(input("Enter Bloom Filter size: "))
bits = [0] * size

def get_hashes(item):
    x = int(item) if item.isdigit() else sum(ord(c) for c in item)
    h1 = (x + 1) % size       # replace with given h1(x)
    h2 = (2 * x + 3) % size   # replace with given h2(x)
    h3 = (3 * x + 5) % size   # remove if only 2 hashes are given
    return [h1, h2, h3]

insert_items = input("Enter elements to insert: ").split()
check_items = input("Enter elements to check: ").split()

print("\n==== BLOOM FILTER IMPLEMENTATION ====")
print("\n--- Inserting Elements ---")
for item in insert_items:
    pos = get_hashes(item)
    for p in pos:
        bits[p] = 1
    print(f"Inserted: {item}")
    print("Hash indices:", ", ".join(map(str, pos)))
    print("Bit Array:", bits, "\n")

print("--- Membership Check ---")
for item in check_items:
    pos = get_hashes(item)
    res = "Probably Present" if all(bits[p] == 1 for p in pos) else "Definitely Not Present"
    print(f"Checking: {item}")
    print("Hash indices:", ", ".join(map(str, pos)))
    print(f"Result: {res}\n")