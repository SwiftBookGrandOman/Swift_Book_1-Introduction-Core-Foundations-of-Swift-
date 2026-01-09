//: [Previous](@previous)

import Foundation

// Temperature conversions
func celsiusToFahrenheit(_ celsius: Double) -> Double {
    return (celsius * 9/5) + 32
}
func fahrenheitToCelsius(_ fahrenheit: Double) -> Double {
    return (fahrenheit - 32) * 5/9
}

// Length conversions
func metersToKilometers(_ meters: Double) -> Double {
    return meters / 1000
}
func kilometersToMeters(_ km: Double) -> Double {
    return km * 1000
}

// Weight conversions
func kilogramsToPounds(_ kg: Double) -> Double {
    return kg * 2.20462
}
func poundsToKilograms(_ pounds: Double) -> Double {
    return pounds / 2.20462
}

// ---- Program Menu ----
print("Choose conversion: 1) Temperature 2) Length 3) Weight")

if let choice = readLine() {
    switch choice {
    case "1":
        print("Enter Celsius value:")
        if let input = readLine(), let celsius = Double(input) {
            print("Fahrenheit: \(celsiusToFahrenheit(celsius))")
        } else {
            print("Invalid input")
        }
    case "2":
        print("Enter meters value:")
        if let input = readLine(), let meters = Double(input) {
            print("Kilometers: \(metersToKilometers(meters))")
        } else {
            print("Invalid input")
        }
    case "3":
        print("Enter kilograms value:")
        if let input = readLine(), let kg = Double(input) {
            print("Pounds: \(kilogramsToPounds(kg))")
        } else {
            print("Invalid input")
        }
    default:
        print("Invalid choice")
    }
}
