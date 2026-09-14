# blufi_plugin

Flutter BLE provisioning using [EspBlufiForiOS](https://github.com/EspressifApp/EspBlufiForiOS)
and [EspBlufiForAndroid](https://github.com/EspressifApp/EspBlufiForAndroid).

## iOS installation

The plugin supports Swift Package Manager with Flutter 3.44 or later and Xcode 15
or later. Add `blufi_plugin` to your app's `pubspec.yaml`, then run `flutter pub get`
and build with Flutter. Flutter discovers `ios/blufi_plugin/Package.swift` and
provides its `FlutterFramework` dependency automatically; do not add the package
to Xcode separately.

The native plugin requires iOS 13 or later (your Flutter SDK may require a newer
version). The example targets iOS 15 and uses SwiftPM only. Dart 3 is supported.
Keep `NSBluetoothAlwaysUsageDescription` in your app's `Info.plist`.

OpenSSL 3.6.3000 is resolved through the binary `OpenSSL-Package` dependency,
including arm64 devices and arm64/x86_64 simulators. The bundled legacy OpenSSL
archives have been removed. CocoaPods consumers can still use the podspec, which
uses the same sources and `OpenSSL-Universal` version; run `pod update` to refresh
an existing lockfile.

See Flutter's [SwiftPM integration guide](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-plugin-authors).

## Running the example

```sh
cd example
flutter pub get
flutter build ios --simulator
flutter build ios --release --no-codesign
```

The example references the plugin through Flutter's generated package only.
Adding `ios/blufi_plugin` as another local package in Xcode can cause a package
identity conflict when the checkout directory is named `FlutterBlufi`.

A physical BLE device is needed to verify scanning and provisioning.

## Validation

Run `flutter test` in the root and in `example/`. The iOS example can be built with
the commands above. The native security smoke test checks DH peer agreement,
invalid-key rejection, and AES round trips against the migrated implementation.
After building the example, run it on macOS:

```sh
blufi_openssl="$(pwd)/example/build/ios/SourcePackages/artifacts/openssl-package/OpenSSL/OpenSSL.xcframework/macos-arm64_x86_64"
blufi_sources="$(pwd)/ios/blufi_plugin/Sources/blufi_plugin/BlufiLibrary"
blufi_test_dir="$(mktemp -d)"
xcrun clang -fobjc-arc -Wno-deprecated-declarations \
  -framework Foundation -framework OpenSSL -F "$blufi_openssl" \
  -I "$blufi_sources" -I "$blufi_sources/Security" \
  ios/tests/security_smoke.m "$blufi_sources/Security/BlufiSecurity.m" \
  "$blufi_sources/Security/BlufiDH.m" -o "$blufi_test_dir/security_smoke"
DYLD_FRAMEWORK_PATH="$blufi_openssl" "$blufi_test_dir/security_smoke"
```
