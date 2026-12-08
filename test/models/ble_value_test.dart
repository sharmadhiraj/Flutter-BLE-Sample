import 'package:flutter_ble_sample/models/ble_value.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group("BleValue.fromHex", () {
    test("parses spaced, prefixed and compact hex", () {
      expect(BleValue.fromHex("0A FF").bytes, [10, 255]);
      expect(BleValue.fromHex("0x0a,0xff").bytes, [10, 255]);
      expect(BleValue.fromHex("0aff").bytes, [10, 255]);
    });

    test("rejects odd length, empty and non hex input", () {
      expect(() => BleValue.fromHex("ABC"), throwsFormatException);
      expect(() => BleValue.fromHex(" "), throwsFormatException);
      expect(() => BleValue.fromHex("ZZ"), throwsFormatException);
    });
  });

  test("toHex pads and uppercases", () {
    expect(const BleValue([1, 171]).toHex(), "01 AB");
  });

  test("text round trip", () {
    expect(BleValue.fromText("hi").toText(), "hi");
  });

  test("printableText is null for non printable bytes", () {
    expect(const BleValue([0x48, 0x69]).printableText, "Hi");
    expect(const BleValue([0, 0x4D]).printableText, isNull);
  });
}
