//: [Previous](@previous)

import Foundation

// Guard in a Function
func greet(_ name: String?) {
    guard let userName = name else {
        print("No name provided.")
        return
    }
    print("Hello, \(userName)!")
}
greet("Imen")   // Hello, Imen!
greet(nil)       // No name provided.

