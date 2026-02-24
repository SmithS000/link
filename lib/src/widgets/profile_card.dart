import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  final String image;
  final String username;
  final VoidCallback onTap;

  const ProfileCard({
    super.key,
    required this.username,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          minVerticalPadding: 20,

          leading: Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.fitHeight,
              ),
              shape: BoxShape.circle,
            ),
          ),
          title: Text(username),
          trailing: IconButton(
            icon: Icon(Icons.settings),
            onPressed: onTap
            
          ),
        ),
      ],
    );
  }
}
