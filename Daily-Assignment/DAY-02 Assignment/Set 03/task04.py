
def highest_average_window(parcel_counts, window_size):
    if window_size <= 0 or len(parcel_counts) < window_size:
        return None

    current_sum = sum(parcel_counts[:window_size])
    maximum_sum = current_sum
    best_start = 0

    for i in range(window_size, len(parcel_counts)):
        current_sum += parcel_counts[i] - parcel_counts[i - window_size]

        if current_sum > maximum_sum:
            maximum_sum = current_sum
            best_start = i - window_size + 1

    average = maximum_sum / window_size

    return best_start, maximum_sum, average


hourly_parcels = [40, 45, 50, 55, 60, 90, 100, 110, 95, 80, 70, 65]

result = highest_average_window(hourly_parcels, 4)

print("Hourly Parcel Counts:", hourly_parcels)
print("Best 4-Hour Window: Hour", result[0] + 1, "to Hour", result[0] + 4)
print("Total Parcels:", result[1])
print("Highest Average:", result[2])

print("Empty Input:", highest_average_window([], 4))

print("Smaller Input:", highest_average_window([10, 20], 4))

print("Single Window:", highest_average_window([10, 20, 30, 40], 4))
