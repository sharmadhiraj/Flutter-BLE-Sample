import 'package:flutter/material.dart';
import 'package:flutter_ble_sample/main.dart';
import 'package:flutter_blue_plus_platform_interface/flutter_blue_plus_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_ble_platform.dart';

void main() {
  testWidgets("scan, connect, discover, read and write", (tester) async {
    final platform = FakeBlePlatform();
    FlutterBluePlusPlatform.instance = platform;

    await tester.pumpWidget(const FlutterBleSampleApp());
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text("Heart Strap"), findsOneWidget);
    expect(find.textContaining("-52 dBm"), findsOneWidget);

    await tester.tap(find.text("Connect"));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text("Disconnect"), findsOneWidget);

    await tester.tap(find.text("Heart Strap"));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text("Service ${fakeServiceUuid.str}"), findsOneWidget);

    await tester.tap(find.textContaining("Service"));
    await tester.pumpAndSettle();
    expect(find.text("read, write"), findsOneWidget);

    await tester.tap(find.text("Read"));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.textContaining("48 69"), findsOneWidget);
    expect(find.textContaining("(Hi)"), findsOneWidget);

    await tester.tap(find.text("Write"));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), "0A FF");
    await tester.tap(find.text("Send"));
    await tester.pumpAndSettle();
    expect(platform.writtenValues, [
      [10, 255],
    ]);
  });
}
