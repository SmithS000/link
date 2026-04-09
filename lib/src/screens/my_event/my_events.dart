import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:link/src/screens/eventDetails/event_details_page.dart';
import 'package:link/src/screens/profile/profile_page.dart';
import 'package:provider/provider.dart';

import 'package:link/src/provider/bookmark_provider.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/provider/user_provider.dart';
import 'package:link/src/models/bookmark_model.dart';
import 'package:link/src/models/event_model.dart';

class MyEvents extends StatefulWidget {
  const MyEvents({super.key});

  @override
  State<MyEvents> createState() => _MyEventsState();
}

class _MyEventsState extends State<MyEvents> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final profile = context.read<ProfileProvider>();
      final user = profile.userProfile;

      if (user != null) {
        context.read<BookmarkProvider>().loadBookmarks(user.id!);
      }

      context.read<EventProvider>().fetchEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bookmarkProvider = context.watch<BookmarkProvider>();
    final eventProvider = context.watch<EventProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFFCF4FF),
      appBar: AppBar(
        title: const Text("Saved Events"),
        backgroundColor: const Color(0xFFFCF4FF),
        elevation: 0,
      ),
      body: Builder(
        builder: (_) {
          if (bookmarkProvider.loading || eventProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (bookmarkProvider.error != null) {
            return Center(child: Text("Error: ${bookmarkProvider.error}"));
          }

          if (bookmarkProvider.bookmarks.isEmpty) {
            return const Center(child: Text("No saved events yet."));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: bookmarkProvider.bookmarks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 20),
            itemBuilder: (context, index) {
              final Bookmark bm = bookmarkProvider.bookmarks[index];

              return _buildEventCard(context, bm);
            },
          );
        },
      ),
    );
  }

  Widget _buildEventCard(BuildContext context, Bookmark bm) {
    final bookmarkProvider = context.read<BookmarkProvider>();
    final events = context.watch<EventProvider>().allEvents;
    final user = context.read<ProfileProvider>().userProfile;

    EventModel? event;
    try {
      event = events.firstWhere((e) => e.id == bm.eventId);
    } catch (_) {
      event = null;
    }

    if (event == null) {
      return const SizedBox();
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: _buildImage(event.imageUrl),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  " ${DateFormat('MMM d').format(DateTime.parse(event.startDateTime))}",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  event.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        event.location,
                        style: const TextStyle(fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () async {
                        if (user != null) {
                          await bookmarkProvider.deleteBookmark(
                            bm.id,
                            user.id!,
                          );
                        }
                      },
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                        size: 16,
                      ),
                      label: const Text(
                        "cancel",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          "/details",
                          arguments: EventDetailsPage(event: event!),
                        );
                      },
                      child: const Text("Details"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildImage(String? path) {
  if (path == null || path.isEmpty) {
    return Image.asset("assets/party1.webp", fit: BoxFit.cover);
  }

  // LOCAL FILE
  if (path.startsWith('/')) {
    return Image.file(File(path), fit: BoxFit.cover);
  }

  // NETWORK IMAGE
  if (path.startsWith('http')) {
    return Image.network(path, fit: BoxFit.cover);
  }

  // ASSET (fallback)
  return Image.asset(path, fit: BoxFit.cover);
}
