# Flutter BLE Sample

Sample app for flutter_blue_plus. Keep it BLE-only: no extra state-management or storage packages.

- Layout: `lib/models/`, `lib/features/<area>/`, `lib/widgets/`.
- Checks: `dart format lib test`, `flutter analyze`, `flutter test`.
- Android keeps `android.builtInKotlin=false` and `android.newDsl=false` (Flutter 3.47 Gradle plugin needs both).
