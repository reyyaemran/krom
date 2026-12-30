import KromRules
import SwiftUI

/// What the app is showing. Phase 1 keeps everything in memory with sample data.
@MainActor
@Observable
final class AppModel {
  enum Screen { case welcome, staff }
  enum Extra: String, Identifiable {
    case notices = "Notices", shifts = "Your shifts"
    var id: String { rawValue }
  }

  var screen: Screen = .welcome
  var tab: StaffTab = .today
  var isProfileOpen = false
  var remindMe = true
  var extra: Extra?
  var day = ShiftDay(shift: Sample.shift)

  /// The sample day starts at 7:52 when the app opens and then runs at normal speed.
  private let openedAt = Date()
  private let sampleStart: MinuteOfDay
  /// Screenshots need a clock that does not move.
  private let clockIsFrozen: Bool

  init(launch: LaunchOptions = .none) {
    clockIsFrozen = launch.screen != nil
    sampleStart = launch.screen == .working ? 15 * 60 + 20 : 7 * 60 + 52
    switch launch.screen {
    case .today?:
      screen = .staff
    case .working?:
      screen = .staff
      day.checkIn(at: 7 * 60 + 52)
    case .profile?:
      screen = .staff
      isProfileOpen = true
    case .welcome?, nil:
      break
    }
  }

  func minute(at date: Date) -> MinuteOfDay {
    if clockIsFrozen { return sampleStart }
    return min(24 * 60 - 1, sampleStart + max(0, Int(date.timeIntervalSince(openedAt)) / 60))
  }

  func open(_ tab: StaffTab) {
    self.tab = tab
    isProfileOpen = false
  }

  func logOut() {
    isProfileOpen = false
    tab = .today
    day = ShiftDay(shift: Sample.shift)
    screen = .welcome
  }
}

/// Used only by the screenshot run on GitHub: `-kromScreen working -kromTheme dark`.
struct LaunchOptions {
  enum Screen: String { case welcome, today, working, profile }
  var screen: Screen?
  var scheme: ColorScheme?

  static let none = LaunchOptions()

  static func read() -> LaunchOptions {
    #if DEBUG
    let values = UserDefaults.standard
    var options = LaunchOptions()
    options.screen = values.string(forKey: "kromScreen").flatMap(Screen.init(rawValue:))
    switch values.string(forKey: "kromTheme") {
    case "dark"?: options.scheme = .dark
    case "light"?: options.scheme = .light
    default: break
    }
    return options
    #else
    return .none
    #endif
  }
}
