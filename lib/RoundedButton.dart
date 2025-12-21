import 'package:flutter/material.dart';

class RoundedButton extends StatelessWidget {
  RoundedButton({
    required this.title,
    required this.onPressed,
    this.enabled = true,
    this.buttonStyle,
    this.disabledStyle,
    super.key,
  });

  final String title;
  final VoidCallback onPressed;
  final bool enabled;
  final ButtonStyle? buttonStyle;
  final ButtonStyle? disabledStyle;

  @override
  Widget build(BuildContext context) {
    final baseStyle = buttonStyle ?? ElevatedButton.styleFrom();

    final _disabledStyle =
        disabledStyle ??
        baseStyle.copyWith(
          backgroundColor: WidgetStatePropertyAll(Colors.grey[800]),
          foregroundColor: WidgetStatePropertyAll(Colors.grey[600]),
        );

    return ElevatedButton(
      onPressed: enabled
          ? onPressed
          : null, //enabledがfalseならonPressに何が入っていようがnull
      style: enabled ? baseStyle : _disabledStyle,
      child: Text(title),
    );
  }
}
