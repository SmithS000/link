import 'package:flutter/material.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/widgets/location_card.dart';
import 'package:link/src/widgets/reminder.dart';
import 'package:link/src/widgets/settingSections.dart';

class EventDetailsPage extends StatelessWidget {
  final EventModel event;

  const EventDetailsPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final myColor = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          // Background color container
          Container(
            width: double.infinity,
            color: myColor.secondary,
            child: Column(
              children: [
                Container(
                  height: size.height * 0.40,
                  width: double.infinity,
                  child: event.imageUrl != null
                      ? Image.asset(event.imageUrl!, fit: BoxFit.cover)
                      : Center(
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            size: 50,
                          ),
                        ),
                ),
              ],
            ),
          ),

          // Back button
          Positioned(
            top: 50,
            left: 10,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Icon(Icons.arrow_back_ios_new_outlined),
            ),
          ),

          // Event title and location
          Positioned(
            top: size.height * 0.25,
            left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  event.location,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),

          // Price badge
          if ((event.price ?? 0) > 0)
            Positioned(
              top: size.height * 0.28,
              right: 20,
              child: Container(
                decoration: BoxDecoration(
                  color: myColor.tertiary,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 5,
                ),
                child: Text(
                  "\$${event.price}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

          // Bottom info container
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: size.height / 1.5,
              decoration: BoxDecoration(
                color: myColor.primary,
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 3),
                    blurStyle: BlurStyle.outer,
                    blurRadius: 10,
                    color: myColor.primary.withOpacity(0.5),
                  ),
                ],
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          event.startDateTime.toString(),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.withOpacity(0.5),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.calendar_month_outlined),
                            onPressed: () => _showBottomPopup(context, event),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Description
                    Text(
                      "Description:",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      event.description ?? "No description available",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 30),

                    // Location card
                    LocationCard(event: event),
                  ],
                ),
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
        );
      },
    );
  }
}
