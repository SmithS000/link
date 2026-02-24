import 'package:flutter/material.dart';

class Switchtiles extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChange;

  const Switchtiles({super.key, required this.title, required this.value, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          title: Text(title),
          value: value, 
          onChanged: onChange
        ),
        const Divider(height: 5,),
      ],
    );
  }
}
