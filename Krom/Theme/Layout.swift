import SwiftUI

enum Radius {
  static let screen: CGFloat = 44
  static let sheet: CGFloat = 44
  static let cardLarge: CGFloat = 32
  static let card: CGFloat = 28
  static let cardSmall: CGFloat = 24
  static let button: CGFloat = 28
  static let bar: CGFloat = 32
  static let chip: CGFloat = 22
  static let cell: CGFloat = 13
}

enum Space {
  static let screenSide: CGFloat = 20
  static let barSide: CGFloat = 16
  static let cardGap: CGFloat = 12
  static let rowGap: CGFloat = 13
  static let cardInset: CGFloat = 18
  static let sheetSide: CGFloat = 8
  static let topBarHeight: CGFloat = 48
  static let bottomBarHeight: CGFloat = 64
  static let bottomBarBottom: CGFloat = 26
  static let sheetBottom: CGFloat = 8
  static let buttonHeight: CGFloat = 56
  static let rowMinHeight: CGFloat = 66
  static let touch: CGFloat = 44
  static let drawerWidth: CGFloat = 308
}

/// Distances from the top of the screen in the design, turned into distances that fit any iPhone.
/// The design phone has a 59 point status bar area, so 62 in the design is 3 below the safe area.
struct ScreenMetrics: Equatable {
  static let designTop: CGFloat = 59
  var safeTop: CGFloat = ScreenMetrics.designTop
  var size = CGSize(width: 390, height: 844)

  func top(_ designY: CGFloat) -> CGFloat { safeTop + designY - ScreenMetrics.designTop }
}

private struct MetricsKey: EnvironmentKey { static let defaultValue = ScreenMetrics() }
extension EnvironmentValues {
  var metrics: ScreenMetrics {
    get { self[MetricsKey.self] }
    set { self[MetricsKey.self] = newValue }
  }
}

enum Motion {
  static let press = Animation.timingCurve(0.3, 1.6, 0.5, 1, duration: 0.28)
  static let drawer = Animation.timingCurve(0.3, 0.9, 0.3, 1, duration: 0.38)
  static let toggle = Animation.easeInOut(duration: 0.25)
}
