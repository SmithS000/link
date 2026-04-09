import 'package:flutter/material.dart';
import 'package:link/src/provider/bookmark_provider.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/provider/user_provider.dart';
import 'package:link/src/screens/eventDetails/event_details_page.dart';
import 'package:link/src/widgets/event_card.dart';
import 'package:provider/provider.dart';

class ListviewCards extends StatefulWidget {
  const ListviewCards({super.key});

  @override
  State<ListviewCards> createState() => _ListviewCardsState();
}

class _ListviewCardsState extends State<ListviewCards> {
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     context.read<EventProvider>().fetchEvents();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<ProfileProvider>().userProfile;
    final bookmarkProvider = context.watch<BookmarkProvider>();

    if (user == null) { return const Center(child: CircularProgressIndicator()); }

    return Consumer<EventProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final filteredEvents = provider.eventsUpcoming;

        if (filteredEvents.isEmpty) {
          return const Center(child: Text("No events available"));
        }

        return ListView.builder(
          shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
         scrollDirection: Axis.vertical,
          itemCount: filteredEvents.length,
          itemBuilder: (context, index) {
            final event = filteredEvents[index];

            final isBookmarked = bookmarkProvider.bookmarks.any((b) => b.eventId == event.id);

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20),
              child: 
              EventCard(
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
        );
      },
    );
  }
}
