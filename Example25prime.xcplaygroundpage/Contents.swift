//: [Previous](@previous)

import Foundation
class Person {
    var address: Address?
}
class Address {
    var city: String
    init(city: String) {
        self.city = city
    }
}
let person: Person? = Person()
let cityName = person?.address?.city
