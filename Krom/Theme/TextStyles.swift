import SwiftUI

/// A text style from the design. `tracking` is in points. `line` is the line height as a multiple of the size.
struct TextRole {
  enum Weight: String { case regular = "Geist-Regular", medium = "Geist-Medium", semibold = "Geist-SemiBold" }

  /// The line height Geist has by itself: (1005 + 295) / 1000.
  static let naturalLine: CGFloat = 1.3
  /// The design's page setting. Text without its own letter spacing uses this.
  static let pageTracking: CGFloat = -0.16

  let size: CGFloat
  let font: String
  let tracking: CGFloat
  let line: CGFloat

  init(_ size: CGFloat, _ weight: Weight = .regular, tracking: CGFloat = TextRole.pageTracking, line: CGFloat = TextRole.naturalLine) {
    self.init(size, font: weight.rawValue, tracking: tracking, line: line)
  }

  init(_ size: CGFloat, font: String, tracking: CGFloat = 0, line: CGFloat = TextRole.naturalLine) {
    self.size = size
    self.font = font
    self.tracking = tracking
    self.line = line
  }

  // The shared styles in the DNA document
  static let hero = TextRole(56, .semibold, tracking: -3.08, line: 1.05)
  static let title1 = TextRole(36, .semibold, tracking: -1.62, line: 1.12)
  static let title2 = TextRole(30, .semibold, tracking: -1.35, line: 1.15)
  static let title3 = TextRole(24, .semibold, tracking: -0.96, line: 1.2)
  static let heading = TextRole(20, .semibold, tracking: -0.6, line: 1.25)
  static let bar = TextRole(18, .semibold, tracking: -0.36)
  static let row = TextRole(17, .medium)
  static let body = TextRole(16, line: 1.45)
  static let note = TextRole(14)
  static let fine = TextRole(13)

  // Sizes that only some screens use. Where they differ from the list above, the screen file is right.
  static let welcomeTitle = TextRole(42, .semibold, tracking: -1.89, line: 1.14)
  static let welcomeText = TextRole(17, line: 1.45)
  static let brand = TextRole(21, .semibold, tracking: -0.63)
  static let brandKhmer = TextRole(17, font: "KantumruyPro-Medium")
  static let greeting = TextRole(34, .semibold, tracking: -1.53, line: 1.15)
  static let date = TextRole(16)
  static let checkIn = TextRole(27, .semibold, tracking: -0.945)
  static let dialTime = TextRole(44, .semibold, tracking: -2.2, line: 1.05)
  static let dialDone = TextRole(22, .semibold, tracking: -0.66)
  static let dialLabel = TextRole(15)
  static let mainButton = TextRole(18, .semibold)
  static let action = TextRole(17, .semibold, tracking: 0)
  static let place = TextRole(15, .medium)
  static let cardTitle = TextRole(17, .semibold, tracking: -0.34)
  static let cardNote = TextRole(14, .semibold)
  static let weekDay = TextRole(12)
  static let weekDate = TextRole(16, .semibold)
  static let mono = TextRole(11, font: "GeistMono-Medium", tracking: -0.16)
  static let personName = TextRole(25, .semibold, tracking: -1)
  static let figure = TextRole(26, .semibold, tracking: -1.17, line: 1.1)
  static let figureUnit = TextRole(15, .semibold, tracking: -0.3, line: 1.1)
  static let rowValue = TextRole(15)
}

private struct RoleModifier: ViewModifier {
  let role: TextRole
  @ScaledMetric var scale: CGFloat = 1

  func body(content: Content) -> some View {
    let extra = role.size * scale * (role.line - TextRole.naturalLine)
    content
      .font(.custom(role.font, fixedSize: role.size * scale))
      .tracking(role.tracking * scale)
      .lineSpacing(max(0, extra))
      // The design trims or adds the same amount above and below each line.
      .padding(.vertical, extra / 2)
  }
}

extension View {
  /// Text in a design style. It grows with the phone's text size setting.
  func text(_ role: TextRole) -> some View { modifier(RoleModifier(role: role)) }
}
