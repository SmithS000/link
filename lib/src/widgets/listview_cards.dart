import 'package:flutter/material.dart';
import 'package:link/src/widgets/event_card.dart';

class ListviewCards extends StatelessWidget {
  final List<EventCard>? eventCards;

  const ListviewCards({super.key, required this.eventCards,});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      scrollDirection: Axis.vertical,
      itemCount: eventCards!.length,
      itemBuilder: (context, index) {
        return eventCards![index];
      },
    );
  }
}
