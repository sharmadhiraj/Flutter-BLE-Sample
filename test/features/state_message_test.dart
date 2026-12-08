import 'package:material_ui/material_ui.dart';
import 'package:flutter_ble_sample/widgets/state_message.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets("StateMessage fits a small screen with large text", (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(
            size: Size(320, 640),
            textScaler: TextScaler.linear(1.5),
          ),
          child: Scaffold(
            body: StateMessage(
              icon: Icons.bluetooth_disabled,
              message: "Turn Bluetooth on to scan for devices.",
            ),
          ),
        ),
      ),
    );

    expect(find.text("Turn Bluetooth on to scan for devices."), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
