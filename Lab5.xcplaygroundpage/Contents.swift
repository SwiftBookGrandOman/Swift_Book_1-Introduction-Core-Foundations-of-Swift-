//: [Previous](@previous)

import Foundation
print("Enter your name:")
let nameInput = readLine()

print("Enter your age:")
let ageInput = readLine()

// Handle name safely
let name = nameInput?.isEmpty == false ? nameInput! : "Guest"

// Handle age safely
let age = Int(ageInput ?? "")

// Safely display greeting
if let unwrappedAge = age {
    print(" Welcome, \(name)! Your age is \(unwrappedAge).")
} else {
    print(" Welcome, \(name)! (No valid age provided).")
}

// Store profile with fallback
let safeAge = age ?? 0
print(" Stored profile -> Name: \(name), Age: \(safeAge)")
