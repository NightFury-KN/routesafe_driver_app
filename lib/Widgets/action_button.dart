import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.buttonColor,
    required this.onTap,
    required this.title,
  });
  final Color buttonColor;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(buttonColor),

        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      onPressed: onTap,
      child: Text(title, style: TextStyle(
        foreground: Paint()..color = Colors.black,
      )),
    );
  }
}
