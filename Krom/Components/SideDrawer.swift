import SwiftUI

/// The page slides 308 points right and uncovers the profile behind it. It is never a floating panel.
struct SideDrawer<Menu: View, Page: View>: View {
  @Binding var isOpen: Bool
  @ViewBuilder let menu: Menu
  @ViewBuilder let page: Page
  @Environment(\.theme) private var theme
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @GestureState var drag: CGFloat = 0

  private var offset: CGFloat {
    min(max(0, (isOpen ? Space.drawerWidth : 0) + drag), Space.drawerWidth)
  }

  var body: some View {
    let shape = RoundedRectangle(cornerRadius: offset > 0 ? Radius.screen : 0, style: .circular)
    ZStack(alignment: .leading) {
      PageBackground()

      menu
        .frame(width: Space.drawerWidth)
        .accessibilityHidden(!isOpen)

      page
        .accessibilityHidden(isOpen)
        .background { PageBackground() }
        .clipShape(shape)
        .overlay { if isOpen { closeArea(shape) } }
        .background {
          if offset > 0 {
            Surface(fill: nil, shades: [Shade(-18, 0, 50, -8, 0x66000000)], radius: Radius.screen)
              .overlay {
                RoundedRectangle(cornerRadius: Radius.screen + 1, style: .circular)
                  .strokeBorder(theme.line, lineWidth: 1)
                  .padding(-1)
              }
          }
        }
        .offset(x: offset)
    }
    .animation(reduceMotion ? nil : Motion.drawer, value: isOpen)
    .animation(reduceMotion ? nil : Motion.drawer, value: drag == 0)
    .accessibilityAction(.escape) { isOpen = false }
  }

  private func closeArea(_ shape: RoundedRectangle) -> some View {
    shape
      .fill(.black.opacity(0.05))
      .contentShape(Rectangle())
      .onTapGesture { isOpen = false }
      .gesture(
        DragGesture(minimumDistance: 10)
          .updating($drag) { value, state, _ in state = min(0, value.translation.width) }
          .onEnded { value in if value.predictedEndTranslation.width < -90 { isOpen = false } }
      )
      .accessibilityElement()
      .accessibilityLabel("Close profile")
      .accessibilityAddTraits(.isButton)
      .accessibilityAction { isOpen = false }
  }
}
