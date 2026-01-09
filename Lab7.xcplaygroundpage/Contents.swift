//: [Previous](@previous)

import Foundation
/*func avg(numbers: [Int]) -> Double {
    var sum = 0
    for n in numbers {
        sum += n
    }
    let average = sum / numbers.count   // Bug: integer division
    return Double(average)
}

let list = [10, 20, 30, 40, 50]
print("Average is: " + avg(numbers: list))

*/

func avg(numbers: [Int]) -> Double {
    var sum = 0
    for n in numbers {
        sum += n
    }
    let average = Double(sum) / Double(numbers.count)  // ✅ fixed
    return average
}

let list = [10, 20, 30, 40, 50]
print("Average is: \(avg(numbers: list))")   // ✅ string interpolation

/// Calculates the average of an array of integers.
/// - Parameter numbers: List of integers.
/// - Returns: Average as Double.
func calculateAverage(of numbers: [Int]) -> Double {
    let sum = numbers.reduce(0, +) // ✅ cleaner
    return Double(sum) / Double(numbers.count)
}

let scores = [10, 20, 30, 40, 50]
print("Average score: \(calculateAverage(of: scores))")
