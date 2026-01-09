//: [Previous](@previous)

import Foundation
var numbers = [1, 20, 3, 4,5]
for num in numbers {
    print(num)
}
let squares = numbers.map { $0 * $0 } // [1, 400, 9, 16, 25]
let evenNumbers = numbers.filter { $0 % 2 == 0 } // [20, 4]
let sum = numbers.reduce(0, +) // 33

for number in 1...5 {
    print("Number: \(number)")
}
