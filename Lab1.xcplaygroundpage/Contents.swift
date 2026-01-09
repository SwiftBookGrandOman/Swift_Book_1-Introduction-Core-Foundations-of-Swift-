//: [Previous](@previous)

import Foundation

// --------------------------------------------------
// Exercise 1: Variable declaration and reassignment
// --------------------------------------------------

var city = "Muscat"
print("Original city:", city)

// Reassigning the variable
city = "Salalah"
print("Updated city:", city)

// --------------------------------------------------
// Exercise 2: Constant declaration
// --------------------------------------------------

let pi = 3.14159
print("Value of pi:", pi)

// Uncommenting the next line will cause a compilation error
// pi = 3.14
//  Error: Cannot assign to value: 'pi' is a 'let' constant

// Explanation:
// Constants declared with 'let' cannot be changed once assigned.

// --------------------------------------------------
// Exercise 3: Variables of different data types
// --------------------------------------------------

let age: Int = 25
let height: Double = 1.75
let isStudent: Bool = true
let name: String = "Imen"

print("Age:", age)
print("Height:", height)
print("Is student:", isStudent)
print("Name:", name)

// --------------------------------------------------
// Exercise 4: Type inference
// --------------------------------------------------

let inferredInt = 10
let inferredDouble = 3.5
let inferredBool = false
let inferredString = "Swift is fun!"

// Swift automatically infers the types:
print(type(of: inferredInt))     // Int
print(type(of: inferredDouble))  // Double
print(type(of: inferredBool))    // Bool
print(type(of: inferredString))  // String

// --------------------------------------------------
// Exercise 5: String interpolation
// --------------------------------------------------

let personName = "Ahmed"
let personAge = 22
let personCity = "Muscat"

print("My name is \(personName), I am \(personAge) years old, and I live in \(personCity).")

// --------------------------------------------------
// Exercise 6: Using dump() with an array
// --------------------------------------------------

let favoriteNumbers = [7, 14, 21]
dump(favoriteNumbers)

// dump() prints detailed information about the structure
