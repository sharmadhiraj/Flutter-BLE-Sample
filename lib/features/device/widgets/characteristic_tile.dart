import 'package:flutter/material.dart';
import 'package:flutter_ble_sample/features/device/widgets/write_value_sheet.dart';
import 'package:flutter_ble_sample/models/ble_value.dart';
import 'package:flutter_ble_sample/widgets/error_snack_bar.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class CharacteristicTile extends StatefulWidget {
  const CharacteristicTile({required this.characteristic, super.key});

  final BluetoothCharacteristic characteristic;

  @override
  State<CharacteristicTile> createState() => _CharacteristicTileState();
}

class _CharacteristicTileState extends State<CharacteristicTile> {
  BluetoothCharacteristic get characteristic => widget.characteristic;

  CharacteristicProperties get _properties => characteristic.properties;

  bool get _canNotify => _properties.notify || _properties.indicate;

  bool get _canWrite => _properties.write || _properties.writeWithoutResponse;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(characteristic.characteristicUuid.str),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_propertyNames.join(", ")),
          _buildValue(),
          _buildActions(context),
        ],
      ),
    );
  }

  List<String> get _propertyNames => [
    if (_properties.read) "read",
    if (_properties.write) "write",
    if (_properties.writeWithoutResponse) "write without response",
    if (_properties.notify) "notify",
    if (_properties.indicate) "indicate",
  ];

  Widget _buildValue() {
    return StreamBuilder<List<int>>(
      stream: characteristic.lastValueStream,
      initialData: characteristic.lastValue,
      builder: (context, snapshot) {
        final value = BleValue(snapshot.data ?? const []);
        if (value.isEmpty) {
          return const Text("No value yet");
        }
        return Text("${value.toHex()}  (${value.toText()})");
      },
    );
  }

  Widget _buildActions(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        if (_properties.read)
          _buildAction("Read", () => _run(context, characteristic.read)),
        if (_canWrite) _buildAction("Write", () => _write(context)),
        if (_canNotify) _buildNotifySwitch(context),
      ],
    );
  }

  Widget _buildAction(String label, VoidCallback onPressed) {
    return Semantics(
      button: true,
      label: "$label ${characteristic.characteristicUuid.str}",
      child: TextButton(onPressed: onPressed, child: Text(label)),
    );
  }

  Widget _buildNotifySwitch(BuildContext context) {
    return StreamBuilder<List<int>>(
      stream: characteristic.lastValueStream,
      builder: (context, _) => Semantics(
        label: "Notify ${characteristic.characteristicUuid.str}",
        child: Switch(
          value: characteristic.isNotifying,
          onChanged: (enabled) =>
              _run(context, () => characteristic.setNotifyValue(enabled)),
        ),
      ),
    );
  }

  Future<void> _write(BuildContext context) async {
    final value = await showWriteValueSheet(context);
    if (value == null || !context.mounted) {
      return;
    }
    await _run(
      context,
      () => characteristic.write(
        value.bytes,
        withoutResponse: !_properties.write && _properties.writeWithoutResponse,
      ),
    );
  }

  Future<void> _run(
    BuildContext context,
    Future<Object?> Function() action,
  ) async {
    try {
      await action();
    } on Object catch (error) {
      if (context.mounted) {
        showErrorSnackBar(context, error);
      }
    }
  }
}
