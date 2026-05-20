import UIKit

print("""
--- ARRAY ---
1. Ordered collection
2. Each Item has a position/index
3. Supports duplicated items \n
""")

// Define an array
var gradesArray: [Int] = [100, 89, 79, 69]

// Print the array
print("This is an Array: \(gradesArray).")


print("""
--- SET ---
1. Unordered collection
2. Items don't have index or position
3. Does NOT allow duplicates \n
""")

// Define a set
var gradesSet: Set<Int> = [100, 89, 79, 69]

// Print the set
print("This is a Set: \(gradesSet).")


print("""
--- DICTIONARY ---
1. Unordered 
2. Key must be unique, but values can be duplicated
3. Key-Value pairs \n
""")

// Define a dictionary
var gradesDictionary: [String: Int] = [
    "Math": 100,
    "English": 89,
    "Science": 79,
    "History": 69
]

print("This is a Dictionary: \(gradesDictionary).")


