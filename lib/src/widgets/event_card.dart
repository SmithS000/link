import 'package:flutter/material.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/widgets/categories.dart';
import 'package:intl/intl.dart';


class EventCard extends StatefulWidget {
  final EventModel event;
  final VoidCallback ontap;

  const EventCard({super.key, required this.event, required this.ontap});

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final mycolor = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        children: [
          GestureDetector(
            onTap: widget.ontap,
            child: Container(
              height: size.height / 4,
              width: size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [mycolor.primary, mycolor.secondary, mycolor.tertiary],
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: size.height / 12,
                    width: size.width,
                    decoration: BoxDecoration(
                      color: mycolor.secondary,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.event.title, style: TextStyle()),
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined, size: 16),
                              SizedBox(width: 5),
                              Text(widget.event.location, style: TextStyle()),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 5,
            left: 10,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: mycolor.tertiary,
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(widget.event.startDateTime.toString())
              ),
            ),
          ),
          Positioned(
            top: 5,
            right: 10,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: mycolor.primaryContainer,
              ),
              child: IconButton(
                icon: isSelected
                    ? Icon(Icons.favorite)
                    : Icon(Icons.favorite_border_outlined),
                onPressed: () {
                  setState(() {
                    isSelected = !isSelected;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String formatEventDate(String date) {
  final parsedDate = DateTime.parse(date);
  return DateFormat.yMMMd().add_jm().format(parsedDate);
}