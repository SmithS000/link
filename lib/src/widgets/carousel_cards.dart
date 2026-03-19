import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/screens/eventDetails/event_details_page.dart';
import 'package:link/src/widgets/event_card.dart';
import 'package:provider/provider.dart';

class CarouselCards extends StatefulWidget {
  const CarouselCards({super.key});

  @override
  State<CarouselCards> createState() => _CarouselCardsState();
}

class _CarouselCardsState extends State<CarouselCards> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventProvider>().fetchEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Consumer<EventProvider>(
      builder: (context, provider, child) {
        if (provider.isloading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.events.isEmpty) {
          return const Center(child: Text("No events available"));
        }

        return SizedBox(
          width: size.width,
          height: size.height / 4,
          child: CarouselSlider.builder(
            itemCount: provider.events.length,
            itemBuilder: (context, index, realIndex) {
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
            options: CarouselOptions(
              height: 200,
              enlargeCenterPage: true,
              autoPlay: true,
              aspectRatio: 16 / 9,
              autoPlayCurve: Curves.fastOutSlowIn,
              enableInfiniteScroll: true,
              autoPlayAnimationDuration: Duration(milliseconds: 800),
              viewportFraction: 0.8,
              scrollDirection: Axis.horizontal,
            ),
          ),
        );
      },
    );
  }
}
