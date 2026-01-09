//: [Previous](@previous)

import Foundation
let word = "Imen"
let firstChar = word[word.startIndex]
print(firstChar)   // I
//
let secondIndex = word.index(word.startIndex, offsetBy: 1)
let secondChar = word[secondIndex]
print(secondChar)  // m
//all characters in a string
for character in word {
    print(character)
}
//
let greeting = "Hello, Grand Applied Sciences !"
let start = greeting.startIndex
let end = greeting.index(start, offsetBy: 5)
let hello = greeting[start..<end]
print(hello)  // Hello
