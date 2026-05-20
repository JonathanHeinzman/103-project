import UIKit

// CREATE

var fruitsArray: [String] = ["Banana", "Apple", "Orange"]
var fruitsSet: Set<String> = ["Banana", "Apple", "Orange"]
var fruitsDictionary: [String: String] = [
    "Banana": "Yellow",
    "Apple": "Red",
    "Orange": "Orange"
]

print("Original Array: \(fruitsArray)")
print("Original Set: \(fruitsSet)")
print("Original Dictionary: \(fruitsDictionary)")

// ADD ELEMENTS

// Array -> append
fruitsArray.append("Mango")

// Set -> insert
fruitsSet.insert("Mango")

// Dictionary -> assign new key-value
fruitsDictionary["Mango"] = "Green"

print("\n---- ADD ----")
print("Array: \(fruitsArray)")
print("Set: \(fruitsSet)")
print("Dictionary: \(fruitsDictionary)")

// REMOVE ELEMENTS
// Array -> remove by position
fruitsArray.remove(at: 0)

// Set -> remove by element name
fruitsSet.remove("Banana")

// Dictionary -> remove by key
fruitsDictionary.removeValue(forKey: "Banana")

print("\n---- REMOVE ----")
print("Array: \(fruitsArray)")
print("Set: \(fruitsSet)")
print("Dictionary: \(fruitsDictionary)")


// SEARCH ELEMENT
print("\n---- SEARCH ----")

// Array -> contains
print("Is Apple in array? \(fruitsArray.contains("Apple"))")

// Set -> contains
print("Is Apple in set? \(fruitsSet.contains("Apple"))")

// Dictionary -> contains
print("Is Apple in dictionary? \(fruitsDictionary.keys.contains("Apple"))") // to search for a value replace keys with values


// ITERATE/LOOP
print("\n---- LOOP ----")

print("\nArray Values")
for fruit in fruitsArray {
    print(fruit)
}

print("\nSet Values")
for fruit in fruitsSet {
    print(fruit)
}

print("\nDictionary Values")
for (key, value) in fruitsDictionary {
    print("\(key), \(value)")
}

// SORTING
print("\n---- SORT ----")
print("Sorted Array: \(fruitsArray.sorted())")
print("Sorted Set: \(fruitsSet.sorted())")

let sortedByKey = fruitsDictionary.sorted { $0.key < $1.key }
print("Sorted Dictionary by key: \(sortedByKey)")

