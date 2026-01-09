//: [Previous](@previous)

import Foundation

func greetUser(to name: String) {
    print("Welcome, \(name)!")
}
greetUser(to: "Imen Ben Hafaiedh")

// default values for parameters.
func multiply(_ x: Int, by y: Int = 2) -> Int {
    return x * y
}

print(multiply(5))      // ✅ 10 (default multiplier = 2)
print(multiply(5, by: 3)) // ✅ 15

// variadic parameter
func average(_ numbers: Double...) -> Double {
    let total = numbers.reduce(0, +)
    return total / Double(numbers.count)
}
print(average(2, 4, 6, 8)) // ✅ 5.0
