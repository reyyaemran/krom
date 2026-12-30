// swift-tools-version: 5.9
import PackageDescription

// Pay, plan and shift rules. No Apple frameworks, so the tests also run on Linux, which is cheap on GitHub.
let package = Package(
  name: "KromRules",
  platforms: [.iOS(.v17), .macOS(.v14)],
  products: [.library(name: "KromRules", targets: ["KromRules"])],
  targets: [
    .target(name: "KromRules"),
    .testTarget(name: "KromRulesTests", dependencies: ["KromRules"]),
  ]
)
