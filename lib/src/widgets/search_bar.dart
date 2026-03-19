import 'dart:math';

import 'package:flutter/material.dart';
import 'package:link/src/models/enent_model.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/screens/discover/discover.dart';
import 'package:link/src/screens/eventDetails/event_details_page.dart';
import 'package:link/src/widgets/event_card.dart';
import 'package:link/src/widgets/listview_cards.dart';
import 'package:link/src/widgets/location_card.dart';
import 'package:link/src/widgets/search_cards.dart';
import 'package:provider/provider.dart';

class SearchBarDelegate extends SearchDelegate {

  SearchBarDelegate() : super(searchFieldLabel: 'Search events...');

  @override
  List<Widget>? buildActions(BuildContext context) {
    // clear button
    IconButton(
      icon: Icon(Icons.clear),
      onPressed: () {
        query = "";
      },
    );
  }

  @override
  Widget? buildLeading(BuildContext context) {
    // return button
    IconButton(
      icon: Icon(Icons.arrow_back_ios_new),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // handles the event suggestion
    final events = context.watch<EventProvider>().events;

    final suggestions = events.where((events) {
      return events.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return Column(
      children: [
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/map_1.jpg"),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Card(
                  child: ListTile(
                    leading: Icon(Icons.map_outlined),
                    title: Text(
                      'See in map view',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios_rounded),
                    onTap: () {
                      close(context, null);
                      Navigator.pushNamed(
                        context,
                        "/discover",
                      
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 20),
            child: ListView.builder(
              itemCount: suggestions.length,
              itemBuilder: (context, index) {
                final event = suggestions[index];

                return SearchCards(
                  eventModel: event,
                  onTap: () {
                    query = event.title;
                    showResults(context);
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    // handle the search results
    final events = context.watch<EventProvider>().events;

    final results = events.where((events) {
      return events.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Row(
            children: [
              Text(
                "${results.length} Results Found",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),

        Expanded(
          child: ListView.builder(
            itemCount: results.length,
            itemBuilder: (context, index) {
              final selectedEvent = results[index];
              return SearchCards(
                eventModel: selectedEvent,
                onTap: () {
                  close(context, selectedEvent);
                  Navigator.pushNamed(
                    context,
                    "/details",
                    arguments: EventDetailsPage(event: selectedEvent),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  //handles the search page design
  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(
        elevation: 0,
        shape: Border(bottom: BorderSide()),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        hintStyle: TextStyle(fontSize: 15),
      ),
    );
  }
}
