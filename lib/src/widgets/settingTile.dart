import 'package:flutter/material.dart';

class Settingtile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  const Settingtile({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            ListTile(
              title: Text(title),
              subtitle: subtitle != null ? Text(subtitle!) : null,
              trailing: IconButton(
                icon: Icon(Icons.arrow_right_sharp),
                onPressed: onTap,
              ),
            ),
            Divider()
          ],
        ),
      ],
    );
  }
}
