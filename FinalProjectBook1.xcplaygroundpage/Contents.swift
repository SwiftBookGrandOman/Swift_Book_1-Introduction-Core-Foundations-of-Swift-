

// Transaction = [String: Any]
// Keys: id:Int, type:String ("income"/"expense"), amount:Double,
//       category:String, date:Date, note:String (optional)
import Foundation

var transactions: [[String: Any]] = []
var nextID = 1

let df: DateFormatter = {
    let f = DateFormatter()
    f.dateFormat = "yyyy-MM-dd"
    f.locale = Locale(identifier: "en_US_POSIX")
    return f
}()

func prompt(_ text: String) -> String {
    print(text, terminator: " ")
    return readLine() ?? ""
}

func promptDouble(_ text: String) -> Double? {
    let s = prompt(text)
    return Double(s)
}

func promptDate(_ text: String) -> Date? {
    let s = prompt(text + " (yyyy-MM-dd)")
    return df.date(from: s)
}

func printLine(_ char: Character = "-", count: Int = 40) {
    print(String(repeating: char, count: count))
}

func money(_ value: Double) -> String {
    String(format: "%.2f", value)
}
// Step 3
func addTransaction() {
    printLine("=")
    print("Add Transaction")
    printLine("=")

    // Type validation
    let rawType = prompt("Type? (income/expense):").lowercased()
    guard rawType == "income" || rawType == "expense" else {
        print("❌ Invalid type. Please enter 'income' or 'expense'.")
        return
    }

    // Amount validation
    guard let amount = promptDouble("Amount? (e.g., 1250.50):"), amount >= 0 else {
        print("❌ Invalid amount.")
        return
    }

    // Category
    let category = prompt("Category? (e.g., Salary, Food, Rent):")
    guard !category.trimmingCharacters(in: .whitespaces).isEmpty else {
        print("❌ Category required.")
        return
    }

    // Date validation
    guard let date = promptDate("Date?") else {
        print("❌ Invalid date format. Use yyyy-MM-dd.")
        return
    }

    // Note (optional)
    let note = prompt("Note (optional):")

    let tx: [String: Any] = [
        "id": nextID,
        "type": rawType,
        "amount": amount,
        "category": category,
        "date": date,
        "note": note
    ]
    transactions.append(tx)
    nextID += 1
    print("✅ Transaction added.")
}

// Step 4
func listTransactions() {
printLine("=")
print("All Transactions (newest first)")
printLine("=")

let sorted = transactions.sorted { (a, b) -> Bool in
    guard let da = a["date"] as? Date, let db = b["date"] as? Date else { return false }
    return da > db
}

if sorted.isEmpty {
    print("(No transactions yet)")
    return
}

for t in sorted {
    guard
        let id = t["id"] as? Int,
        let type = t["type"] as? String,
        let amount = t["amount"] as? Double,
        let category = t["category"] as? String,
        let date = t["date"] as? Date
    else { continue }

    let note = (t["note"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? "-"
    print("[#\(id)] \(df.string(from: date)) | \(type.uppercased()) | \(category) | \(money(amount)) | \(note)")
}
}
// Step 6

func summaryTotals() {
    let totalIncome = transactions
        .filter { ($0["type"] as? String) == "income" }
        .reduce(0.0) { $0 + (($1["amount"] as? Double) ?? 0) }

    let totalExpense = transactions
        .filter { ($0["type"] as? String) == "expense" }
        .reduce(0.0) { $0 + (($1["amount"] as? Double) ?? 0) }

    let balance = totalIncome - totalExpense

    printLine("=")
    print("Summary (Totals)")
    printLine("=")
    print("Income : \(money(totalIncome))")
    print("Expense: \(money(totalExpense))")
    print("Balance: \(money(balance))")
}
// Step 7
func summaryByCategory() {
    var buckets: [String: (count: Int, sum: Double)] = [:]

    for t in transactions {
        guard let category = t["category"] as? String,
              let amount = t["amount"] as? Double,
              let type = t["type"] as? String else { continue }

        // Expense as negative to see net by category (optional approach)
        let signed = (type == "expense") ? -amount : amount
        let current = buckets[category] ?? (0, 0.0)
        buckets[category] = (current.count + 1, current.sum + signed)
    }

    printLine("=")
    print("Summary by Category (net, income positive / expense negative)")
    printLine("=")

    if buckets.isEmpty { print("(No data)"); return }

    // Sorted by absolute value descending
    let sorted = buckets.sorted { abs($0.value.sum) > abs($1.value.sum) }
    for (cat, agg) in sorted {
        print("\(cat): count=\(agg.count), net=\(money(agg.sum))")
    }
}
// step 7
func monthKey(from date: Date) -> String {
    let comps = Calendar.current.dateComponents([.year, .month], from: date)
    let y = comps.year ?? 0
    let m = comps.month ?? 0
    return String(format: "%04d-%02d", y, m)
}

func summaryByMonth() {
    var buckets: [String: (income: Double, expense: Double)] = [:]

    for t in transactions {
        guard let date = t["date"] as? Date,
              let amount = t["amount"] as? Double,
              let type = t["type"] as? String else { continue }

        let key = monthKey(from: date)
        var agg = buckets[key] ?? (0, 0)
        if type == "income" { agg.income += amount } else { agg.expense += amount }
        buckets[key] = agg
    }

    printLine("=")
    print("Summary by Month")
    printLine("=")

    if buckets.isEmpty { print("(No data)"); return }

    for key in buckets.keys.sorted().reversed() {
        let agg = buckets[key]!
        let balance = agg.income - agg.expense
        print("\(key) | income: \(money(agg.income)) | expense: \(money(agg.expense)) | balance: \(money(balance))")
    }
}
// Step 8
func searchByCategory() {
    let term = prompt("Category to search:")
    let results = transactions.filter { ($0["category"] as? String)?.localizedCaseInsensitiveContains(term) == true }
    if results.isEmpty { print("No matches."); return }
    printLine(); print("Matches for '\(term)'"); printLine()
    for t in results {
        guard let id = t["id"] as? Int,
              let type = t["type"] as? String,
              let amount = t["amount"] as? Double,
              let category = t["category"] as? String,
              let date = t["date"] as? Date else { continue }
        print("[#\(id)] \(df.string(from: date)) | \(type) | \(category) | \(money(amount))")
    }
}

func searchByDateRange() {
    print("Enter start date:")
    guard let start = promptDate("Start") else { print("Invalid start."); return }
    print("Enter end date:")
    guard let end = promptDate("End") else { print("Invalid end."); return }

    let results = transactions.filter {
        guard let d = $0["date"] as? Date else { return false }
        return (start ... end).contains(d)
    }

    if results.isEmpty { print("No matches."); return }
    printLine(); print("Matches \(df.string(from: start)) .. \(df.string(from: end))"); printLine()
    for t in results {
        guard let id = t["id"] as? Int,
              let type = t["type"] as? String,
              let amount = t["amount"] as? Double,
              let category = t["category"] as? String,
              let date = t["date"] as? Date else { continue }
        print("[#\(id)] \(df.string(from: date)) | \(type) | \(category) | \(money(amount))")
    }
}
// Step 9
func seedDemo() {
    let samples: [[String: Any]] = [
        ["type":"income","amount":2500.0,"category":"Salary","date":df.date(from:"2025-07-01")!,"note":"July"],
        ["type":"expense","amount":600.0,"category":"Rent","date":df.date(from:"2025-07-02")!,"note":""],
        ["type":"expense","amount":180.5,"category":"Groceries","date":df.date(from:"2025-07-05")!,"note":"Market"],
        ["type":"income","amount":200.0,"category":"Freelance","date":df.date(from:"2025-07-10")!,"note":"Logo"],
        ["type":"expense","amount":60.0,"category":"Transport","date":df.date(from:"2025-07-11")!,"note":"Bus card"],
        ["type":"expense","amount":90.0,"category":"Utilities","date":df.date(from:"2025-08-01")!,"note":"Electricity"]
    ]
    for var s in samples {
        s["id"] = nextID; nextID += 1
        transactions.append(s)
    }
}
// Step 10

func menu() {
    while true {
        printLine("=")
        print("""
        Personal Finance Tracker
        1) Add transaction
        2) List transactions
        3) Summary (totals)
        4) Summary by category
        5) Summary by month
        6) Search by category
        7) Search by date range
        9) Seed demo data
        0) Exit
        """)
        printLine("=")
        let choice = prompt("Choose an option:")
        switch choice {
        case "1": addTransaction()
        case "2": listTransactions()
        case "3": summaryTotals()
        case "4": summaryByCategory()
        case "5": summaryByMonth()
        case "6": searchByCategory()
        case "7": searchByDateRange()
        case "9": seedDemo()
        case "0": print("👋 Bye!"); return
        default: print("Invalid choice.")
        }
    }
}

// Start
menu()

