
import re

def is_palindrome_route(route):
    hub_codes = re.findall(r"HUB-[A-Z0-9]+", route.upper())

    if len(hub_codes) == 0:
        return False

    left = 0
    right = len(hub_codes) - 1

    while left < right:
        if hub_codes[left] != hub_codes[right]:
            return False

        left += 1
        right -= 1

    return True


route_one = "hub-A -> hub-B -> HUB-a"
route_two = "HUB-A -> HUB-C -> HUB-B"
route_three = ""

print("Route 1:", route_one)
print("Is Palindrome:", is_palindrome_route(route_one))

print("\nRoute 2:", route_two)
print("Is Palindrome:", is_palindrome_route(route_two))

print("\nEmpty Route:", is_palindrome_route(route_three))
