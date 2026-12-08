import 'package:material_ui/material_ui.dart';
import 'package:flutter_ble_sample/widgets/error_snack_bar.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class DeviceTile extends StatelessWidget {
  const DeviceTile({required this.result, required this.onOpen, super.key});

  final ScanResult result;
  final VoidCallback onOpen;

  BluetoothDevice get _device => result.device;

  String get _title {
    final String name = result.advertisementData.advName;
    return name.isEmpty ? "Unknown device" : name;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BluetoothConnectionState>(
      stream: _device.connectionState,
      initialData: BluetoothConnectionState.disconnected,
      builder: (context, snapshot) {
        final isConnected = snapshot.data == BluetoothConnectionState.connected;
        return Card(
          child: ListTile(
            title: Text(_title),
            subtitle: Text("${_device.remoteId.str}\nRSSI ${result.rssi} dBm"),
            isThreeLine: true,
            onTap: isConnected ? onOpen : null,
            trailing: _buildConnectButton(context, isConnected),
          ),
        );
      },
    );
  }

  Widget _buildConnectButton(BuildContext context, bool isConnected) {
    final bool isConnectable = result.advertisementData.connectable;
    return Semantics(
      button: true,
      label: "${isConnected ? "Disconnect" : "Connect"} $_title",
      child: FilledButton.tonal(
        onPressed: isConnected || isConnectable
            ? () => _toggleConnection(context, isConnected)
            : null,
        child: Text(isConnected ? "Disconnect" : "Connect"),
      ),
    );
  }

  Future<void> _toggleConnection(BuildContext context, bool isConnected) async {
    try {
      if (isConnected) {
        await _device.disconnect();
      } else {
        await _device.connect(license: License.nonprofit);
      }
    } on Object catch (error) {
      if (context.mounted) {
        showErrorSnackBar(context, error);
      }
    }
  }
}
