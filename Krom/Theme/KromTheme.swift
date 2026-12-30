// Every colour, gradient and shadow in the design, in light and dark. The values come from the KromTheme.swift
// file in the Krom design folder. Screens use these names and never type in a colour.
import SwiftUI

struct KromTheme {
  let background: Fill
  let backgroundSolid: Color
  let text: Color
  let textMuted: Color
  let textDim: Color
  let card: Fill
  let cardSolid: Color
  let cardShadow: [Shade]
  let well: Fill
  let wellSolid: Color
  let wellShadow: [Shade]
  let line: Color
  let button: Fill
  let onButton: Color
  let buttonRing: Color
  let accent: Color
  let accentText: Color
  let track: Color
  let switchOff: Color
  let switchOn: Color
  let warning: Color
  let info: Color
  let sheetFill: Color
  let glassFill: Fill
  let glassShadow: [Shade]
  let glassRim: Fill
  let glassSelected: Color
  let glassDarkFill: Fill
  let topFade: Fill
  let bottomFade: Fill
  let accentTop: Color
  let accentBottom: Color
  let late: Color
  let leave: Color
  let leaveSoft: Color
  let accentSoft: Color
  let lateSoft: Color
  let refuse: Color
  let refuseSoft: Color
  let mapLand: Color
  let mapRoad: Color
  let mapPark: Color
  let mapWater: Color

  static let light = KromTheme(
    background: Fill([Stop(0xFFF2F2F2, 0), Stop(0xFFECECEC, 0.55), Stop(0xFFDEDEDE, 1)]),
    backgroundSolid: rgb(0xFFECECEC),
    text: rgb(0xFF262626),
    textMuted: rgb(0xFF646464),
    textDim: rgb(0xFF808080),
    card: Fill([Stop(0xFFFFFFFF, 0), Stop(0xFFF7F7F7, 1)]),
    cardSolid: rgb(0xFFFBFBFB),
    cardShadow: [Shade(0, 1, 0, 0, 0xFFFFFFFF, inset: true), Shade(0, -1, 0, 0, 0x06000000, inset: true), Shade(0, 1, 2, 0, 0x0D000000), Shade(0, 10, 22, -8, 0x21000000)],
    well: Fill([Stop(0xFFE9E9E9, 0), Stop(0xFFF3F3F3, 1)]),
    wellSolid: rgb(0xFFE6E6E6),
    wellShadow: [Shade(0, 1, 2, 0, 0x17000000, inset: true), Shade(0, 1, 0, 0, 0xFFFFFFFF)],
    line: rgb(0x17000000),
    button: Fill([Stop(0xFF3A3A3A, 0), Stop(0xFF222222, 1)]),
    onButton: rgb(0xFFFFFFFF),
    buttonRing: rgb(0x13000000),
    accent: rgb(0xFF0E7672),
    accentText: rgb(0xFF0E7672),
    track: rgb(0xFFD0D0D0),
    switchOff: rgb(0xFFCACACA),
    switchOn: rgb(0xFF34C759),
    warning: rgb(0xFFFF9500),
    info: rgb(0xFF007AFF),
    sheetFill: rgb(0xBDF8F8F8),
    glassFill: Fill([Stop(0x85FFFFFF, 0), Stop(0x42FFFFFF, 1)]),
    glassShadow: [Shade(0, 0, 10, 0, 0x8CFFFFFF, inset: true), Shade(0, -6, 12, -8, 0x1A000000, inset: true), Shade(0, 0, 0, 0.5, 0x12000000), Shade(0, 10, 28, -6, 0x33000000), Shade(0, 2, 6, 0, 0x0D000000)],
    glassRim: Fill([Stop(0xFFFFFFFF, 0), Stop(0x26FFFFFF, 0.32), Stop(0x1AFFFFFF, 0.62), Stop(0xF2FFFFFF, 1)], diagonal: true),
    glassSelected: rgb(0x13000000),
    glassDarkFill: Fill([Stop(0xE02E2E32, 0), Stop(0xD6141416, 1)]),
    topFade: Fill([Stop(0xF5F2F2F2, 0.3), Stop(0xB8F2F2F2, 0.68), Stop(0x00F2F2F2, 1)]),
    bottomFade: Fill([Stop(0x00DEDEDE, 0), Stop(0x99DEDEDE, 0.55), Stop(0xF7DEDEDE, 0.88)]),
    accentTop: rgb(0xFF23A39B),
    accentBottom: rgb(0xFF0E7672),
    late: rgb(0xFFB25309),
    leave: rgb(0xFF5B4BC4),
    leaveSoft: rgb(0x215B4BC4),
    accentSoft: rgb(0x1F0E7672),
    lateSoft: rgb(0x24C8640A),
    refuse: rgb(0xFFB3352B),
    refuseSoft: rgb(0x1FB3352B),
    mapLand: rgb(0xFFE3E6E3),
    mapRoad: rgb(0xFFFFFFFF),
    mapPark: rgb(0xFFCFE3CF),
    mapWater: rgb(0xFFC6DDEA))

  static let dark = KromTheme(
    background: Fill([Stop(0xFF232323, 0), Stop(0xFF1B1B1B, 0.55), Stop(0xFF121212, 1)]),
    backgroundSolid: rgb(0xFF1B1B1B),
    text: rgb(0xFFF2F2F2),
    textMuted: rgb(0xFFA6A6A6),
    textDim: rgb(0xFF8A8A8A),
    card: Fill([Stop(0xFF343434, 0), Stop(0xFF2A2A2A, 1)]),
    cardSolid: rgb(0xFF2E2E2E),
    cardShadow: [Shade(0, 1, 0, 0, 0x1AFFFFFF, inset: true), Shade(0, 1, 2, 0, 0x66000000), Shade(0, 12, 24, -8, 0x99000000)],
    well: Fill([Stop(0xFF1E1E1E, 0), Stop(0xFF282828, 1)]),
    wellSolid: rgb(0xFF1E1E1E),
    wellShadow: [Shade(0, 1, 3, 0, 0x80000000, inset: true), Shade(0, 1, 0, 0, 0x0FFFFFFF)],
    line: rgb(0x1AFFFFFF),
    button: Fill([Stop(0xFFFFFFFF, 0), Stop(0xFFDADADA, 1)]),
    onButton: rgb(0xFF1E1E1E),
    buttonRing: rgb(0x1AFFFFFF),
    accent: rgb(0xFF55CFC5),
    accentText: rgb(0xFF55CFC5),
    track: rgb(0xFF454545),
    switchOff: rgb(0xFF4E4E4E),
    switchOn: rgb(0xFF30D158),
    warning: rgb(0xFFFF9F0A),
    info: rgb(0xFF0A84FF),
    sheetFill: rgb(0xB8323236),
    glassFill: Fill([Stop(0x5778787E, 0), Stop(0x4246464C, 1)]),
    glassShadow: [Shade(0, 0, 10, 0, 0x0FFFFFFF, inset: true), Shade(0, 0, 0, 0.5, 0x80000000), Shade(0, 12, 30, -6, 0x99000000)],
    glassRim: Fill([Stop(0x9EFFFFFF, 0), Stop(0x14FFFFFF, 0.32), Stop(0x0DFFFFFF, 0.62), Stop(0x6BFFFFFF, 1)], diagonal: true),
    glassSelected: rgb(0x26FFFFFF),
    glassDarkFill: Fill([Stop(0xEBFFFFFF, 0), Stop(0xD1E2E2E6, 1)]),
    topFade: Fill([Stop(0xF5222222, 0.3), Stop(0xB2222222, 0.68), Stop(0x00222222, 1)]),
    bottomFade: Fill([Stop(0x00121212, 0), Stop(0x99121212, 0.55), Stop(0xF7121212, 0.88)]),
    accentTop: rgb(0xFF7BE3DA),
    accentBottom: rgb(0xFF35B3A9),
    late: rgb(0xFFFFB35C),
    leave: rgb(0xFFADA1FF),
    leaveSoft: rgb(0x33ADA1FF),
    accentSoft: rgb(0x2E55CFC5),
    lateSoft: rgb(0x2EFFB35C),
    refuse: rgb(0xFFFF9A8F),
    refuseSoft: rgb(0x2EFF9A8F),
    mapLand: rgb(0xFF2C302F),
    mapRoad: rgb(0xFF454A49),
    mapPark: rgb(0xFF2F4336),
    mapWater: rgb(0xFF2C414D))
}

/// 0xAARRGGBB
func rgb(_ v: UInt32) -> Color {
  Color(.sRGB, red: Double((v >> 16) & 255) / 255, green: Double((v >> 8) & 255) / 255,
        blue: Double(v & 255) / 255, opacity: Double(v >> 24) / 255)
}

struct Stop {
  let color: Color
  let at: CGFloat
  init(_ argb: UInt32, _ at: CGFloat) { self.color = rgb(argb); self.at = at }
}

/// A gradient that runs top to bottom, or corner to corner when `diagonal` is true.
struct Fill {
  let stops: [Stop]
  let diagonal: Bool
  init(_ stops: [Stop], diagonal: Bool = false) { self.stops = stops; self.diagonal = diagonal }
  init(solid argb: UInt32) { self.init([Stop(argb, 0), Stop(argb, 1)]) }

  var gradient: Gradient { Gradient(stops: stops.map { Gradient.Stop(color: $0.color, location: $0.at) }) }
  var linear: LinearGradient {
    LinearGradient(gradient: gradient, startPoint: diagonal ? .topLeading : .top, endPoint: diagonal ? .bottomTrailing : .bottom)
  }
}

/// One shadow layer. The numbers are the design's: x, y, blur, spread. A blur of 22 is a sigma of 11.
struct Shade {
  let x: CGFloat, y: CGFloat, blur: CGFloat, spread: CGFloat
  let color: Color
  let inset: Bool
  init(_ x: CGFloat, _ y: CGFloat, _ blur: CGFloat, _ spread: CGFloat, _ argb: UInt32, inset: Bool = false) {
    self.x = x; self.y = y; self.blur = blur; self.spread = spread; self.color = rgb(argb); self.inset = inset
  }
}

private struct ThemeKey: EnvironmentKey { static let defaultValue = KromTheme.light }
extension EnvironmentValues {
  var theme: KromTheme {
    get { self[ThemeKey.self] }
    set { self[ThemeKey.self] = newValue }
  }
}
