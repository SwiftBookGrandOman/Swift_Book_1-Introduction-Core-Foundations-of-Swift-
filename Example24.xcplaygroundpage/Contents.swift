//: [Previous](@previous)

import Foundation
let number: Int? = 42
print(number!)  // ✅ prints 42

// empty value
let emptyValue: Int? = nil
print(emptyValue!)  // ❌ Runtime error: unexpectedly found nil
