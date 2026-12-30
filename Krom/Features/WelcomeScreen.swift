import SwiftUI

struct WelcomeScreen: View {
  @Environment(AppModel.self) private var model
  @Environment(\.theme) private var theme
  @Environment(\.metrics) private var metrics
  @Environment(\.dynamicTypeSize) private var typeSize

  /// The pictures are 316 points high in the design. They shrink on short phones and with very large text.
  private var pictureScale: CGFloat {
    if typeSize.isAccessibilitySize { return 0.45 }
    let room = metrics.size.height - metrics.top(92) - 200 - 146
    return min(1, max(0.45, room / 316))
  }

  var body: some View {
    ZStack(alignment: .bottom) {
      PageBackground()

      ScrollView {
        VStack(alignment: .leading, spacing: 0) {
          pictures
          words.padding(.horizontal, 26)
        }
        .padding(.top, metrics.top(92))
        .padding(.bottom, 146)
        .frame(maxWidth: .infinity, alignment: .leading)
      }
      .scrollBounceBehavior(.basedOnSize)

      VStack(spacing: 12) {
        WideButton(title: "Start with your phone number", role: .mainButton) { model.screen = .staff }
        Text("Free for up to 4 staff").text(.note).foregroundStyle(theme.textMuted)
      }
      .padding(.horizontal, Space.screenSide)
      .padding(.bottom, 44)
    }
  }

  private var pictures: some View {
    // Positions are the design's, measured from the top of the shop.
    ZStack(alignment: .topLeading) {
      Picture3D("store", 276).offset(x: 57, y: 0)
      Picture3D("clock", 92, shadow: true).offset(x: 24, y: 176)
      Picture3D("badge", 142, shadow: true).offset(x: 254, y: 148)
    }
    .frame(width: 390, height: 316, alignment: .topLeading)
    .scaleEffect(pictureScale, anchor: .top)
    .frame(width: 390, height: 316 * pictureScale, alignment: .top)
    .frame(minWidth: 0, maxWidth: .infinity)
  }

  private var words: some View {
    VStack(alignment: .leading, spacing: 14) {
      Wordmark()
      VStack(alignment: .leading, spacing: 0) {
        Text("Your team,").text(.welcomeTitle).foregroundStyle(theme.textDim)
        Text("on one page.").text(.welcomeTitle)
      }
      .accessibilityElement(children: .combine)
      .accessibilityAddTraits(.isHeader)
      Text("Check in, leave, shifts and hours.").text(.welcomeText).foregroundStyle(theme.textMuted)
    }
  }
}
