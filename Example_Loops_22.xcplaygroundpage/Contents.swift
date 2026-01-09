//: [Previous](@previous)

import Foundation
//Example 1 : for-i
for number in 1...5 {
    print("Number: \(number)")
}
//Example 2: Looping Over an Array
let fruits = ["Apple", "Banana", "Cherry"]
for fruit in fruits {
    print("I like \(fruit)")
}
//Example 3: while
var count = 3
while count > 0 {
    print("Countdown: \(count)")
    count -= 1
}
//Example 4: repeat-while
var number = 0

repeat {
    print("Number is \(number)")
    number += 1
} while number < 3
