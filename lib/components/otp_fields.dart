import 'package:flutter/material.dart';

class OtpFields extends StatefulWidget {
  final int length;
  final void Function(String) onCompleted;
  final String? errorText;
  const OtpFields({super.key, required this.length, required this.onCompleted, this.errorText});

  @override
  State<OtpFields> createState() => _OtpFieldsState();
}

class _OtpFieldsState extends State<OtpFields> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _nodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _nodes = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final c in _controllers) { c.dispose(); }
    for (final n in _nodes) { n.dispose(); }
    super.dispose();
  }

  void _collectAndSubmit() {
    final code = _controllers.map((c) => c.text).join();
    if (code.length == widget.length) {
      widget.onCompleted(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(widget.length, (i) {
            return SizedBox(
              width: 44,
              child: TextField(
                controller: _controllers[i],
                focusNode: _nodes[i],
                maxLength: 1,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(counterText: ''),
                onChanged: (v) {
                  if (v.isNotEmpty && i < widget.length - 1) {
                    _nodes[i + 1].requestFocus();
                  }
                  if (v.isEmpty && i > 0) {
                    _nodes[i - 1].requestFocus();
                  }
                  _collectAndSubmit();
                },
              ),
            );
          }),
        ),
        if (widget.errorText != null) ...[
          const SizedBox(height: 8),
          Text(widget.errorText!, style: TextStyle(color: cs.error)),
        ],
      ],
    );
  }
}
