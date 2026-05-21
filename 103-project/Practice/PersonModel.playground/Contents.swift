import UIKit


// Person Class
class Person {
    
    // Attributes
    var name: String
    var age: Int
    var job: String
    var city: String
    
    
    // Initializer
    init(name: String, age: Int, job: String, city: String) {
        self.name = name
        self.age = age
        self.job = job
        self.city = city
    }
    
    // Method
    func introduce() {
        print("Hi, my name is \(name) and I am \(age) year's old.")
    }
}

// 1. Create an object
let person = Person(name: "Jonathan", age: 27, job: "Student", city: "San Diego")

// 2. Access to the object properties -> .
print("Hello: \(person.name).")

// 3. How to update values? -> Update the age
person.age = 28
print(person.age)

// 4. How to call the method
person.introduce()


// Create a Dog class with properties for name, breed, and age, and the initializer.

class Dog {
    // Attributes
    var name: String
    var breed: String
    var age: Int
    
    //Initializer
    init(name: String, breed: String, age: Int) {
        self.name = name
        self.breed = breed
        self.age = age
    }
}
/*
let dog1 = Dog(name: "Kobe", breed: "Maltipoo", age: 5)
let dog2 = Dog(name: "Pau", breed: "Havanese", age: 2)
let dog3 = Dog(name: "Shaq", breed: "Maltipoo", age: 7)
*/

// Create am array of objects

let number: [Int] = [1, 2, 3, 4]

let dogs: [Dog] = [
    Dog(name: "Kobe", breed: "Maltipoo", age: 5),
    Dog(name: "Pau", breed: "Havanese", age: 2),
    Dog(name: "Shaq", breed: "Maltipoo", age: 7)
]

// Print Pau's age
print(dogs[1].age)


// How to travel the array - Exercise: Calculate the dogs' average age
var total: Int = 0
for dog in dogs {
    total += dog.age
}

let average = total / dogs.count
print(average)


