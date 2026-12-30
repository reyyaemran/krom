import XCTest
@testable import KromRules

final class ShiftDayTests: XCTestCase {
  let shift = Shift(start: 8 * 60, end: 17 * 60, lunchStart: 12 * 60, lunchMinutes: 60)
  func at(_ h: Int, _ m: Int) -> Int { h * 60 + m }

  /// The two moments drawn in the design: 7:52 before check in, and 15:20 on shift.
  func testMatchesTheDesign() {
    var day = ShiftDay(shift: shift)
    XCTAssertEqual(day.note(at: at(7, 52)), "8 min early")
    XCTAssertEqual(day.litMarks(at: at(7, 52)), 0)
    day.checkIn(at: at(7, 52))
    XCTAssertEqual(clockTime(day.countsFrom), "8:00")
    XCTAssertEqual(duration(day.workedMinutes(at: at(7, 52))), "0h 00m")
    XCTAssertEqual(day.litMarks(at: at(7, 52)), 1)
    XCTAssertEqual(duration(day.workedMinutes(at: at(15, 20))), "6h 20m")
    XCTAssertEqual(day.litMarks(at: at(15, 20)), 48)
    XCTAssertEqual(duration(shift.end - at(15, 20), short: true), "1h 40m")
  }

  func testLiveTimeAgreesWithPaidTime() {
    for checkIn in stride(from: at(7, 30), through: at(9, 0), by: 7) {
      for checkOut in stride(from: at(13, 0), through: at(18, 0), by: 13) {
        var day = ShiftDay(shift: shift)
        day.checkIn(at: checkIn)
        XCTAssertEqual(day.workedMinutes(at: checkOut),
                       PayRules().paidMinutes(checkIn: checkIn, checkOut: checkOut, shift: shift))
      }
    }
  }

  func testLunchDoesNotCount() {
    var day = ShiftDay(shift: shift)
    day.checkIn(at: at(8, 0))
    XCTAssertEqual(day.workedMinutes(at: at(12, 0)), 240)
    XCTAssertEqual(day.workedMinutes(at: at(12, 30)), 240)
    XCTAssertEqual(day.workedMinutes(at: at(13, 30)), 270)
  }

  func testLeavingEarlyAsksFirst() {
    var day = ShiftDay(shift: shift)
    day.checkIn(at: at(7, 52))
    day.checkOut(at: at(15, 20))
    XCTAssertEqual(day.phase, .askingToLeave)
    day.backToWork()
    XCTAssertEqual(day.phase, .working)
    day.checkOut(at: at(15, 20))
    day.leaveEarly(at: at(15, 21))
    XCTAssertEqual(day.phase, .finished)
    XCTAssertEqual(day.checkedOutAt, at(15, 21))
    XCTAssertEqual(day.workedMinutes(at: at(16, 0)), 381, "time stops at check out")
    day.undoCheckOut()
    XCTAssertEqual(day.phase, .working)
    XCTAssertNil(day.checkedOutAt)
  }

  func testCheckOutAtTheEndDoesNotAsk() {
    var day = ShiftDay(shift: shift)
    day.checkIn(at: at(8, 0))
    day.checkOut(at: at(17, 0))
    XCTAssertEqual(day.phase, .finished)
    XCTAssertEqual(day.workedMinutes(at: at(17, 0)), 480)
  }

  func testBreak() {
    var day = ShiftDay(shift: shift)
    day.startBreak(at: at(12, 0))
    XCTAssertEqual(day.phase, .out, "no break before check in")
    day.checkIn(at: at(8, 0))
    day.startBreak(at: at(12, 0))
    XCTAssertEqual(day.breakMinutes(at: at(12, 25)), 25)
    day.backToWork()
    XCTAssertEqual(day.breakMinutes(at: at(12, 30)), 0)
  }

  func testLateNote() {
    var day = ShiftDay(shift: shift)
    XCTAssertEqual(day.note(at: at(8, 0)), "On time")
    XCTAssertEqual(day.note(at: at(8, 17)), "17 min late")
    day.checkIn(at: at(8, 17))
    XCTAssertEqual(clockTime(day.countsFrom), "8:17")
  }
}
