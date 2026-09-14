// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "blufi_plugin",
    platforms: [.iOS("13.0")],
    products: [
        .library(name: "blufi-plugin", targets: ["blufi_plugin"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/krzyzanowskim/OpenSSL-Package.git", exact: "3.6.3000")
    ],
    targets: [
        .target(
            name: "blufi_plugin",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "OpenSSL", package: "OpenSSL-Package")
            ],
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include/blufi_plugin"),
                .headerSearchPath("BlufiLibrary"),
                .headerSearchPath("BlufiLibrary/Data"),
                .headerSearchPath("BlufiLibrary/Security"),
                .headerSearchPath("ESPAPPResources")
            ],
            linkerSettings: [
                .linkedFramework("CoreBluetooth"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("SystemConfiguration")
            ]
        )
    ]
)
