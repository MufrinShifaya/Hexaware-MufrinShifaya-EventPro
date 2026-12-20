
def check_duplicate_scans(scans):
    seen = set()
    duplicates = []
    tracking_lookup = {}

    for tracking_number, hub_code in scans:
        tracking_lookup.setdefault(tracking_number, []).append(hub_code)

        key = (tracking_number, hub_code)

        if key in seen:
            duplicates.append(key)
        else:
            seen.add(key)

    return tracking_lookup, duplicates


parcel_scans = [
    ("TRK1001", "HUB-A"),
    ("TRK1002", "HUB-B"),
    ("TRK1001", "HUB-A"),
    ("TRK1001", "HUB-C"),
    ("TRK1002", "HUB-B")
]

lookup, duplicates = check_duplicate_scans(parcel_scans)

print("Tracking Number Lookup:", lookup)
print("Duplicate Scans at the Same Hub:", duplicates)

empty_lookup, empty_duplicates = check_duplicate_scans([])
print("Empty Input:", empty_lookup, empty_duplicates)

normal_scans = [
    ("TRK1003", "HUB-A"),
    ("TRK1004", "HUB-B")
]

normal_lookup, normal_duplicates = check_duplicate_scans(normal_scans)
print("No Duplicate Test:", normal_duplicates)
