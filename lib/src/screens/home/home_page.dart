import 'package:flutter/material.dart';
import 'package:link/src/widgets/event_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          EventCard(title: "love island", location: "Kingston", date: "Dec 27")
        ],
      ),
    );
  }
}