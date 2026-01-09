//: [Previous](@previous)

import Foundation

let name = "Imen"
print("User name is \(name)")
debugPrint("User name is \(name)")
// ***** if let
var age: Int? = 25
print(age)   // Prints: Optional(25), not just 25
if let unwrappedAge = age {
    print(unwrappedAge) // 25
}
//***** guard let
func printAge(_ age: Int?) {
    guard let realAge = age else {
        print("No age provided")
        return
    }
    print(realAge)
}
//******* Nil-coalescing operator
print(age ?? 0)  // Prints 25 if not nil, otherwise 0
