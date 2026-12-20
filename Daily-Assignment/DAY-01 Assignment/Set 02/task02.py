
import csv
import time

transactions = []

with open("transactions.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        if len(transactions) < 1000:
            transactions.append(row)

insertion_data = transactions.copy()

start = time.time()

for i in range(1, len(insertion_data)):
    current = insertion_data[i]
    j = i - 1

    while j >= 0 and insertion_data[j]["postingDate"] > current["postingDate"]:
        insertion_data[j + 1] = insertion_data[j]
        j = j - 1

    insertion_data[j + 1] = current

insertion_time = time.time() - start


def merge_sort(data):
    if len(data) <= 1:
        return data

    mid = len(data) // 2

    left = merge_sort(data[:mid])
    right = merge_sort(data[mid:])

    result = []
    i = 0
    j = 0

    while i < len(left) and j < len(right):
        if left[i]["postingDate"] <= right[j]["postingDate"]:
            result.append(left[i])
            i = i + 1
        else:
            result.append(right[j])
            j = j + 1

    while i < len(left):
        result.append(left[i])
        i = i + 1

    while j < len(right):
        result.append(right[j])
        j = j + 1

    return result


start = time.time()
merge_data = merge_sort(transactions)
merge_time = time.time() - start

print("Total Transactions:", len(transactions))

print("\nInsertion Sort - First 5 Records:")
for i in range(5):
    print(insertion_data[i]["transactionId"],
          insertion_data[i]["postingDate"])

print("\nMerge Sort - First 5 Records:")
for i in range(5):
    print(merge_data[i]["transactionId"],
          merge_data[i]["postingDate"])

print("\nInsertion Sort Time:", insertion_time)
print("Merge Sort Time:", merge_time)

print("\nBoth Sorting Results Match:",
      insertion_data == merge_data)
