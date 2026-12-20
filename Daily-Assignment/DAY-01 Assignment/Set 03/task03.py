import csv

booked = set()
duplicates = []

with open("patients.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        key = (row["patientId"], row["appointmentTime"])

        if key in booked:
            duplicates.append(key)
        else:
            booked.add(key)

print("Double Booked Slots:", duplicates)
print("Total Duplicates:", len(duplicates))