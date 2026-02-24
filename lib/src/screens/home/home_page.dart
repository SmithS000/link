import 'package:flutter/material.dart';
import 'package:link/src/widgets/categories.dart';
import 'package:link/src/widgets/event_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              FloatingActionButton(
                child: Icon(Icons.alarm_on_outlined),
                onPressed:  () {
                  
                },
              ),

              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Visit events based',
                            style: TextStyle(fontSize: 30),
                          ),
                        ],
                      ),
                
                      Row(
                        children: [
                          Text(
                            'on your interest',
                            style: TextStyle(fontSize: 30),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Categories(),
          
              SizedBox(height: 10),
              SizedBox(
                height: size.height,
                child: ListView.builder(
                  itemCount: 5,
                  scrollDirection: Axis.vertical,
          
                  itemBuilder: (context, index) {
                    return EventCard(
                      title: "Love island",
                      location: "Kingston",
                      date: "Dec 12",
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
