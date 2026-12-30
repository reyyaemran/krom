import SwiftUI

/// Draws a card, well or button with the design's own shadow layers, including the ones pressed into the shape.
/// Corners are circular arcs, as the design asks.
struct Surface: View {
  var fill: Fill?
  let shades: [Shade]
  let radius: CGFloat

  /// Room around the shape for its shadow.
  private static let bleed: CGFloat = 64

  var body: some View {
    Canvas { context, size in
      let box = CGRect(origin: .zero, size: size).insetBy(dx: Surface.bleed, dy: Surface.bleed)
      guard box.width > 0, box.height > 0 else { return }
      let shape = rounded(box)

      // Shadows outside the shape. They are cut out of the middle so they never show through glass.
      for shade in shades.reversed() where !shade.inset {
        context.drawLayer { outer in
          outer.clip(to: shape, options: .inverse)
          outer.drawLayer { layer in
            if shade.blur > 0 { layer.addFilter(.blur(radius: shade.blur / 2)) }
            let grown = box.insetBy(dx: -shade.spread, dy: -shade.spread).offsetBy(dx: shade.x, dy: shade.y)
            layer.fill(rounded(grown, grow: shade.spread), with: .color(shade.color))
          }
        }
      }

      if let fill {
        let start = CGPoint(x: fill.diagonal ? box.minX : box.midX, y: box.minY)
        let end = CGPoint(x: fill.diagonal ? box.maxX : box.midX, y: box.maxY)
        context.fill(shape, with: .linearGradient(fill.gradient, startPoint: start, endPoint: end))
      }

      // Shadows inside the shape.
      for shade in shades.reversed() where shade.inset {
        context.drawLayer { outer in
          outer.clip(to: shape)
          outer.drawLayer { layer in
            if shade.blur > 0 { layer.addFilter(.blur(radius: shade.blur / 2)) }
            let hole = box.insetBy(dx: shade.spread, dy: shade.spread).offsetBy(dx: shade.x, dy: shade.y)
            var ring = Path(box.insetBy(dx: -60, dy: -60))
            ring.addPath(rounded(hole, grow: -shade.spread))
            layer.fill(ring, with: .color(shade.color), style: FillStyle(eoFill: true))
          }
        }
      }
    }
    .padding(-Surface.bleed)
    .allowsHitTesting(false)
    .accessibilityHidden(true)
  }

  private func rounded(_ rect: CGRect, grow: CGFloat = 0) -> Path {
    guard rect.width > 0, rect.height > 0 else { return Path() }
    let r = min(max(0, radius + grow), rect.width / 2, rect.height / 2)
    return Path(roundedRect: rect, cornerRadius: r, style: .circular)
  }
}

private struct CardModifier: ViewModifier {
  @Environment(\.theme) private var theme
  let radius: CGFloat
  func body(content: Content) -> some View {
    content.background { Surface(fill: theme.card, shades: theme.cardShadow, radius: radius) }
  }
}

private struct WellModifier: ViewModifier {
  @Environment(\.theme) private var theme
  let radius: CGFloat
  func body(content: Content) -> some View {
    content.background { Surface(fill: theme.well, shades: theme.wellShadow, radius: radius) }
  }
}

/// The dark main button: a 5 point ring, a bright top edge and a deep shadow.
private struct ButtonSurfaceModifier: ViewModifier {
  @Environment(\.theme) private var theme
  let radius: CGFloat
  func body(content: Content) -> some View {
    content
      .foregroundStyle(theme.onButton)
      .background {
        Surface(fill: theme.button, shades: [Shade(0, 1, 0, 0, 0x29FFFFFF, inset: true), Shade(0, 16, 28, -8, 0x6B000000)], radius: radius)
          .background {
            RoundedRectangle(cornerRadius: radius + 5, style: .circular)
              .strokeBorder(theme.buttonRing, lineWidth: 5)
              .padding(-5)
          }
      }
  }
}

extension View {
  func card(_ radius: CGFloat) -> some View { modifier(CardModifier(radius: radius)) }
  func well(_ radius: CGFloat) -> some View { modifier(WellModifier(radius: radius)) }
  func buttonSurface(_ radius: CGFloat) -> some View { modifier(ButtonSurfaceModifier(radius: radius)) }
}
