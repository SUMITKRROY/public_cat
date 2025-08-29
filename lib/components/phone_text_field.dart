import 'package:flutter/material.dart';

class PhoneTextField extends StatelessWidget {
  final String hint;
  final void Function(String) onChanged;
  final String? errorText;
  final String? initialValue;

  const PhoneTextField({
    super.key,
    required this.hint,
    required this.onChanged,
    this.errorText,
    this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        hintText: hint,
        prefixText: '+',
        errorText: errorText,
      ),
      onChanged: onChanged,
    );
  }
}
