// The pay rules from krom.py. Money is always whole US cents, never a decimal number.
// These rules need a check against Cambodian labour law before anyone is paid with them. See PLAN.md.

/// Minutes since midnight, in the company's own time zone.
public typealias MinuteOfDay = Int

public struct PayRules: Equatable, Sendable {
  /// Monthly pay is divided by this to get one hour.
  public var hoursPerMonth = 208
  /// Late time is taken off only when it is more than this. Then all of it is taken off.
  public var graceMinutes = 10
  public var overtimePercent = 150
  public var mealsCents = 2_000

  public init() {}
}

public struct Shift: Equatable, Sendable {
  public var start: MinuteOfDay
  public var end: MinuteOfDay
  public var lunchStart: MinuteOfDay
  public var lunchMinutes: Int

  public init(start: MinuteOfDay, end: MinuteOfDay, lunchStart: MinuteOfDay, lunchMinutes: Int) {
    self.start = start
    self.end = end
    self.lunchStart = lunchStart
    self.lunchMinutes = lunchMinutes
  }

  public var paidMinutes: Int { end - start - lunchMinutes }
}

public struct Payslip: Equatable, Sendable {
  public let baseCents: Int
  public let overtimeCents: Int
  public let mealsCents: Int
  public let lateCents: Int

  /// Before tax and NSSF.
  public var totalCents: Int { baseCents + overtimeCents + mealsCents - lateCents }
}

extension PayRules {
  /// Late minutes that count. Zero inside the grace time.
  public func lateMinutes(checkIn: MinuteOfDay, shift: Shift) -> Int {
    let late = max(0, checkIn - shift.start)
    return late > graceMinutes ? late : 0
  }

  /// Early minutes do not count. Overtime counts only up to what the owner approved.
  public func paidMinutes(checkIn: MinuteOfDay, checkOut: MinuteOfDay, shift: Shift, approvedOvertime: Int = 0) -> Int {
    let late = lateMinutes(checkIn: checkIn, shift: shift)
    let leftEarly = max(0, shift.end - checkOut)
    let overtime = min(max(0, approvedOvertime), max(0, checkOut - shift.end))
    return max(0, shift.paidMinutes - late - leftEarly + overtime)
  }

  public func payslip(baseCents: Int, overtimeMinutes: Int, lateMinutes: Int) -> Payslip {
    let monthMinutes = hoursPerMonth * 60
    return Payslip(
      baseCents: baseCents,
      overtimeCents: roundedDivide(baseCents * overtimeMinutes * overtimePercent, by: monthMinutes * 100),
      mealsCents: mealsCents,
      lateCents: roundedDivide(baseCents * lateMinutes, by: monthMinutes)
    )
  }

  /// Leave days that are not used are paid out when someone goes: 8 hours for each day.
  public func leavePayoutCents(baseCents: Int, days: Int) -> Int {
    roundedDivide(baseCents * 8 * days, by: hoursPerMonth)
  }
}

/// Divides whole numbers and rounds a half up. Both numbers must be zero or more.
func roundedDivide(_ value: Int, by divisor: Int) -> Int {
  precondition(value >= 0 && divisor > 0)
  return (2 * value + divisor) / (2 * divisor)
}

/// 34507 becomes "$345.07" and 128650 becomes "$1,286.50".
public func dollars(_ cents: Int) -> String {
  var whole = String(abs(cents) / 100)
  var i = whole.count - 3
  while i > 0 {
    whole.insert(",", at: whole.index(whole.startIndex, offsetBy: i))
    i -= 3
  }
  let rest = abs(cents) % 100
  return (cents < 0 ? "−$" : "$") + whole + "." + (rest < 10 ? "0" : "") + String(rest)
}
