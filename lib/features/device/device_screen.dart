import 'package:flutter/material.dart';
import 'package:flutter_ble_sample/features/device/widgets/service_tile.dart';
import 'package:flutter_ble_sample/widgets/error_snack_bar.dart';
import 'package:flutter_ble_sample/widgets/state_message.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class DeviceScreen extends StatefulWidget {
  const DeviceScreen({required this.device, super.key});

  final BluetoothDevice device;

  @override
  State<DeviceScreen> createState() => _DeviceScreenState();
}

class _DeviceScreenState extends State<DeviceScreen> {
  late Future<List<BluetoothService>> _services;

  @override
  void initState() {
    super.initState();
    _services = widget.device.discoverServices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.device.remoteId.str)),
      body: StreamBuilder<BluetoothConnectionState>(
        stream: widget.device.connectionState,
        initialData: BluetoothConnectionState.connected,
        builder: (context, snapshot) {
          if (snapshot.data != BluetoothConnectionState.connected) {
            return const StateMessage(
              icon: Icons.link_off,
              message: "Device disconnected.",
            );
          }
          return _buildServices();
        },
      ),
    );
  }

  Widget _buildServices() {
    return FutureBuilder<List<BluetoothService>>(
      future: _services,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return StateMessage(
            icon: Icons.error_outline,
            message: "Could not read services.\n${snapshot.error}",
            action: FilledButton(onPressed: _retry, child: const Text("Retry")),
          );
        }
        final services = snapshot.data;
        if (services == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView(
          children: [
            for (final service in services) ServiceTile(service: service),
          ],
        );
      },
    );
  }

  void _retry() {
    setState(() => _services = widget.device.discoverServices());
    _services.catchError((Object error) {
      if (mounted) {
        showErrorSnackBar(context, error);
      }
      return <BluetoothService>[];
    });
  }
}
