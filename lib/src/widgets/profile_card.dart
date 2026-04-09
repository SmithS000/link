import 'dart:io';
import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  final String username;
  final String email;
  final VoidCallback onTap;
  final String imageUrl;

  const ProfileCard({
    super.key,
    required this.username,
    required this.email,
    required this.onTap,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    // Clean local file path if needed
    final String cleanPath = imageUrl.replaceFirst('file://', '');

    ImageProvider? imageProvider;

    if (imageUrl.isNotEmpty) {
      if (imageUrl.startsWith('http')) {
        imageProvider = NetworkImage(imageUrl);
      } else {
        imageProvider = FileImage(File(cleanPath));
      }
    }

    return Column(
      children: [
        SizedBox(
          height: size.height / 6,
          width: double.infinity,
          child: Card(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFF5C5A8B), Color(0xFF765377)],
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 60,
                          backgroundImage: imageProvider,
                          child: imageProvider == null
                              ? const Icon(Icons.person, size: 40)
                              : null,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          softWrap: true,
                          username,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            overflow: TextOverflow.fade,
                          ),
                        ),
                        Text(
                          email,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios_rounded),
                    onPressed: onTap,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
