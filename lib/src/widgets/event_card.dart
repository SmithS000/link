import 'package:flutter/material.dart';

class EventCard extends StatefulWidget {
  final String title;
  final String location;
  final String date;

  const EventCard({
    super.key,
    required this.title,
    required this.location,
    required this.date,
  });

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        children: [
          Container(
            height: size.height / 4,
            width: size.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.amber,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: size.height / 12,
                  width: size.width,
                  decoration: BoxDecoration(
                    color: Colors.cyan,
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
                        Text(widget.title, style: TextStyle()),
                        Text(widget.location, style: TextStyle()),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 5,
            left: 10,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: Colors.blue,
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(widget.date, softWrap: true),
              ),
            ),
          ),
          Positioned(
            top: 5,
            right: 10,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.pink,
              ),
              child: IconButton(
                icon: isSelected
                    ? Icon(Icons.favorite_border_outlined)
                    : Icon(Icons.favorite),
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
