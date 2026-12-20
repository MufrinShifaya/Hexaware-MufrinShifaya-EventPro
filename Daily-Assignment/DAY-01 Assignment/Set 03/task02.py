import csv
import time

patients = []

with open("patients.csv", "r") as file:
    reader = csv.DictReader(file)
    for row in reader:
        patients.append(row)

patients = patients[:1000]

def selection_sort(data):
    swaps = 0

    for i in range(len(data)):
        min_index = i

        for j in range(i + 1, len(data)):
            if (data[j]["urgencyLevel"], data[j]["appointmentTime"]) < (data[min_index]["urgencyLevel"], data[min_index]["appointmentTime"]):
                min_index = j

        if min_index != i:
            data[i], data[min_index] = data[min_index], data[i]
            swaps += 1

    return data, swaps

def quick_sort(data):
    if len(data) <= 1:
        return data

    pivot = data[0]
    left = []
    right = []

    for item in data[1:]:
        if (item["urgencyLevel"], item["appointmentTime"]) < (pivot["urgencyLevel"], pivot["appointmentTime"]):
            left.append(item)
        else:
            right.append(item)

    return quick_sort(left) + [pivot] + quick_sort(right)

start = time.time()
selection, swaps = selection_sort(patients.copy())
print("Selection Sort Time:", time.time() - start)
print("Selection Sort Swaps:", swaps)

start = time.time()
quick = quick_sort(patients.copy())
print("Quick Sort Time:", time.time() - start)

print("First 5 Sorted Patients:")
for p in quick[:5]:
    print(p["patientId"], p["urgencyLevel"], p["appointmentTime"])