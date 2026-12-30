/// What the shop owner pays. The owner does not count as staff. Staff never see plans or prices.
public enum Plan: String, CaseIterable, Sendable {
  case free = "Free"
  case pro20 = "Pro 20"
  case pro50 = "Pro 50"

  public var mostStaff: Int {
    switch self {
    case .free: return 4
    case .pro20: return 20
    case .pro50: return 50
    }
  }

  public var monthCents: Int {
    switch self {
    case .free: return 0
    case .pro20: return 999
    case .pro50: return 1_299
    }
  }

  public var yearCents: Int {
    switch self {
    case .free: return 0
    case .pro20: return 9_999
    case .pro50: return 12_999
    }
  }

  /// Whole percent saved by paying for a year, rounded down.
  public var yearlySavingPercent: Int {
    let twelveMonths = monthCents * 12
    return twelveMonths == 0 ? 0 : 100 * (twelveMonths - yearCents) / twelveMonths
  }

  /// The smallest plan that fits, or nil when there are more than 50 staff.
  public static func needed(forStaff count: Int) -> Plan? {
    allCases.first { count <= $0.mostStaff }
  }
}
