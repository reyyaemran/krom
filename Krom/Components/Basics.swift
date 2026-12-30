import SwiftUI

/// A flat line icon for controls. It takes the colour around it.
struct LineIcon: View {
  let name: String
  let size: CGFloat
  init(_ name: String, _ size: CGFloat) { self.name = name; self.size = size }

  var body: some View {
    Image("Icons/" + name)
      .renderingMode(.template)
      .resizable()
      .frame(width: size, height: size)
      .accessibilityHidden(true)
  }
}

/// A 3D picture for objects and events. `shadow` adds the soft drop shadow used on the big ones.
struct Picture3D: View {
  let name: String
  let size: CGFloat
  var shadow = false
  init(_ name: String, _ size: CGFloat, shadow: Bool = false) { self.name = name; self.size = size; self.shadow = shadow }

  var body: some View {
    picture
      .background {
        if shadow {
          Image(name).renderingMode(.template).resizable().scaledToFit()
            .foregroundStyle(.black.opacity(0.2))
            .blur(radius: 5)
            .offset(y: 10)
        }
      }
      .frame(width: size, height: size)
      .accessibilityHidden(true)
  }

  private var picture: some View { Image(name).resizable().scaledToFit() }
}

/// Initials in a grey circle.
struct Avatar: View {
  let initials: String
  let size: CGFloat

  var body: some View {
    Text(initials)
      .font(.custom("Geist-SemiBold", fixedSize: (size * 0.38).rounded()))
      .tracking(-(size * 0.38).rounded() * 0.02)
      .foregroundStyle(.white)
      .frame(width: size, height: size)
      .background {
        Surface(fill: Fill([Stop(0xFF8E939D, 0), Stop(0xFF5C616B, 1)]),
                shades: [Shade(0, 1, 1, 0, 0x59FFFFFF, inset: true)], radius: size / 2)
      }
      .accessibilityHidden(true)
  }
}

struct PageBackground: View {
  @Environment(\.theme) private var theme
  var body: some View { theme.background.linear }
}

/// The app name with its mark.
struct Wordmark: View {
  @Environment(\.theme) private var theme
  var body: some View {
    HStack(spacing: 9) {
      LineIcon("mark", 25).foregroundStyle(theme.accent)
      Text("Krom").text(.brand)
      Text("ក្រុម").text(.brandKhmer).foregroundStyle(theme.textMuted)
    }
    .accessibilityElement(children: .ignore)
    .accessibilityLabel("Krom")
  }
}

/// A full width button. `main` is the dark one, the other looks like a card.
struct WideButton: View {
  let title: LocalizedStringKey
  var main = true
  var role = TextRole.action
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      if main { label.buttonSurface(29) } else { label.card(29) }
    }
    .buttonStyle(PressStyle())
  }

  private var label: some View {
    Text(title)
      .text(role)
      .multilineTextAlignment(.center)
      .padding(.horizontal, 12)
      .frame(maxWidth: .infinity, minHeight: 58)
  }
}
