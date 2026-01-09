//: [Previous](@previous)

import Foundation

//****** Returning Two Values ******
func getUserInfo() -> (String, Int) {
    return ("Imen", 43)
}
let result = getUserInfo()
print(result.0) // Imen
print(result.1) // 43

//********* Naming Tuple Elements ******
func getUserInfoV2() -> (name: String, age: Int) {
    return ("Ahmad", 30)
}
let user = getUserInfoV2()
print(user.name) // Ahmad
print(user.age)  // 30

//****** Ignoring Values *************
let (username, _) = getUserInfoV2()
print(username) // Ahmad
