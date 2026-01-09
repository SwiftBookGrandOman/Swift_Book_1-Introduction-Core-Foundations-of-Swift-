//: [Previous](@previous)

import Foundation

func swapValues(_ a: inout Int, _ b: inout Int) {
    let temp = a
    a = b
    b = temp
}
var x = 10
var y = 20

swapValues(&x, &y)
print(x, y) // 20 10
