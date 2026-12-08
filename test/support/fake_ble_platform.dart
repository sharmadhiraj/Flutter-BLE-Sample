import 'dart:async';

import 'package:flutter_blue_plus_platform_interface/flutter_blue_plus_platform_interface.dart';

const fakeDeviceId = DeviceIdentifier("AA:BB:CC:DD:EE:01");
final fakeServiceUuid = Guid("180D");
final fakeCharacteristicUuid = Guid("2A37");
final fakeValue = [0x48, 0x69];

final class FakeBlePlatform extends FlutterBluePlusPlatform {
  final _adapter = StreamController<BmBluetoothAdapterState>.broadcast();
  final _scan = StreamController<BmScanResponse>.broadcast();
  final _connection = StreamController<BmConnectionStateResponse>.broadcast();
  final _services = StreamController<BmDiscoverServicesResult>.broadcast();
  final _received = StreamController<BmCharacteristicData>.broadcast();
  final _written = StreamController<BmCharacteristicData>.broadcast();

  final writtenValues = <List<int>>[];

  @override
  Stream<BmBluetoothAdapterState> get onAdapterStateChanged => _adapter.stream;

  @override
  Stream<BmScanResponse> get onScanResponse => _scan.stream;

  @override
  Stream<BmConnectionStateResponse> get onConnectionStateChanged =>
      _connection.stream;

  @override
  Stream<BmDiscoverServicesResult> get onDiscoveredServices => _services.stream;

  @override
  Stream<BmCharacteristicData> get onCharacteristicReceived => _received.stream;

  @override
  Stream<BmCharacteristicData> get onCharacteristicWritten => _written.stream;

  @override
  Future<bool> isSupported(BmIsSupportedRequest request) async => true;

  @override
  Future<BmBluetoothAdapterState> getAdapterState(
    BmBluetoothAdapterStateRequest request,
  ) async => BmBluetoothAdapterState(adapterState: BmAdapterStateEnum.on);

  @override
  Future<bool> setOptions(BmSetOptionsRequest request) async => true;

  @override
  Future<bool> setLogLevel(BmSetLogLevelRequest request) async => true;

  @override
  Future<bool> startScan(BmScanSettings request) async {
    Timer.run(
      () => _scan.add(
        BmScanResponse(
          advertisements: [
            BmScanAdvertisement(
              remoteId: fakeDeviceId,
              platformName: "Heart Strap",
              advName: "Heart Strap",
              connectable: true,
              txPowerLevel: null,
              appearance: null,
              manufacturerData: const {},
              serviceData: const {},
              serviceUuids: [fakeServiceUuid],
              rssi: -52,
            ),
          ],
          success: true,
          errorCode: 0,
          errorString: "",
        ),
      ),
    );
    return true;
  }

  @override
  Future<bool> stopScan(BmStopScanRequest request) async => true;

  @override
  Future<bool> connect(BmConnectRequest request) async {
    Timer.run(
      () => _connection.add(
        BmConnectionStateResponse(
          remoteId: request.remoteId,
          connectionState: BmConnectionStateEnum.connected,
          disconnectReasonCode: null,
          disconnectReasonString: null,
        ),
      ),
    );
    return true;
  }

  @override
  Future<bool> disconnect(BmDisconnectRequest request) async {
    Timer.run(
      () => _connection.add(
        BmConnectionStateResponse(
          remoteId: request.remoteId,
          connectionState: BmConnectionStateEnum.disconnected,
          disconnectReasonCode: null,
          disconnectReasonString: null,
        ),
      ),
    );
    return true;
  }

  @override
  Future<bool> discoverServices(BmDiscoverServicesRequest request) async {
    Timer.run(
      () => _services.add(
        BmDiscoverServicesResult(
          remoteId: request.remoteId,
          services: [
            BmBluetoothService(
              remoteId: request.remoteId,
              primaryServiceUuid: null,
              serviceUuid: fakeServiceUuid,
              characteristics: [
                BmBluetoothCharacteristic(
                  remoteId: request.remoteId,
                  primaryServiceUuid: null,
                  serviceUuid: fakeServiceUuid,
                  characteristicUuid: fakeCharacteristicUuid,
                  instanceId: 0,
                  descriptors: const [],
                  properties: BmCharacteristicProperties(
                    broadcast: false,
                    read: true,
                    writeWithoutResponse: false,
                    write: true,
                    notify: false,
                    indicate: false,
                    authenticatedSignedWrites: false,
                    extendedProperties: false,
                    notifyEncryptionRequired: false,
                    indicateEncryptionRequired: false,
                  ),
                ),
              ],
            ),
          ],
          success: true,
          errorCode: 0,
          errorString: "",
        ),
      ),
    );
    return true;
  }

  @override
  Future<bool> readCharacteristic(BmReadCharacteristicRequest request) async {
    Timer.run(() => _received.add(_data(request.remoteId, fakeValue)));
    return true;
  }

  @override
  Future<bool> writeCharacteristic(BmWriteCharacteristicRequest request) async {
    writtenValues.add(request.value);
    Timer.run(() => _written.add(_data(request.remoteId, request.value)));
    return true;
  }

  BmCharacteristicData _data(DeviceIdentifier remoteId, List<int> value) {
    return BmCharacteristicData(
      remoteId: remoteId,
      primaryServiceUuid: null,
      serviceUuid: fakeServiceUuid,
      characteristicUuid: fakeCharacteristicUuid,
      instanceId: 0,
      value: value,
      success: true,
      errorCode: 0,
      errorString: "",
    );
  }
}
