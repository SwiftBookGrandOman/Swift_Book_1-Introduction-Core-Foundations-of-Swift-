//: [Previous](@previous)

import Foundation
var students: [[String: Any]] = [
    ["name": "Imen", "email": "imen@example.com", "grades": [15, 18, 12]],
    ["name": "Ali", "email": "ali@example.com", "grades": [10, 14, 16]],
    ["name": "Ahmad", "email": "ahmad@example", "grades": [19, 20, 18]] // invalid email
]
func isValidEmail(_ email: String) -> Bool {
    return email.contains("@") && email.contains(".")
}
func isValidName(_ name: String) -> Bool {
    return !name.isEmpty && name.count >= 3
}
func addStudent(name: String, email: String, grades: [Int]) {
    if isValidName(name) && isValidEmail(email) {
        let student: [String: Any] = ["name": name, "email": email, "grades": grades]
        students.append(student)
        print("✅ Student \(name) added successfully.")
    } else {
        print("❌ Invalid student information.")
    }
}
addStudent(name: "Said", email: "said@school.com", grades: [17, 18, 19])
//step 4
func searchStudent(byName name: String) {
    let result = students.filter {
        ($0["name"] as? String)?.lowercased() == name.lowercased()
    }
    print(result.isEmpty ? "No student found." : "\(result)")
}

func filterByAverage(minAverage: Double) {
    let result = students.filter {
        if let grades = $0["grades"] as? [Int] {
            let avg = Double(grades.reduce(0, +)) / Double(grades.count)
            return avg >= minAverage
        }
        return false
    }
    print("🎯 Students with average >= \(minAverage): \(result)")
}
// step 5
let allEmails = students.compactMap { $0["email"] as? String }
print("📧 All emails: \(allEmails)")

let averages = students.map { student -> Double in
    let grades = student["grades"] as! [Int]
    return Double(grades.reduce(0, +)) / Double(grades.count)
}
let highestAverage = averages.max() ?? 0
print("🏆 Highest Average: \(highestAverage)")

let totalNameCharacters = students.reduce(0) { partial, student in
    partial + (student["name"] as! String).count
}
print("🔡 Total characters in all names: \(totalNameCharacters)")
// Step 6
for student in students {
    if let name = student["name"] as? String,
       let email = student["email"] as? String,
       let grades = student["grades"] as? [Int] {
        let average = Double(grades.reduce(0, +)) / Double(grades.count)
        print("""
        --------------------
        Name: \(name)
        Email: \(email)
        Grades: \(grades)
        Average: \(average)
        --------------------
        """)
    }
}
