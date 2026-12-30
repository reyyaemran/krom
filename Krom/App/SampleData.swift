import KromRules

/// The people, amounts and dates drawn in the design. Real data replaces this file in phase 4.
enum Sample {
  struct Person {
    let name: String, firstName: String, initials: String, job: String, company: String
    let baseCents: Int, hoursThisMonth: Int, leaveLeft: Int
  }

  struct WeekDay: Identifiable {
    enum Kind { case work, today, off }
    let id: Int
    let letter: String, date: String, note: String
    let kind: Kind
    let spokenName: String
  }

  static let dara = Person(name: "Dara Kim", firstName: "Dara", initials: "DK", job: "Barista", company: "Corner Café",
                           baseCents: 312_00, hoursThisMonth: 174, leaveLeft: 10)
  static let shift = Shift(start: 8 * 60, end: 17 * 60, lunchStart: 12 * 60, lunchMinutes: 60)
  static let dateText = "Wednesday 30 December"

  static let week = [
    WeekDay(id: 0, letter: "M", date: "28", note: "8h", kind: .work, spokenName: "Monday 28, 8 hours worked"),
    WeekDay(id: 1, letter: "T", date: "29", note: "Off", kind: .off, spokenName: "Tuesday 29, off"),
    WeekDay(id: 2, letter: "W", date: "30", note: "", kind: .today, spokenName: "Wednesday 30, today"),
    WeekDay(id: 3, letter: "T", date: "31", note: "", kind: .work, spokenName: "Thursday 31, working"),
    WeekDay(id: 4, letter: "F", date: "1", note: "Off", kind: .off, spokenName: "Friday 1, off"),
    WeekDay(id: 5, letter: "S", date: "2", note: "", kind: .work, spokenName: "Saturday 2, working"),
    WeekDay(id: 6, letter: "S", date: "3", note: "", kind: .off, spokenName: "Sunday 3, off"),
  ]
}
