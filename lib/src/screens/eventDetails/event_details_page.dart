import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/widgets/descriptions.dart';
import 'package:link/src/widgets/location_card.dart';
import 'package:link/src/widgets/reminder.dart';
import 'package:link/src/widgets/settingSections.dart';

class EventDetailsPage extends StatelessWidget {
  final EventModel event;

  const EventDetailsPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    // Kinetic Curator Palette Colors
    const Color kPrimary = Color(0xFF4A40E0);
    const Color kSecondaryFixed = Color(0xFF89F5E7);
    const Color kSurface = Color(0xFFF4F6FF);
    const Color kOnSurface = Color(0xFF203044);
    const Color kOnSurfaceVariant = Color(0xFF4D5D73);

    final size = MediaQuery.sizeOf(context);
    final DateTime eventDate = DateTime.parse(event.startDateTime);

    return Scaffold(
      backgroundColor: kSurface,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Hero Header with Gradient Overlay
              SliverAppBar(
                expandedHeight: size.height * 0.45,
                automaticallyImplyLeading: false,
                backgroundColor: kSurface,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      _buildImage(event.imageUrl),
                      // Hero Overlay Gradient
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black87],
                            stops: [0.6, 1.0],
                          ),
                        ),
                      ),
                      // Bottom Overlay Content (Title & Price)
                      Positioned(
                        bottom: 40,
                        left: 20,
                        right: 20,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const SizedBox(height: 4),
                                  Text(
                                    event.title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 28,
                                      fontWeight: FontWeight.w800,
                                      fontFamily: 'Manrope',
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.location_on,
                                        color: Colors.white70,
                                        size: 14,
                                      ),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          event.location,
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 5),
                            if ((event.price ?? 0) > 0)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: kPrimary,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: kPrimary.withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      "\$${event.price}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Info Container
              SliverToBoxAdapter(
                child: Container(
                  transform: Matrix4.translationValues(0, -30, 0),
                  decoration: const BoxDecoration(
                    color: kSurface,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 32,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Row: Date & Action
                        Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: kPrimary.withOpacity(0.1),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    DateFormat(
                                      'MMM',
                                    ).format(eventDate).toUpperCase(),
                                    style: const TextStyle(
                                      color: kPrimary,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    DateFormat('d').format(eventDate),
                                    style: const TextStyle(
                                      color: kPrimary,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    DateFormat('MMM d, yyyy').format(eventDate),
                                    style: const TextStyle(
                                      color: kOnSurface,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton.filledTonal(
                              onPressed: () => _showBottomPopup(context, event),
                              icon: const Icon(
                                Icons.calendar_month_outlined,
                                color: kPrimary,
                              ),
                              style: IconButton.styleFrom(
                                backgroundColor: kPrimary.withOpacity(0.1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                minimumSize: const Size(48, 48),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),

                        // Description
                        const Text(
                          "Description",
                          style: TextStyle(
                            color: kOnSurface,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),

                        ),
                        const SizedBox(height: 12),

                        ExpandableText(text: event.description ??  "No description available"),
                       
                        const SizedBox(height: 32),

                        // Location Card
                        const Text(
                          "Location",
                          style: TextStyle(
                            color: kOnSurface,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        LocationCard(event: event),
                        const SizedBox(height: 100), // Space for bottom nav
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Top Navigation Overlay
          Positioned(
            top: MediaQuery.paddingOf(context).top + 10,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FloatingActionButton.small(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back_ios),
                ),
                const Text(
                  "Event Details",
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                FloatingActionButton.small(onPressed: (){}, child: Icon(Icons.share)),
              ],
            ),
          ),

          // Bottom Purchase Navigation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                bottom: MediaQuery.paddingOf(context).bottom + 12,
                top: 12,
                left: 24,
                right: 24,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: kOnSurface.withOpacity(0.06),
                    blurRadius: 40,
                    offset: const Offset(0, -20),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showBottomPopup(BuildContext context, EventModel event) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      useSafeArea: true,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 50.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FloatingActionButton(
                        mini: true,
                        onPressed: () => Navigator.pop(context),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Icon(Icons.close),
                      ),
                      Text(
                        "Set Reminder",
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      FloatingActionButton(
                        mini: true,
                        onPressed: () {},
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Icon(Icons.check),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Settingsections(
                    title: "",
                    children: [Reminder(eventModel: event)],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

  Widget _buildImage(String? path) {
    if (path == null || path.isEmpty) {
      return Image.asset("assets/party1.webp", fit: BoxFit.cover);
    }
    if (path.startsWith('/')) return Image.file(File(path), fit: BoxFit.cover);
    if (path.startsWith('http')) return Image.network(path, fit: BoxFit.cover);
    return Image.asset(path, fit: BoxFit.cover);
  }

