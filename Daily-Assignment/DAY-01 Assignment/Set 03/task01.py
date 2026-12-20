
import csv
import time

patients = []

with open("patients.csv", "r") as file:
    reader = csv.DictReader(file)
    for row in reader:
        patients.append(row)

patients.sort(key=lambda x: x["patientId"])

targets = ["P01000", "P01200", "P01500"] * 333
targets.append("P02000")

def linear_search(records, target):
    for record in records:
        if record["patientId"] == target:
            return record
    return None

def binary_search(records, target):
    low = 0
    high = len(records) - 1

    while low <= high:
        mid = (low + high) // 2

        if records[mid]["patientId"] == target:
            return records[mid]
        elif records[mid]["patientId"] < target:
            low = mid + 1
        else:
            high = mid - 1

    return None

start = time.time()
for target in targets:
    linear_search(patients, target)
print("Linear Search Time:", time.time() - start)

start = time.time()
for target in targets:
    binary_search(patients, target)
print("Binary Search Time:", time.time() - start)
