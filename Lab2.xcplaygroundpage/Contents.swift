//: [Previous](@previous)

import Foundation

// 1. Arithmetic operations
var num1 = 12
var num2 = 5

print("Arithmetic Operations:")
print("\(num1) + \(num2) = \(num1 + num2)")
print("\(num1) - \(num2) = \(num1 - num2)")
print("\(num1) * \(num2) = \(num1 * num2)")
print("\(num1) / \(num2) = \(num1 / num2)")   // Integer division
print("\(num1) % \(num2) = \(num1 % num2)")   // Remainder
print("----------------------------------")

// 2. Comparison operators
print("Comparison Operators:")
print("\(num1) == \(num2) → \(num1 == num2)")
print("\(num1) != \(num2) → \(num1 != num2)")
print("\(num1) > \(num2) → \(num1 > num2)")
print("\(num1) < \(num2) → \(num1 < num2)")
print("\(num1) >= \(num2) → \(num1 >= num2)")
print("\(num1) <= \(num2) → \(num1 <= num2)")
print("----------------------------------")

// 3. Logical operators
let isRaining = true
let haveUmbrella = false

print("Logical Operators:")
let canGoOutside = !isRaining || haveUmbrella
print("Is it raining? \(isRaining)")
print("Do I have an umbrella? \(haveUmbrella)")
print("Can I go outside? \(canGoOutside)")
print("----------------------------------")

// 4. Compound expression (arithmetic + comparison)
let result = (num1 + num2 * 2) > (num1 - num2)
print("Compound Expression: (num1 + num2 * 2) > (num1 - num2) → \(result)")
print("----------------------------------")

// 5. Operator precedence
let a = 10
let b = 5
let c = 2

let withoutParentheses = a + b * c        // Multiplication first
let withParentheses = (a + b) * c         // Addition first
print("Operator Precedence:")
print("Without parentheses: \(a) + \(b) * \(c) = \(withoutParentheses)")
print("With parentheses: (\(a) + \(b)) * \(c) = \(withParentheses)")



