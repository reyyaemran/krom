import SwiftUI

/// The staff side: four tabs, the top bar, the bottom bar and the profile drawer.
struct StaffHome: View {
  @Binding var appearance: String
  @Environment(AppModel.self) private var model
  @Environment(\.metrics) private var metrics

  var body: some View {
    @Bindable var model = model
    SideDrawer(isOpen: $model.isProfileOpen) {
      ProfileDrawer(appearance: $appearance)
    } page: {
      ZStack(alignment: .top) {
        PageBackground()
        switch model.tab {
        case .today: TodayScreen()
        case .hours: ComingNext(title: "Your hours")
        case .leave: ComingNext(title: "Leave")
        case .pay: ComingNext(title: "Pay")
        }
        TopBar(title: Sample.dara.company, initials: Sample.dara.initials,
               openProfile: { model.isProfileOpen = true }, openNotices: { model.extra = .notices })
          .padding(.top, metrics.top(62))
      }
      .overlay(alignment: .bottom) { BottomBar(selection: $model.tab) }
    }
    .sheet(item: $model.extra) { extra in
      ComingNext(title: LocalizedStringKey(extra.rawValue)).presentationDetents([.medium])
    }
  }
}

/// Stands in for screens that phase 2 builds.
struct ComingNext: View {
  let title: LocalizedStringKey
  @Environment(\.theme) private var theme

  var body: some View {
    VStack(spacing: 8) {
      Picture3D("hourglass", 112)
      Text(title).text(.title2).accessibilityAddTraits(.isHeader)
      Text("This page comes in phase 2.").text(.body).foregroundStyle(theme.textMuted)
    }
    .multilineTextAlignment(.center)
    .padding(.horizontal, Space.screenSide)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }
}
