
import csv
import time

orders = []

with open("orders.csv", "r") as file:
    reader = csv.reader(file)
    next(reader)

    for row in reader:
        orders.append(float(row[2]))

def bubble_sort(a):
    for i in range(len(a) - 1):
        for j in range(len(a) - 1 - i):
            if a[j] < a[j + 1]:
                temp = a[j]
                a[j] = a[j + 1]
                a[j + 1] = temp
    return a

def merge_sort(a):
    if len(a) <= 1:
        return a

    mid = len(a) // 2
    left = merge_sort(a[:mid])
    right = merge_sort(a[mid:])

    result = []
    i = 0
    j = 0

    while i < len(left) and j < len(right):
        if left[i] >= right[j]:
            result.append(left[i])
            i += 1
        else:
            result.append(right[j])
            j += 1

    while i < len(left):
        result.append(left[i])
        i += 1

    while j < len(right):
        result.append(right[j])
        j += 1

    return result

sample = [100, 300, 200, 500, 400]

print("Initial Sample:", sample)

for i in range(3):
    for j in range(len(sample) - 1 - i):
        if sample[j] < sample[j + 1]:
            temp = sample[j]
            sample[j] = sample[j + 1]
            sample[j + 1] = temp
    print("Pass", i + 1, ":", sample)

test_data = orders[:10000]

start = time.perf_counter()
bubble_result = bubble_sort(test_data.copy())
end = time.perf_counter()
bubble_time = end - start

start = time.perf_counter()
merge_result = merge_sort(test_data.copy())
end = time.perf_counter()
merge_time = end - start

start = time.perf_counter()
merge_50000 = merge_sort(orders.copy())
end = time.perf_counter()
merge_50000_time = end - start

print("Total Orders:", len(orders))
print("Bubble Sort First 10 Amounts:", bubble_result[:10])
print("Merge Sort First 10 Amounts:", merge_result[:10])
print("Bubble Sort Time for 10000:", bubble_time)
print("Merge Sort Time for 10000:", merge_time)
print("Merge Sort Time for 50000:", merge_50000_time)
