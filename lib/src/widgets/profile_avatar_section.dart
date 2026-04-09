
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:link/src/provider/user_provider.dart';

class ProfileAvatarSection extends StatelessWidget {
  final ProfileProvider provider;
  const ProfileAvatarSection({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final imageUrl = provider.userProfile?.profileImageUrl;

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: 60,
          backgroundImage: imageUrl != null && imageUrl.isNotEmpty
              ? (imageUrl.startsWith('http')
                    ? NetworkImage(imageUrl)
                    : FileImage(File(imageUrl)) as ImageProvider)
              : null,
        ),
        GestureDetector(
          onTap: () => provider.pickProfileImage(),
          child: Container(
            height: 40,
            width: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.edit, size: 18),
          ),
        ),
      ],
    );
  }
}