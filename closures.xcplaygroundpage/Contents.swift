//: [Previous](@previous)

import Foundation

let add = { (a: Int, b: Int) -> Int in
    return a + b
}
print(add(3, 5)) // 8
let numbers = [1, 2, 3, 4, 5]
let doubled = numbers.map { number in
    number * 2
}
print(doubled) // [2, 4, 6, 8, 10]
