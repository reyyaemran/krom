import SwiftUI

@main
struct KromApp: App {
  private let launch: LaunchOptions
  @State private var model: AppModel

  init() {
    let launch = LaunchOptions.read()
    self.launch = launch
    _model = State(initialValue: AppModel(launch: launch))
  }

  var body: some Scene {
    WindowGroup {
      RootView(launch: launch).environment(model)
    }
  }
}

/// Picks the screen, the colours and the safe distances.
struct RootView: View {
  let launch: LaunchOptions
  @Environment(AppModel.self) private var model
  /// "light" or "dark" once the person uses the switch in the drawer. Empty follows the phone.
  @AppStorage("appearance") private var appearance = ""

  private var scheme: ColorScheme? {
    if let scheme = launch.scheme { return scheme }
    switch appearance {
    case "dark": return .dark
    case "light": return .light
    default: return nil
    }
  }

  var body: some View {
    GeometryReader { geo in
      ThemedRoot(appearance: $appearance)
        // The screenshot phone has a smaller status bar than the design phone, so the run uses the design's number.
        .environment(\.metrics, ScreenMetrics(
          safeTop: launch.screen == nil ? geo.safeAreaInsets.top : ScreenMetrics.designTop,
          size: CGSize(width: geo.size.width, height: geo.size.height + geo.safeAreaInsets.top + geo.safeAreaInsets.bottom)))
        .ignoresSafeArea()
    }
    .preferredColorScheme(scheme)
  }
}

/// Reads the colour scheme after `preferredColorScheme` has set it.
private struct ThemedRoot: View {
  @Binding var appearance: String
  @Environment(AppModel.self) private var model
  @Environment(\.colorScheme) private var colorScheme

  var body: some View {
    let theme = colorScheme == .dark ? KromTheme.dark : KromTheme.light
    Group {
      switch model.screen {
      case .welcome: WelcomeScreen()
      case .staff: StaffHome(appearance: $appearance)
      }
    }
    .foregroundStyle(theme.text)
    .environment(\.theme, theme)
  }
}
