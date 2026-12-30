import SwiftUI

/// A 56 point row with a line icon, used in the drawer. Put whatever belongs on the right in `trailing`.
struct MenuRow<Trailing: View>: View {
  let icon: String
  let title: LocalizedStringKey
  var last = false
  @ViewBuilder let trailing: Trailing
  @Environment(\.theme) private var theme

  var body: some View {
    HStack(spacing: Space.rowGap) {
      LineIcon(icon, 21).foregroundStyle(theme.textMuted)
      Text(title).text(.row).frame(maxWidth: .infinity, alignment: .leading)
      trailing
    }
    .frame(minHeight: 56)
    .overlay(alignment: .bottom) {
      if !last { Rectangle().fill(theme.line).frame(height: 1).offset(y: 1) }
    }
    .contentShape(Rectangle())
  }
}

struct Chevron: View {
  @Environment(\.theme) private var theme
  var body: some View { LineIcon("chevron", 16).foregroundStyle(theme.textMuted) }
}

/// The design's own switch, 64 by 28 with a wide knob. It stays a real Toggle, so VoiceOver reads it as one.
struct KromSwitchStyle: ToggleStyle {
  @Environment(\.theme) private var theme
  @Environment(\.accessibilityReduceMotion) private var reduceMotion

  func makeBody(configuration: Configuration) -> some View {
    Button { configuration.isOn.toggle() } label: {
      MenuSwitchLayout(label: configuration.label, track: track(configuration.isOn))
    }
    .buttonStyle(.plain)
    .accessibilityRepresentation {
      Toggle(isOn: configuration.$isOn) { configuration.label }.toggleStyle(.switch)
    }
  }

  private func track(_ isOn: Bool) -> some View {
    Surface(fill: nil, shades: [Shade(0, 1, 3, 0, 0x29000000, inset: true)], radius: 14)
      .background { Capsule(style: .circular).fill(isOn ? theme.switchOn : theme.switchOff) }
      .frame(width: 64, height: 28)
      .overlay(alignment: .leading) {
        Surface(fill: Fill(solid: 0xFFFFFFFF), shades: [Shade(0, 1, 4, 0, 0x40000000)], radius: 12)
          .frame(width: 38, height: 24)
          .offset(x: isOn ? 24 : 2)
      }
      .frame(width: 64, height: Space.touch)
      .animation(reduceMotion ? nil : Motion.toggle, value: isOn)
  }
}

private struct MenuSwitchLayout<L: View, T: View>: View {
  let label: L
  let track: T
  var body: some View {
    HStack(spacing: Space.rowGap) {
      label
      track
    }
    .contentShape(Rectangle())
  }
}
