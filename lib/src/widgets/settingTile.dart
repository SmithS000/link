import 'package:flutter/material.dart';

class Settingtile extends StatelessWidget {
  final String title;
  final String? subTitle;
  final VoidCallback? onTap;
  final Icon? icon;

  const Settingtile({super.key, required this.title, this.subTitle, this.onTap, this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            ListTile(
              leading: icon,
              title: Text(title),
              subtitle: subTitle != null ? Text(subTitle!) : Text(""),
              trailing: IconButton(
                icon: Icon(Icons.arrow_right_sharp),
                onPressed: onTap,
              ),
            ),
            // Divider(height: 23)
          ],
        ),
      ],
    );
  }
}
