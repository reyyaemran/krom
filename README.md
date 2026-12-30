# Krom for iPhone

Staff check in and out, leave, shifts and pay for small companies in Cambodia. Native iOS, SwiftUI, iOS 17 and later.

| Folder | What is in it |
|---|---|
| `Krom/Theme` | Colours, text styles, shadows and glass from the design |
| `Krom/Components` | Bars, buttons, rows, switch, drawer |
| `Krom/Features` | One file for each screen |
| `Packages/KromRules` | Pay, plan and shift rules, with tests |
| `Design/reference` | The design pictures the app is compared with |
| `scripts` | Checks, screenshots and the comparison |

## See it without a Mac

1. Open a pull request. The **Checks** run starts by itself.
2. Add the label `build-ios` to the pull request. A cloud Mac builds the app and takes screenshots.
3. Open the finished run in the Actions tab. The table shows how close each screen is to the design. The pictures are under **Artifacts**.

The cloud Mac only runs when you ask. It is free while the repository is public, and uses limited monthly minutes once it is private.

## With a Mac

`brew install xcodegen && xcodegen generate && open Krom.xcodeproj`

## Rights

© 2026 the Krom owner. All rights reserved. The code can be read here, but there is no licence to copy or reuse it. Geist and Kantumruy Pro are under the SIL Open Font License, and their licences are in `Krom/Resources/Licences`.
All people, companies and amounts in the app are made up.
