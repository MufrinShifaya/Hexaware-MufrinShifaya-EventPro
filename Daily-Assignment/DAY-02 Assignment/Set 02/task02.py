def normalize_claim(policy_number, incident_date):
    policy = "".join(policy_number.lower().split())
    date = "".join(incident_date.strip().split())
    return policy, date

def find_duplicates(claims):
    seen = {}
    duplicates = []
    for claim_id, policy, incident_date in claims:
        key = normalize_claim(policy, incident_date)
        if key in seen:
            duplicates.append((claim_id, seen[key]))
        else:
            seen[key] = claim_id
    return duplicates

claims = [
    ("C101", "POLICY 77A", "2026-10-01"),
    ("C102", "policy77a", "2026-10-01"),
    ("C103", "POLICY 88B", "2026-10-02"),
    ("C104", " POLICY 88B ", "2026-10-02")
]

print("Claims:", claims)
print("Duplicate Claims (new ID, original ID):", find_duplicates(claims))
print("Collision handling: keys are compared fully; different keys sharing a bucket remain separate.")
