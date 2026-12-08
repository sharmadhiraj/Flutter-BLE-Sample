# Flutter BLE Sample

A small, readable Flutter app that shows the whole Bluetooth Low Energy flow with
[flutter_blue_plus](https://pub.dev/packages/flutter_blue_plus): scan, connect, discover services,
then read, write and subscribe to characteristics. It uses no other packages, so the BLE code is
easy to copy into your own app.

![Demo of scanning, connecting, reading, writing and notifications](docs/demo.gif)

The recording uses a simulated heart rate strap.

## Features

- [x] Scan for devices with name, RSSI and connectable state, sorted by signal strength
- [x] Start and stop scanning
- [x] Connect and disconnect with live connection state
- [x] Browse services and characteristics with their properties
- [x] Read a characteristic value (hex and text)
- [x] Write a characteristic value (hex or text)
- [x] Subscribe to notifications and indications
- [x] Handles Bluetooth off and unsupported devices

## Project layout

```
lib/
  main.dart                          app and theme
  models/ble_value.dart              bytes to and from hex or text
  features/scan/                     scan screen and device tile
  features/device/                   services, characteristics, read, write, notify
  widgets/                           shared state message and error snack bar
```

## Run

```
flutter pub get
flutter run
```

Use a real device: simulators and emulators have no Bluetooth radio.

## Permissions

- Android: `BLUETOOTH_SCAN` (declared never for location) and `BLUETOOTH_CONNECT` on Android 12+,
  with legacy permissions for older versions, in `android/app/src/main/AndroidManifest.xml`.
- iOS: `NSBluetoothAlwaysUsageDescription` in `ios/Runner/Info.plist`.

## Requirements

Flutter 3.47 or newer (Dart 3.13).

## License note

flutter_blue_plus needs a license value when connecting. This sample passes `License.nonprofit`
(personal, nonprofit and educational use). Commercial apps need a commercial license: see the
[flutter_blue_plus license](https://pub.dev/packages/flutter_blue_plus).

## Changelog

See [CHANGELOG.md](CHANGELOG.md).
