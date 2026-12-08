// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Bagira",
    platforms: [.macOS(.v15)],
    targets: [
        .executableTarget(
            name: "Bagira",
            path: "Sources/Bagira",
            linkerSettings: [
                // Embed Info.plist (TCC usage strings + bundle identity)
                // into the bare executable.
                .unsafeFlags([
                    "-Xlinker", "-sectcreate",
                    "-Xlinker", "__TEXT",
                    "-Xlinker", "__info_plist",
                    "-Xlinker", "Info.plist",
                ])
            ]
        )
    ]
)
