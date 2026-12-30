import XCTest
@testable import KromRules

/// Each check here is one of the assertions in krom.py, with the same numbers.
final class PayTests: XCTestCase {
  let rules = PayRules()
  let day = Shift(start: 8 * 60, end: 17 * 60, lunchStart: 12 * 60, lunchMinutes: 60)

  /// Base pay in dollars, overtime hours, late minutes, days away, times late. 1 to 28 December, 24 working days.
  let staff: [String: (base: Int, overtime: Int, late: Int, away: Int, timesLate: Int)] = [
    "SP": (364, 6, 0, 0, 0), "VT": (338, 4, 0, 0, 0), "RP": (312, 4, 12, 1, 1), "KO": (286, 2, 15, 1, 1),
    "LC": (286, 0, 0, 1, 0), "MS": (286, 0, 55, 1, 3), "SN": (338, 0, 0, 2, 0), "DK": (312, 6, 17, 3, 1),
  ]

  func paid(_ checkIn: Int, _ checkOut: Int, approved: Int = 0) -> Int {
    rules.paidMinutes(checkIn: checkIn, checkOut: checkOut, shift: day, approvedOvertime: approved)
  }

  func testPaidMinutes() {
    XCTAssertEqual(paid(7 * 60 + 52, 17 * 60 + 4), 480, "early minutes do not count")
    XCTAssertEqual(paid(8 * 60 + 17, 17 * 60 + 4), 463, "past the grace, all late time comes off")
    XCTAssertEqual(paid(8 * 60 + 8, 17 * 60), 480, "inside the grace, nothing comes off")
    XCTAssertEqual(paid(7 * 60 + 56, 19 * 60 + 2, approved: 120), 600, "approved overtime counts")
    XCTAssertEqual(paid(480, 1140), 480, "overtime without a yes does not count")
    XCTAssertEqual(paid(7 * 60 + 52, 15 * 60 + 20), 6 * 60 + 20, "left early")
  }

  func testGraceEdge() {
    XCTAssertEqual(paid(8 * 60 + 10, 17 * 60), 480)
    XCTAssertEqual(paid(8 * 60 + 11, 17 * 60), 469)
  }

  func testDaraDecember() {
    let slip = rules.payslip(baseCents: 312_00, overtimeMinutes: 6 * 60, lateMinutes: 17)
    XCTAssertEqual(slip.overtimeCents, 13_50)
    XCTAssertEqual(slip.lateCents, 43)
    XCTAssertEqual(slip.totalCents, 345_07)
    XCTAssertEqual(dollars(slip.totalCents), "$345.07")
  }

  func testTeamTotals() {
    XCTAssertEqual(staff.values.map { $0.overtime }.reduce(0, +), 22)
    XCTAssertEqual(staff.values.map { $0.away }.reduce(0, +), 9)
    XCTAssertEqual(staff.values.map { $0.timesLate }.reduce(0, +), 6)
    XCTAssertEqual(staff.values.map { (24 - $0.away) * 8 + $0.overtime }.reduce(0, +), 1486)
  }

  /// Every person's total, worked out by krom.py.
  func testEveryPayslip() {
    let expected = ["SP": 399_75, "VT": 367_75, "RP": 340_70, "KO": 309_79, "LC": 306_00, "MS": 304_74, "SN": 358_00, "DK": 345_07]
    for (who, s) in staff {
      let slip = rules.payslip(baseCents: s.base * 100, overtimeMinutes: s.overtime * 60, lateMinutes: s.late)
      XCTAssertEqual(slip.totalCents, expected[who], who)
    }
  }

  /// Dara's December: 21 days worked, 173 h 43 min paid, shown as 174 hours.
  func testDaraMonth() {
    let sick: Set = [9], leave: Set = [18, 19], holiday: Set = [29], late: Set = [14], overtime: Set = [11, 12, 22]
    // 6 December 2026 is a Sunday, so every Sunday in the month divides by 7 with 6 left over.
    let worked = (1...28).filter { $0 % 7 != 6 && !sick.contains($0) && !leave.contains($0) && !holiday.contains($0) }
    let minutes = worked.map { d -> Int in
      let extra = overtime.contains(d) ? 120 : 0
      return paid(late.contains(d) ? 8 * 60 + 17 : 7 * 60 + 52, 17 * 60 + 3 + extra, approved: extra)
    }.reduce(0, +)
    XCTAssertEqual(worked.count, 21)
    XCTAssertEqual(minutes, 173 * 60 + 43)
    XCTAssertEqual(roundedDivide(minutes, by: 60), 174)
  }

  func testLeave() {
    XCTAssertEqual(18 - 6 - 2, 10)
    XCTAssertEqual(rules.leavePayoutCents(baseCents: 312_00, days: 12), 144_00)
  }

  func testRoundingAndDollars() {
    XCTAssertEqual(roundedDivide(1, by: 2), 1)
    XCTAssertEqual(roundedDivide(49, by: 100), 0)
    XCTAssertEqual(dollars(5), "$0.05")
    XCTAssertEqual(dollars(128_650), "$1,286.50")
    XCTAssertEqual(dollars(123_456_789), "$1,234,567.89")
  }
}

final class PlanTests: XCTestCase {
  func testPlanForStaffCount() {
    XCTAssertEqual([1, 4, 5, 20, 21, 50].map { Plan.needed(forStaff: $0)?.rawValue },
                   ["Free", "Free", "Pro 20", "Pro 20", "Pro 50", "Pro 50"])
    XCTAssertNil(Plan.needed(forStaff: 51))
  }

  func testYearlySaving() {
    XCTAssertEqual(Plan.pro20.yearlySavingPercent, 16)
    XCTAssertEqual(Plan.pro50.yearlySavingPercent, 16)
    XCTAssertEqual(Plan.free.yearlySavingPercent, 0)
  }
}
