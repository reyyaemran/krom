import KromRules
import SwiftUI

struct TodayScreen: View {
  @Environment(AppModel.self) private var model
  @Environment(\.theme) private var theme
  @Environment(\.metrics) private var metrics

  var body: some View {
    TimelineView(.periodic(from: .now, by: 1)) { timeline in
      page(now: model.minute(at: timeline.date))
    }
  }

  private func page(now: MinuteOfDay) -> some View {
    ScrollView {
      VStack(spacing: 0) {
        greeting
        ShiftDial(day: model.day, now: now) { model.day.checkIn(at: now) }
          .padding(.top, 9)
        actions(now: now)
          .padding(.top, 10)
        VStack(spacing: 10) {
          shiftCard(now: now)
          WeekStrip(days: Sample.week)
        }
        .padding(.top, 16)
      }
      .padding(.horizontal, Space.screenSide)
      .padding(.top, metrics.top(116))
      .padding(.bottom, Space.bottomBarHeight + Space.bottomBarBottom + 16)
    }
    .scrollBounceBehavior(.basedOnSize)
    .scrollIndicators(.hidden)
  }

  private var greeting: some View {
    VStack(spacing: 5) {
      (Text("Suosdey, ").foregroundStyle(theme.textDim) + Text(Sample.dara.firstName + "."))
        .text(.greeting)
      Text(Sample.dateText).text(.date).foregroundStyle(theme.textMuted)
    }
    .multilineTextAlignment(.center)
    // 116 to 181 in the design, so the ring starts at 190.
    .frame(minHeight: 65, alignment: .top)
  }

  @ViewBuilder
  private func actions(now: MinuteOfDay) -> some View {
    HStack(spacing: 10) {
      switch model.day.phase {
      case .out:
        // Phase 2 reads the real place here, once, at the moment of the tap. Never in the background.
        HStack(spacing: 7) {
          LineIcon("place", 18).foregroundStyle(theme.accent)
          Text("You are at the café").text(.place)
        }
        .accessibilityElement(children: .combine)
      case .working:
        WideButton(title: "Take a break", main: false) { model.day.startBreak(at: now) }
        WideButton(title: "Check out") { model.day.checkOut(at: now) }
      case .onBreak:
        WideButton(title: "Back to work") { model.day.backToWork() }
      case .askingToLeave:
        WideButton(title: "Stay", main: false) { model.day.backToWork() }
        WideButton(title: "Leave early") { model.day.leaveEarly(at: now) }
      case .finished:
        WideButton(title: "Undo check out", main: false) { model.day.undoCheckOut() }
      }
    }
    .frame(maxWidth: .infinity, minHeight: 58)
  }

  private func shiftCard(now: MinuteOfDay) -> some View {
    let shift = Sample.shift
    return Button { model.extra = .shifts } label: {
      HStack(spacing: Space.rowGap) {
        Picture3D("clock", 44)
        VStack(alignment: .leading, spacing: 2) {
          Text("\(clockTime(shift.start)) to \(clockTime(shift.end))").text(.cardTitle)
          Text("Lunch \(clockTime(shift.lunchStart)) to \(clockTime(shift.lunchStart + shift.lunchMinutes))")
            .text(.note)
            .foregroundStyle(theme.textMuted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        Text(model.day.note(at: now)).text(.cardNote).foregroundStyle(theme.accent)
        Chevron()
      }
      .padding(.horizontal, 16)
      .padding(.vertical, 11)
      .card(Radius.cardSmall)
    }
    .buttonStyle(PressStyle())
    .accessibilityHint("Opens your shifts")
  }
}

/// The big round button with 60 marks around it. The marks fill up as the shift goes on.
struct ShiftDial: View {
  let day: ShiftDay
  let now: MinuteOfDay
  let checkIn: () -> Void
  @Environment(\.theme) private var theme

  var body: some View {
    ZStack {
      Color.clear.frame(width: 232, height: 232).well(116)
      marks
      face.frame(width: 212, height: 212)
    }
    .frame(width: 288, height: 288)
  }

  private var marks: some View {
    let lit = day.litMarks(at: now)
    let on = day.phase == .onBreak ? theme.late : theme.accent
    let off = theme.track
    return Canvas { context, size in
      let mark = Path(roundedRect: CGRect(x: -2.5, y: -140, width: 5, height: 18), cornerRadius: 2.5, style: .circular)
      for i in 0..<60 {
        var c = context
        c.translateBy(x: size.width / 2, y: size.height / 2)
        c.rotate(by: .degrees(Double(i) * 6))
        c.fill(mark, with: .color(i < lit ? on : off))
      }
    }
    .frame(width: 288, height: 288)
    .accessibilityHidden(true)
  }

  @ViewBuilder
  private var face: some View {
    switch day.phase {
    case .out:
      Button(action: checkIn) {
        VStack(spacing: 8) {
          LineIcon("hand", 46)
          Text("Check in").text(.checkIn)
          Text(clockTime(now)).text(TextRole(15, tracking: 0)).opacity(0.72)
        }
        .frame(width: 212, height: 212)
        .buttonSurface(106)
      }
      .buttonStyle(PressStyle())
    case .working:
      info("Worked today", duration(day.workedMinutes(at: now)), "Counts from \(clockTime(day.countsFrom))")
    case .onBreak:
      info("On a break", clockTime(day.breakMinutes(at: now)), "Lunch is 1 hour")
    case .askingToLeave:
      info("Your shift ends at", clockTime(day.shift.end), "\(duration(max(0, day.shift.end - now), short: true)) before the end")
    case .finished:
      VStack(spacing: 9) {
        LineIcon("tick", 34)
          .foregroundStyle(theme.cardSolid)
          .frame(width: 62, height: 62)
          .background { Circle().fill(LinearGradient(colors: [theme.accentTop, theme.accentBottom], startPoint: .top, endPoint: .bottom)) }
        Text("All done").text(.dialDone)
        Text("Out at \(clockTime(day.checkedOutAt ?? now))").text(.note).foregroundStyle(theme.textMuted)
      }
      .frame(width: 212, height: 212)
      .card(106)
      .accessibilityElement(children: .combine)
    }
  }

  private func info(_ top: LocalizedStringKey, _ big: String, _ bottom: LocalizedStringKey) -> some View {
    VStack(spacing: 5) {
      Text(top).text(.dialLabel).foregroundStyle(theme.textMuted)
      Text(big).text(.dialTime).lineLimit(1).minimumScaleFactor(0.5)
      Text(bottom).text(.note).foregroundStyle(theme.textMuted)
    }
    .multilineTextAlignment(.center)
    .padding(.horizontal, 14)
    .frame(width: 212, height: 212)
    .card(106)
    // The circle cannot grow, so very large text stops here.
    .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
    .accessibilityElement(children: .combine)
  }
}

struct WeekStrip: View {
  let days: [Sample.WeekDay]
  @Environment(\.theme) private var theme

  var body: some View {
    HStack(spacing: 0) {
      ForEach(days) { day in
        VStack(spacing: 5) {
          Text(day.letter).text(.weekDay).foregroundStyle(theme.textMuted)
          Text(day.date)
            .text(.weekDate)
            .foregroundStyle(day.kind == .today ? theme.onButton : day.kind == .off ? theme.textDim : theme.text)
            .frame(width: 34, height: 34)
            .background { if day.kind == .today { Circle().fill(theme.button.linear) } }
          Text(day.note).text(.mono).foregroundStyle(theme.textMuted).frame(minHeight: 15, alignment: .top)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(day.spokenName)
      }
    }
    .padding(.horizontal, 8)
    .padding(.vertical, 12)
    .card(26)
    .dynamicTypeSize(...DynamicTypeSize.xLarge)
  }
}
