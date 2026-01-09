//: [Previous](@previous)

import Foundation

//Example 1: Basic Switch
let day = "Monday"
switch day {
case "Monday":
    print("Start of the week!")
case "Friday":
    print("Weekend is near!")
default:
    print("Just another day.")
}
//Example 2 : Multiple Values in One Case
let letter = "a"
switch letter {
case "a", "e", "i", "o", "u":
    print("It’s a vowel.")
default:
    print("It’s a consonant.")
}
let number = 2
switch number {
case 1:
    print("One")
case 2:
    print("Two")
    fallthrough
default:
    print("Other")
}
//Example 3: Using Ranges
let score = 72

switch score {
case 90...100:
    print("A grade")
case 80..<90:
    print("B grade")
case 70..<80:
    print("C grade")
default:
    print("Needs improvement")
}
