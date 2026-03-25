import 'package:flutter/material.dart';

class Switchtiles extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChange;
  final IconData? icon;
  final String? subtitle;

  const Switchtiles({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    required this.value,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          title: Text(title), 
          subtitle: subtitle != null ? Text(subtitle!) : null,
          value: value, 
          onChanged: onChange,
          secondary: Icon(icon),
          ),
      ],
    );
  }
}
