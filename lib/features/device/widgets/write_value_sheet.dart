import 'package:material_ui/material_ui.dart';
import 'package:flutter_ble_sample/models/ble_value.dart';

Future<BleValue?> showWriteValueSheet(BuildContext context) {
  return showModalBottomSheet<BleValue>(
    context: context,
    isScrollControlled: true,
    builder: (_) => const _WriteValueSheet(),
  );
}

class _WriteValueSheet extends StatefulWidget {
  const _WriteValueSheet();

  @override
  State<_WriteValueSheet> createState() => _WriteValueSheetState();
}

class _WriteValueSheetState extends State<_WriteValueSheet> {
  final _controller = TextEditingController();
  bool _isHex = true;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    try {
      final String text = _controller.text;
      Navigator.pop(
        context,
        _isHex ? BleValue.fromHex(text) : BleValue.fromText(text),
      );
    } on FormatException catch (error) {
      setState(() => _error = error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          _buildFormatToggle(),
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: InputDecoration(
              labelText: _isHex ? "Hex bytes, e.g. 0A FF" : "Text",
              errorText: _error,
            ),
            onSubmitted: (_) => _submit(),
          ),
          Semantics(
            button: true,
            label: "Send value",
            child: FilledButton(onPressed: _submit, child: const Text("Send")),
          ),
        ],
      ),
    );
  }

  Widget _buildFormatToggle() {
    return SegmentedButton<bool>(
      segments: const [
        ButtonSegment(value: true, label: Text("Hex")),
        ButtonSegment(value: false, label: Text("Text")),
      ],
      selected: {_isHex},
      onSelectionChanged: (selection) => setState(() {
        _isHex = selection.first;
        _error = null;
      }),
    );
  }
}
