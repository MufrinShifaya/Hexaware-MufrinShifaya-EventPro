
import csv

transaction_ids = []

with open("transactions.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        transaction_ids.append(row["transactionId"])

transaction_ids.sort()


def linear_search(ids, target):
    comparisons = 0

    for i in range(len(ids)):
        comparisons += 1

        if ids[i] == target:
            return i, comparisons

    return -1, comparisons


def binary_search(ids, target):
    low = 0
    high = len(ids) - 1
    comparisons = 0

    while low <= high:
        mid = (low + high) // 2
        comparisons += 1

        if ids[mid] == target:
            return mid, comparisons

        elif ids[mid] < target:
            low = mid + 1

        else:
            high = mid - 1

    return -1, comparisons


best_target = transaction_ids[len(transaction_ids) // 2]
average_target = transaction_ids[len(transaction_ids) // 3]
worst_target = transaction_ids[-1]

print("Total Transactions:", len(transaction_ids))

for target in [best_target, average_target, worst_target]:
    print("\nTarget Transaction ID:", target)

    linear_result, linear_count = linear_search(transaction_ids, target)
    binary_result, binary_count = binary_search(transaction_ids, target)

    print("Linear Search Result:", linear_result)
    print("Binary Search Result:", binary_result)
    print("Linear Search Comparisons:", linear_count)
    print("Binary Search Comparisons:", binary_count)
