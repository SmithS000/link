import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:link/src/widgets/event_card.dart';

class CarouselCards extends StatelessWidget {
  final List<EventCard> events;

  const CarouselCards({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: size.width,
      height: size.height / 4,
      child: CarouselSlider.builder(
        itemCount: events.length,
        itemBuilder: (context, index, realIndex) {
          return events[index];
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
  }
}
