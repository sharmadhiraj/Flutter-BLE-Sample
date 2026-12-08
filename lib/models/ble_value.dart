import 'dart:convert';

class BleValue {
  const BleValue(this.bytes);

  factory BleValue.fromText(String text) => BleValue(utf8.encode(text));

  /// Accepts "0A FF", "0aff" or "0x0A 0xFF". Throws [FormatException] when invalid.
  factory BleValue.fromHex(String hex) {
    final digits = hex.replaceAll(RegExp(r"0x|\s|,", caseSensitive: false), "");
    if (digits.isEmpty || digits.length.isOdd) {
      throw const FormatException("Hex needs an even number of digits");
    }
    final bytes = <int>[];
    for (var i = 0; i < digits.length; i += 2) {
      final byte = int.tryParse(digits.substring(i, i + 2), radix: 16);
      if (byte == null) {
        throw FormatException("Not a hex value: ${digits.substring(i, i + 2)}");
      }
      bytes.add(byte);
    }
    return BleValue(bytes);
  }

  final List<int> bytes;

  bool get isEmpty => bytes.isEmpty;

  String toHex() => bytes
      .map((byte) => byte.toRadixString(16).padLeft(2, "0").toUpperCase())
      .join(" ");

  String toText() => utf8.decode(bytes, allowMalformed: true);
}
