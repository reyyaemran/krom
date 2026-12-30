import SwiftUI

/// Glass is only for things that float: the bottom bar, round top buttons and sheets. Never for cards.
/// iOS 26 and later use Apple's Liquid Glass. Older iPhones get the design's own glass: blur, fill, bright rim.
private struct FloatingGlass: ViewModifier {
  let radius: CGFloat
  let reactsToTouch: Bool
  @Environment(\.theme) private var theme
  @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

  private var shape: RoundedRectangle { RoundedRectangle(cornerRadius: radius, style: .circular) }

  func body(content: Content) -> some View {
    if reduceTransparency {
      content
        .background { Surface(fill: theme.card, shades: theme.cardShadow, radius: radius) }
        .overlay { shape.strokeBorder(theme.line, lineWidth: 1).allowsHitTesting(false) }
    } else if #available(iOS 26.0, *) {
      content.glassEffect(reactsToTouch ? .regular.interactive() : .regular, in: shape)
    } else {
      content
        .background {
          ZStack {
            shape.fill(.ultraThinMaterial)
            Surface(fill: theme.glassFill, shades: theme.glassShadow, radius: radius)
          }
        }
        .overlay { shape.strokeBorder(theme.glassRim.linear, lineWidth: 1.2).allowsHitTesting(false) }
    }
  }
}

extension View {
  func glass(_ radius: CGFloat, reactsToTouch: Bool = false) -> some View {
    modifier(FloatingGlass(radius: radius, reactsToTouch: reactsToTouch))
  }
}

/// The press motion for things made of glass. On iOS 26 Liquid Glass moves by itself, so this stays still.
struct GlassPressStyle: ButtonStyle {
  @Environment(\.accessibilityReduceMotion) private var reduceMotion

  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .contentShape(Rectangle())
      .scaleEffect(configuration.isPressed && !reduceMotion && !systemMoves ? 1.09 : 1)
      .animation(reduceMotion ? nil : Motion.press, value: configuration.isPressed)
  }

  private var systemMoves: Bool {
    if #available(iOS 26.0, *) { return true }
    return false
  }
}

/// For cards and main buttons: a light dim while the finger is down.
struct PressStyle: ButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .contentShape(Rectangle())
      .opacity(configuration.isPressed ? 0.82 : 1)
  }
}
