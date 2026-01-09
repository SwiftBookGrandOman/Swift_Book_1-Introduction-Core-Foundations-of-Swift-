//: [Previous](@previous)

import Foundation

//Example 1 : break (Stops the loop immediately)
for number in 1...10 {
    if number == 5 {
        print("Found 5, stopping loop.")
        break
    }
    print(number)
}
//Example 2: continue (Skips the current iteration and continues)
for number in 1...5 {
    if number == 3 {
        continue
    }
    print(number)
}
