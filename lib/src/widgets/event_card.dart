import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/provider/bookmark_provider.dart';

class EventCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback ontap;
  final int userId;
  final bool isBookmarked;

  const EventCard({
    super.key,
    required this.event,
    required this.ontap,
    required this.userId,
    required this.isBookmarked,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final provider = context.read<BookmarkProvider>();

    return GestureDetector(
      behavior: HitTestBehavior.opaque, 
      onTap: ontap,
      child: Container(
        height: size.height / 4.5,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF32313B).withOpacity(0.12),
              blurRadius: 40,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: Stack(
            children: [
              // Background Image
              _buildImage(event.imageUrl),

          

              // Event Info
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      
                      decoration: BoxDecoration(
                        color: const Color(0xFFFED2FD),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: const Text(
                        "FEATURED",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    Text(
                      event.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.white70, size: 14),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            "${event.location} • ${DateFormat('MMM d').format(DateTime.parse(event.startDateTime))}",
                            maxLines: 2,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 13,
                              overflow: TextOverflow.ellipsis,
                             
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // FAVORITE BUTTON
              Positioned(
                top: 15,
                right: 15,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: () async {
                      if (isBookmarked) {
                        final bookmark = provider.bookmarks.firstWhere(
                          (b) => b.eventId == event.id,
                        );

                        await provider.deleteBookmark(
                          bookmark.id,
                          userId,
                        );
                      } else {
                        await provider.addBookmark(
                          userId,
                          event.id!,
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.black26,
                        shape: BoxShape.circle,
                      ),
                      child: AnimatedScale(
                        scale: isBookmarked ? 1.2 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          isBookmarked
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isBookmarked
                              ? Colors.redAccent
                              : Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildImage(String? path) {
  if (path == null || path.isEmpty) {
    return Image.asset(
      "assets/party1.webp",
      fit: BoxFit.cover,
    );
  }

  // LOCAL FILE
  if (path.startsWith('/')) {
    return Image.file(
      File(path),
      fit: BoxFit.cover,
    );
  }

  // NETWORK IMAGE
  if (path.startsWith('http')) {
    return Image.network(
      path,
      fit: BoxFit.cover,
    );
  }

  // ASSET (fallback)
  return Image.asset(
    path,
    fit: BoxFit.cover,
  );
}