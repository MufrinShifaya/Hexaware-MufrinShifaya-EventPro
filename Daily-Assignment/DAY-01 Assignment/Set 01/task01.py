
import csv
import time

orders = []

with open("orders.csv", "r") as file:
    reader = csv.reader(file)
    next(reader)

    for row in reader:
        orders.append(row[0])

def linear_search(orders, target):
    for i in range(len(orders)):
        if orders[i] == target:
            return i
    return -1

def binary_search(orders, target):
    low = 0
    high = len(orders) - 1

    while low <= high:
        mid = (low + high) // 2

        if orders[mid] == target:
            return mid
        elif orders[mid] < target:
            low = mid + 1
        else:
            high = mid - 1

    return -1

target = "40000"

start = time.perf_counter()
result1 = linear_search(orders, target)
end = time.perf_counter()
linear_time = end - start

start = time.perf_counter()
result2 = binary_search(orders, target)
end = time.perf_counter()
binary_time = end - start

print("Total Orders:", len(orders))
print("Target Order ID:", target)
print("Linear Search Result:", result1)
print("Binary Search Result:", result2)
print("Linear Search Time:", linear_time)
print("Binary Search Time:", binary_time)
