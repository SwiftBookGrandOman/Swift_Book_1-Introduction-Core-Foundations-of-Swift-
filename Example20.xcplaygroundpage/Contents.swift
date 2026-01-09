//: [Previous](@previous)
import Foundation
var fruits: Set<String> = ["Apple", "Banana", "Orange", "Apple"]
print(fruits)  // {"Banana", "Orange", "Apple"} – duplicates removed
print(fruits.contains("Apple")) // true
