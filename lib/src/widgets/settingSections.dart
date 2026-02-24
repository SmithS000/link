import 'package:flutter/material.dart';

class Settingsections extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const Settingsections({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final _color = Theme.of(context).colorScheme;


    return Column(
      children: [
        Text(title, style: TextStyle(
          fontWeight: FontWeight.bold,
        )),
        SizedBox(height: 10,),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              _color.primary,
              _color.secondary,
              _color.tertiary
            ]),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: children
          ),
        )
      ],
    );
  }
}
