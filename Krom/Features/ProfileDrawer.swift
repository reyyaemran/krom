import SwiftUI

struct ProfileDrawer: View {
  @Binding var appearance: String
  @Environment(AppModel.self) private var model
  @Environment(\.theme) private var theme
  @Environment(\.metrics) private var metrics
  @Environment(\.colorScheme) private var colorScheme

  var body: some View {
    @Bindable var model = model
    let me = Sample.dara
    ScrollView {
      VStack(alignment: .leading, spacing: 16) {
        HStack(spacing: 14) {
          Avatar(initials: me.initials, size: 62).padding(4).card(35)
          VStack(alignment: .leading, spacing: 3) {
            Text(me.name).text(.personName)
            Text("\(me.job), \(me.company)").text(.note).foregroundStyle(theme.textMuted)
          }
        }
        .padding(.horizontal, 4)
        .padding(.bottom, 6)
        .accessibilityElement(children: .combine)

        HStack(spacing: 10) {
          figure("December", me.hoursThisMonth, "h")
          figure("Leave left", me.leaveLeft, "days")
        }

        VStack(spacing: 0) {
          link("clock", "Your hours", .hours)
          link("leave", "Leave", .leave)
          link("payslip", "Payslips", .pay, last: true)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 2)
        .card(26)

        VStack(spacing: 0) {
          Toggle(isOn: $model.remindMe) { switchLabel("bell", "Remind at 7:45") }.overlay(alignment: .bottom) { line }
          MenuRow(icon: "language", title: "Language") {
            Text("English").text(.rowValue).foregroundStyle(theme.textMuted)
          }
          .accessibilityElement(children: .combine)
          Toggle(isOn: darkMode) { switchLabel("moon", "Dark mode") }
        }
        .toggleStyle(KromSwitchStyle())
        .padding(.horizontal, 16)
        .padding(.vertical, 2)
        .card(26)

        Spacer(minLength: 0)

        Button { model.logOut() } label: {
          HStack(spacing: 11) {
            LineIcon("logout", 20)
            Text("Log out").text(.row)
          }
          .foregroundStyle(theme.textMuted)
          .padding(.horizontal, 6)
          .frame(minHeight: 48)
        }
        .buttonStyle(PressStyle())
      }
      .padding(.leading, 20)
      .padding(.trailing, 16)
      .padding(.top, metrics.top(76))
      .padding(.bottom, 40)
      .frame(minHeight: metrics.size.height, alignment: .top)
    }
    .scrollBounceBehavior(.basedOnSize)
    .scrollIndicators(.hidden)
  }

  private var darkMode: Binding<Bool> {
    Binding(get: { colorScheme == .dark }, set: { appearance = $0 ? "dark" : "light" })
  }

  private var line: some View { Rectangle().fill(theme.line).frame(height: 1).offset(y: 1) }

  private func figure(_ title: LocalizedStringKey, _ value: Int, _ unit: LocalizedStringKey) -> some View {
    VStack(alignment: .leading, spacing: 3) {
      Text(title).text(.fine).foregroundStyle(theme.textMuted)
      HStack(alignment: .firstTextBaseline, spacing: 4) {
        Text("\(value)").text(.figure)
        Text(unit).text(.figureUnit).foregroundStyle(theme.textDim)
      }
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 14)
    .frame(maxWidth: .infinity, alignment: .leading)
    .card(Radius.cardSmall)
    .accessibilityElement(children: .combine)
  }

  private func link(_ icon: String, _ title: LocalizedStringKey, _ tab: StaffTab, last: Bool = false) -> some View {
    Button { model.open(tab) } label: {
      MenuRow(icon: icon, title: title, last: last) { Chevron() }
    }
    .buttonStyle(PressStyle())
  }

  private func switchLabel(_ icon: String, _ title: LocalizedStringKey) -> some View {
    HStack(spacing: Space.rowGap) {
      LineIcon(icon, 21).foregroundStyle(theme.textMuted)
      Text(title).text(.row).frame(maxWidth: .infinity, alignment: .leading)
    }
    .frame(minHeight: 56)
  }
}
