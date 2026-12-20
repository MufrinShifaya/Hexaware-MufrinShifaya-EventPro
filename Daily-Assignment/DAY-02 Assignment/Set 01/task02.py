
import time

class ChainedHashTable:
    def __init__(self, size):
        self.size = size
        self.table = [[] for _ in range(size)]

    def hash_function(self, key):
        return sum(ord(char) for char in key) % self.size

    def insert(self, key, value):
        index = self.hash_function(key)

        for i, (old_key, old_value) in enumerate(self.table[index]):
            if old_key == key:
                self.table[index][i] = (key, value)
                return

        self.table[index].append((key, value))

    def search(self, key):
        index = self.hash_function(key)

        for stored_key, value in self.table[index]:
            if stored_key == key:
                return value

        return None


small_table = ChainedHashTable(5)

small_table.insert("SKU-100", "Product-A")
small_table.insert("SKU-105", "Product-B")

index1 = small_table.hash_function("SKU-100")
index2 = small_table.hash_function("SKU-105")

print("Collision Demonstration:")
print("SKU-100 Index:", index1)
print("SKU-105 Index:", index2)
print("Same Bucket:", index1 == index2)
print("Bucket Contents:", small_table.table[index1])

custom_table = ChainedHashTable(200003)

sku_dict = {}

for i in range(100000):
    sku = f"SKU-{i:06d}"
    product = f"Product-{i}"

    custom_table.insert(sku, product)
    sku_dict[sku] = product

target = "SKU-099999"
repetitions = 10000

start = time.perf_counter()

for _ in range(repetitions):
    custom_result = custom_table.search(target)

custom_time = time.perf_counter() - start


start = time.perf_counter()

for _ in range(repetitions):
    dict_result = sku_dict.get(target)

dict_time = time.perf_counter() - start

print("\nSKU Lookup Results:")
print("Custom Hash Table:", custom_result)
print("Built-in Dictionary:", dict_result)

print("\nLookup Time for", repetitions, "searches:")
print("Custom Hash Table:", custom_time, "seconds")
print("Built-in Dictionary:", dict_time, "seconds")
