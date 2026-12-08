import 'package:material_ui/material_ui.dart';
import 'package:flutter_ble_sample/features/device/widgets/characteristic_tile.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class ServiceTile extends StatelessWidget {
  const ServiceTile({required this.service, super.key});

  final BluetoothService service;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        title: Text("Service ${service.serviceUuid.str}"),
        subtitle: Text("${service.characteristics.length} characteristics"),
        children: [
          for (final characteristic in service.characteristics)
            CharacteristicTile(characteristic: characteristic),
        ],
      ),
    );
  }
}
