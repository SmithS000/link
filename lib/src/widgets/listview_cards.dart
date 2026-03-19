import 'package:flutter/material.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/screens/eventDetails/event_details_page.dart';
import 'package:link/src/widgets/event_card.dart';
import 'package:provider/provider.dart';

class ListviewCards extends StatefulWidget {
  const ListviewCards({super.key});

  @override
  State<ListviewCards> createState() => _ListviewCardsState();
}

class _ListviewCardsState extends State<ListviewCards> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventProvider>().fetchEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<EventProvider>(
      builder: (context, provider, child) {
        if (provider.isloading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.events.isEmpty) {
          return const Center(
            child: Text("No events available"),
          );
        }
        return ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          itemCount: provider.events.length,
          itemBuilder: (context, index) {
            final event = provider.events[index];

            return EventCard(
              event: event,
              ontap: () {
                Navigator.pushNamed(
                  context,
                  "/details",
                  arguments: EventDetailsPage(event: event),
                );
              },
            );
          },
        );
      },
    );
  }
}
