import 'package:flutter/material.dart';
import 'package:link/src/models/enent_model.dart';
import 'package:link/src/provider/theme_provider.dart';
import 'package:link/src/widgets/location_card.dart';
import 'package:provider/provider.dart';

class EventDetailsPage extends StatelessWidget {
  final EventModel event;

  const EventDetailsPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final mycolor = Theme.of(context).colorScheme;
    final eventCost = 0.0;

    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: mycolor.secondary),
              child: Column(
                children: [
                  Container(
                    height: size.height * 0.40,
                    child: event.imageUrl != null
                        ? Image.asset(event.imageUrl!)
                        : Center(
                            child: Icon(Icons.image_not_supported_outlined),
                          ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 50,
              left: 10,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back_ios_new_outlined),
              ),
            ),

            Positioned(
              top: size.height * 0.25,
              left: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.title, style: TextStyle(fontSize: 30)),
                  Text(event.location, style: TextStyle(fontSize: 20)),
                ],
              ),
            ),

            Positioned(
            top:  size.height * 0.28,
              right: 20,
              child: Container(
                            decoration: BoxDecoration(
                              color: mycolor.tertiary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 5,
                              ),
                              child: Text(
                                "\$${event.price ?? eventCost}",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: Container(
                height: size.height / 1.5,
                decoration: BoxDecoration(
                  color: mycolor.primary,
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 3),
                      blurStyle: BlurStyle.outer,
                      blurRadius: 10,
                      color: mycolor.primary,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(event.startDateTime, style: TextStyle(fontSize: 20)),
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.withOpacity(0.5)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(Icons.calendar_month),
                            ))
                        ],
                      ),
                      SizedBox(height: 40),
                      Text("Description:"),
                      SizedBox(height: 10),
                      Text(
                        event.description != null
                            ? event.description!
                            : "no description available",
                      ),
                      SizedBox(height: 40),
                      LocationCard(event: event),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
