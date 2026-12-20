def merge_sorted_lists(first, second):
    i = 0
    j = 0
    merged = []

    while i < len(first) and j < len(second):
        if first[i] <= second[j]:
            merged.append(first[i])
            i += 1
        else:
            merged.append(second[j])
            j += 1

    while i < len(first):
        merged.append(first[i])
        i += 1

    while j < len(second):
        merged.append(second[j])
        j += 1

    return merged

north_office = [101, 104, 109, 115, 120]
south_office = [102, 103, 110, 118]

print("North Office Claims:", north_office)
print("South Office Claims:", south_office)
print("Merged Sorted Claims:", merge_sorted_lists(north_office, south_office))
print("Empty Input Test:", merge_sorted_lists([], [201, 202]))
print("Duplicate Values Test:", merge_sorted_lists([101, 105], [101, 106]))
