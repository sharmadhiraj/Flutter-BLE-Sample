import 'package:material_ui/material_ui.dart';
import 'package:flutter_ble_sample/features/device/device_screen.dart';
import 'package:flutter_ble_sample/features/scan/widgets/device_tile.dart';
import 'package:flutter_ble_sample/widgets/error_snack_bar.dart';
import 'package:flutter_ble_sample/widgets/state_message.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  static const _scanDuration = Duration(seconds: 15);

  bool _isSupported = true;

  @override
  void initState() {
    super.initState();
    _checkSupport();
  }

  @override
  void dispose() {
    FlutterBluePlus.stopScan();
    super.dispose();
  }

  Future<void> _checkSupport() async {
    final bool isSupported = await FlutterBluePlus.isSupported;
    if (mounted) {
      setState(() => _isSupported = isSupported);
    }
  }

  Future<void> _startScan() async {
    try {
      await FlutterBluePlus.startScan(timeout: _scanDuration);
    } on Object catch (error) {
      if (mounted) {
        showErrorSnackBar(context, error);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter BLE Sample"),
        actions: [_buildScanButton()],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildScanButton() {
    return StreamBuilder<bool>(
      stream: FlutterBluePlus.isScanning,
      initialData: false,
      builder: (context, snapshot) {
        final bool isScanning = snapshot.data ?? false;
        return Semantics(
          button: true,
          label: isScanning ? "Stop scan" : "Start scan",
          child: IconButton(
            tooltip: isScanning ? "Stop scan" : "Start scan",
            icon: Icon(isScanning ? Icons.stop : Icons.refresh),
            onPressed: isScanning ? FlutterBluePlus.stopScan : _startScan,
          ),
        );
      },
    );
  }

  Widget _buildBody() {
    if (!_isSupported) {
      return const StateMessage(
        icon: Icons.bluetooth_disabled,
        message: "Bluetooth Low Energy is not supported on this device.",
      );
    }
    return StreamBuilder<BluetoothAdapterState>(
      stream: FlutterBluePlus.adapterState,
      builder: (context, snapshot) {
        if (snapshot.data != BluetoothAdapterState.on) {
          return const StateMessage(
            icon: Icons.bluetooth_disabled,
            message: "Turn Bluetooth on to scan for devices.",
          );
        }
        return _buildResults();
      },
    );
  }

  Widget _buildResults() {
    return StreamBuilder<List<ScanResult>>(
      stream: FlutterBluePlus.scanResults,
      initialData: FlutterBluePlus.lastScanResults,
      builder: (context, snapshot) {
        final List<ScanResult> results = [...?snapshot.data]
          ..sort((a, b) => b.rssi.compareTo(a.rssi));
        if (results.isEmpty) {
          return StateMessage(
            icon: Icons.bluetooth_searching,
            message: "No devices found yet.",
            action: FilledButton(
              onPressed: _startScan,
              child: const Text("Scan"),
            ),
          );
        }
        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) => DeviceTile(
            result: results[index],
            onOpen: () => _openDevice(results[index].device),
          ),
        );
      },
    );
  }

  void _openDevice(BluetoothDevice device) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => DeviceScreen(device: device)),
    );
  }
}
