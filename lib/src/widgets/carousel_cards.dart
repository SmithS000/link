import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:link/src/provider/bookmark_provider.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/provider/user_provider.dart';
import 'package:link/src/screens/eventDetails/event_details_page.dart';
import 'package:link/src/widgets/event_card.dart';
import 'package:provider/provider.dart';

class CarouselCards extends StatefulWidget {
  final String selectedCategory;

  const CarouselCards({super.key, required this.selectedCategory});

  @override
  State<CarouselCards> createState() => _CarouselCardsState();
}

class _CarouselCardsState extends State<CarouselCards> {
  Future init() async {
    await context.read<ProfileProvider>().loadProfile();

    final user = context.read<ProfileProvider>().userProfile;
    if (user == null) return;

    await context.read<BookmarkProvider>().loadBookmarks(user.id!);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventProvider>().fetchEvents(
        category: widget.selectedCategory,
      );

      init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<EventProvider, BookmarkProvider>(
      builder: (context, eventProvider, bookmarkProvider, child) {
        final user = context.watch<ProfileProvider>().userProfile;

        if (user == null) {
          return const Center(child: CircularProgressIndicator());
        }

        if (eventProvider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.white),
          );
        }

        final events = eventProvider.eventsBYCategory;

        if (events.isEmpty) {
          return const Center(
            child: Text(
              "No featured events",
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }

        return SizedBox(
          height: 240,
          width: double.infinity,
          child: CarouselSlider.builder(
            itemCount: events.length,
            itemBuilder: (context, index, realIndex) {
              final event = events[index];

              final isBookmarked = bookmarkProvider.bookmarkedEventIds.contains(
                event.id,
              );

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: EventCard(
                  isBookmarked: isBookmarked,
                  userId: user.id!,
                  event: event,
                  ontap: () {
                    Navigator.pushNamed(
                      context,
                      "/details",
                      arguments: EventDetailsPage(event: event),
                    );
                  },
                ),
              );
            },
            options: CarouselOptions(
              height: 200,
              enlargeCenterPage: true,
              enlargeFactor: 0.25,
              autoPlay: true,
              viewportFraction: 0.85,
              aspectRatio: 1.0,
              autoPlayCurve: Curves.easeInOutCubic,
              enableInfiniteScroll: true,
              autoPlayAnimationDuration: const Duration(milliseconds: 1000),
              scrollDirection: Axis.horizontal,
              pageSnapping: true,
            ),
          ),
        );
      },
    );
  }
}
