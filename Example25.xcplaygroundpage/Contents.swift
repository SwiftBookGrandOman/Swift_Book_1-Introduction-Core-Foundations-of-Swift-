//: [Previous](@previous)

import Foundation
// if let
let nickname: String? = "Swiftie"
if let unwrappedNickname = nickname {
    print("Nickname: \(unwrappedNickname)")
} else {
    print("No nickname available")
}
// guard let
func greet(user: String?) {
    guard let name = user else {
        print("No user provided")
        return
    }
    print("Hello, \(name)!")
}
greet(user: "Alice") //  Hello, Alice!
greet(user: nil)     //  No user provided

let input: String? = nil
let username = input ?? "Guest"
print(username)  //  "Guest"


