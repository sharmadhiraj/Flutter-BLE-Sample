import 'package:material_ui/material_ui.dart';
import 'package:flutter_ble_sample/features/scan/scan_screen.dart';

void main() {
  runApp(const FlutterBleSampleApp());
}

class FlutterBleSampleApp extends StatelessWidget {
  const FlutterBleSampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter BLE Sample",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.dark,
        ),
      ),
      home: const ScanScreen(),
    );
  }
}
