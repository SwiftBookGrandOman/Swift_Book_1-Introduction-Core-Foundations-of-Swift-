import Foundation
print("Enter a score between 0 and 100:")

if let input = readLine() {
    guard let score = Int(input), score >= 0 && score <= 100 else {
        print("❌ Invalid input. Please enter a number between 0 and 100.")
        exit(0) // Exit program if invalid
    }
    print("✅ You entered: \(score)")
}
let score = 85
var grade = ""

if score >= 90 {
    grade = "A"
    print("🌟 Excellent work!")
} else if score >= 80 {
    grade = "B"
    print("👍 Great job!")
} else if score >= 70 {
    grade = "C"
    print("🙂 Good effort.")
} else if score >= 60 {
    grade = "D"
    print("⚠️ Needs improvement.")
} else {
    grade = "F"
    print("❌ Failed. Study harder next time.")
}
print("Your grade is: \(grade)")
switch score {
case 90...100:
    grade = "A"
    print("🌟 Excellent work!")
case 80..<90:
    grade = "B"
    print("👍 Great job!")
case 70..<80:
    grade = "C"
    print("🙂 Good effort.")
case 60..<70:
    grade = "D"
    print("⚠️ Needs improvement.")
default:
    grade = "F"
    print("❌ Failed. Study harder next time.")
}
while true {
    print("\nEnter a score between 0 and 100 (or 'q' to quit):")
    
    if let input = readLine(), input.lowercased() != "q" {
        guard let score = Int(input), score >= 0 && score <= 100 else {
            print("❌ Invalid input. Try again.")
            continue
        }
        
        // Use switch for grading
        switch score {
        case 90...100: print("Grade: A 🌟 Excellent work!")
        case 80..<90:  print("Grade: B 👍 Great job!")
        case 70..<80:  print("Grade: C 🙂 Good effort.")
        case 60..<70:  print("Grade: D ⚠️ Needs improvement.")
        default:       print("Grade: F ❌ Failed. Study harder.")
        }
    } else {
        print("👋 Exiting Grade Calculator.")
        break
    }
}
10
10

