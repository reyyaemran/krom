import SwiftUI

/// A 48 point round glass button for the top bar.
struct RoundGlassButton<Label: View>: View {
  let spokenName: LocalizedStringKey
  let action: () -> Void
  @ViewBuilder let label: Label

  var body: some View {
    Button(action: action) {
      label
        .frame(width: Space.topBarHeight, height: Space.topBarHeight)
        .glass(Space.topBarHeight / 2, reactsToTouch: true)
    }
    .buttonStyle(GlassPressStyle())
    .accessibilityLabel(Text(spokenName))
  }
}

struct TopBar: View {
  let title: String
  let initials: String
  let openProfile: () -> Void
  let openNotices: () -> Void

  var body: some View {
    HStack(spacing: 8) {
      RoundGlassButton(spokenName: "Open profile", action: openProfile) { Avatar(initials: initials, size: 40) }
      Text(title)
        .text(.bar)
        .lineLimit(1)
        .minimumScaleFactor(0.7)
        .frame(maxWidth: .infinity)
        .accessibilityAddTraits(.isHeader)
      RoundGlassButton(spokenName: "Notices", action: openNotices) { LineIcon("bell-bold", 20) }
    }
    .padding(.horizontal, Space.barSide)
  }
}

enum StaffTab: String, CaseIterable, Identifiable {
  case today, hours, leave, pay
  var id: String { rawValue }

  var title: LocalizedStringKey {
    switch self {
    case .today: return "Today"
    case .hours: return "Hours"
    case .leave: return "Leave"
    case .pay: return "Pay"
    }
  }
}

/// The floating bottom bar. Its labels keep their size, so a long press shows them large for people who need it.
struct BottomBar: View {
  @Binding var selection: StaffTab
  @Environment(\.theme) private var theme

  var body: some View {
    HStack(spacing: 0) {
      ForEach(StaffTab.allCases) { tab in
        let selected = tab == selection
        Button { selection = tab } label: {
          VStack(spacing: 3) {
            LineIcon("tab-" + tab.rawValue, 23)
            Text(tab.title).font(.custom("Geist-SemiBold", fixedSize: 11)).tracking(TextRole.pageTracking)
          }
          .foregroundStyle(selected ? theme.accent : theme.text)
          .frame(maxWidth: .infinity)
          .frame(height: 56)
          .background { if selected { Capsule(style: .circular).fill(theme.glassSelected) } }
          .contentShape(Rectangle())
        }
        .buttonStyle(PressStyle())
        .accessibilityAddTraits(selected ? .isSelected : [])
        .accessibilityShowsLargeContentViewer {
          LineIcon("tab-" + tab.rawValue, 40)
          Text(tab.title)
        }
      }
    }
    .padding(4)
    .frame(height: Space.bottomBarHeight)
    .glass(Radius.bar)
    .padding(.horizontal, Space.barSide)
    .padding(.bottom, Space.bottomBarBottom)
    .accessibilityElement(children: .contain)
    .accessibilityLabel("Main")
  }
}
