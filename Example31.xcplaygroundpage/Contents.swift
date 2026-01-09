//: [Previous](@previous)

import Foundation
// error
//let pi = 3.14
//pi = 3.15  // ❌ Error: Cannot assign to 'pi' because it is a 'let' constant
// solution
var pi = 3.14
pi = 3.15  // ✅ Works fine

// Type safety Error
//let x: Int = "Hello" // ❌ Error: Cannot assign a String to an Int
// Solution
let x: String = "Hello"  // ✅
let y: Int = 42          // ✅

let numberString = "123"
if let number = Int(numberString) {
    print(number) // 123
}

// Forgetting to initialize variables
//var name: String
//print(name)  // ❌ Error: Variable 'name' used before being initialized
// Solution
var name: String = "Imen" // ✅ Initialized
print(name)
/// Calculates the area of a rectangle.
/// - Parameters:
///   - width: The width of the rectangle.
///   - height: The height of the rectangle.
/// - Returns: The computed area.
func rectangleArea(width: Double, height: Double) -> Double {
    return width * height
}
//rectangleArea(width: <#T##Double#>, height: <#T##Double#>)
