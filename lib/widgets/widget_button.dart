import 'package:flutter/material.dart';

class WidgetButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const WidgetButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      child: Text(label, style: const TextStyle(fontSize: 20)),
    );
  }
}
