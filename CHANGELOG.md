# Changelog

## 2.0.0

- Added: read, write (hex or text) and notify for characteristics, with value display.
- Added: scan list with name, RSSI and connectable state, sorted by signal, with start and stop.
- Added: live connection state, error snack bars, and Bluetooth off or unsupported states.
- Added: one device screen with expandable services and characteristic properties.
- Added: dark theme, unit and widget tests, GitHub Actions CI.
- Changed: restructured `lib/` into `models/`, `features/` and `widgets/`; removed `util/` and `screens/`.
- Changed: imports moved to `material_ui` (Flutter 3.47 deprecates `material.dart`); lints now follow the flutter_essentials rule set.
- Changed: Material 3 enabled; `License.free` replaced by `License.nonprofit`.
- Changed: requires Flutter 3.47 and Dart 3.13; stricter lints.
- Changed: Android Gradle 9.3.1, AGP 9.1.0, Kotlin 2.4.0, Java 17; Jetifier removed.
- Held back: Android built-in Kotlin and the new AGP DSL, because the Flutter 3.47 Gradle plugin still needs both disabled.
- Changed: iOS uses the UIScene lifecycle and Swift Package Manager instead of CocoaPods (Podfile removed).
- Changed: iOS Info.plist keeps only the Bluetooth usage description (location strings removed).
- Removed: separate Services and Characteristics screens (merged into the device screen).
