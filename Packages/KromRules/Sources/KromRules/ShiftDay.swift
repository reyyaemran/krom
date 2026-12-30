/// One staff member's day on the Today page: checked out, working, on a break, asked to leave early, finished.
public struct ShiftDay: Equatable, Sendable {
  public enum Phase: Equatable, Sendable { case out, working, onBreak, askingToLeave, finished }

  public let shift: Shift
  public let rules: PayRules
  public private(set) var phase: Phase = .out
  public private(set) var checkedInAt: MinuteOfDay?
  public private(set) var checkedOutAt: MinuteOfDay?
  public private(set) var breakStartedAt: MinuteOfDay?

  public init(shift: Shift, rules: PayRules = PayRules()) {
    self.shift = shift
    self.rules = rules
  }

  // MARK: What the buttons do. A tap that does not fit the phase changes nothing.

  public mutating func checkIn(at now: MinuteOfDay) {
    guard phase == .out else { return }
    checkedInAt = now
    phase = .working
  }

  public mutating func startBreak(at now: MinuteOfDay) {
    guard phase == .working else { return }
    breakStartedAt = now
    phase = .onBreak
  }

  /// Ends a break, or stays after "Leave early?".
  public mutating func backToWork() {
    guard phase == .onBreak || phase == .askingToLeave else { return }
    breakStartedAt = nil
    phase = .working
  }

  /// Before the end of the shift this asks first. From the end of the shift on, it checks out.
  public mutating func checkOut(at now: MinuteOfDay) {
    guard phase == .working else { return }
    if now < shift.end { phase = .askingToLeave } else { finish(at: now) }
  }

  public mutating func leaveEarly(at now: MinuteOfDay) {
    guard phase == .askingToLeave else { return }
    finish(at: now)
  }

  public mutating func undoCheckOut() {
    guard phase == .finished else { return }
    checkedOutAt = nil
    phase = .working
  }

  private mutating func finish(at now: MinuteOfDay) {
    checkedOutAt = now
    phase = .finished
  }

  // MARK: What the page shows

  /// Paid time starts here: the shift start, or the check in when it was past the grace time.
  public var countsFrom: MinuteOfDay {
    guard let checkedInAt else { return shift.start }
    return shift.start + rules.lateMinutes(checkIn: checkedInAt, shift: shift)
  }

  /// Paid minutes so far. The lunch hour does not count, and time after the shift waits for the owner's yes.
  public func workedMinutes(at now: MinuteOfDay) -> Int {
    guard checkedInAt != nil else { return 0 }
    let until = min(checkedOutAt ?? now, shift.end)
    let lunchEnd = shift.lunchStart + shift.lunchMinutes
    let lunch = max(0, min(until, lunchEnd) - max(countsFrom, shift.lunchStart))
    return max(0, until - countsFrom - lunch)
  }

  /// How many of the 60 marks around the button are lit. At least one once the shift has begun.
  public func litMarks(at now: MinuteOfDay) -> Int {
    guard checkedInAt != nil else { return 0 }
    let marks = roundedDivide(workedMinutes(at: now) * 60, by: max(1, shift.paidMinutes))
    return min(60, max(1, marks))
  }

  public func breakMinutes(at now: MinuteOfDay) -> Int {
    breakStartedAt.map { max(0, now - $0) } ?? 0
  }

  /// The short note on the shift card.
  public func note(at now: MinuteOfDay) -> String {
    switch phase {
    case .out:
      if now == shift.start { return "On time" }
      let gap = duration(abs(now - shift.start), short: true)
      return now < shift.start ? gap + " early" : gap + " late"
    case .working: return "On shift"
    case .onBreak: return "On a break"
    case .askingToLeave: return "Leave early?"
    case .finished: return "Finished"
    }
  }
}

/// 7:52, 15:20. Hours have no zero in front, the way the design writes them.
public func clockTime(_ minute: MinuteOfDay) -> String {
  "\(minute / 60):\(twoDigits(minute % 60))"
}

/// "6h 20m" for the big number. Short form: "8 min", "2h", "1h 40m".
public func duration(_ minutes: Int, short: Bool = false) -> String {
  let h = minutes / 60, m = minutes % 60
  guard short else { return "\(h)h \(twoDigits(m))m" }
  if h == 0 { return "\(m) min" }
  return m == 0 ? "\(h)h" : "\(h)h \(m)m"
}

private func twoDigits(_ n: Int) -> String { n < 10 ? "0\(n)" : "\(n)" }
