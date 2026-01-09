//: [Previous](@previous)

import Foundation
let value = 100 / 10 * 2
//left-to-right
var a:Int
var b:Int
a = 5
b = a
// right-to-left
print(value)
print(a,b)
// Range operators
let fruits = ["Apple", "Banana", "Cherry", "Date"]

// Print the first three fruits using a half-open range
for i in 0..<3 {
    print(fruits[i])
}
// The Ternary Conditional Operator (? :)
let c = 10
let d = 20
let maxValue = c > d ? c : d
print(maxValue)
