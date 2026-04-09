import 'dart:async';
import 'package:flutter/material.dart';
import 'package:link/src/models/event_search_model.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/screens/eventDetails/event_details_page.dart';
import 'package:link/src/widgets/search_cards.dart';
import 'package:provider/provider.dart';

class SearchBarDelegate extends SearchDelegate {
  final EventSearchFilters filters;

  SearchBarDelegate({required this.filters})
    : super(searchFieldLabel: 'Search events...');

  Timer? _debounce;
  String _lastQuery = "";

  void _onQueryChanged(BuildContext context) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.trim().isEmpty) return;

      context.read<EventProvider>().fetchEventsBySearch(
        searchQuery: query.trim(),
        filters: filters,
      );
    });
  }

  //////////////////////////////////////////////////////////////////////////////
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = "";
          _lastQuery = "";
          _debounce?.cancel();
          context.read<EventProvider>().clearSearch();
          showSuggestions(context);
        },
      ),
    ];
  }

  //////////////////////////////////////////////////////////////////////////////
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_ios_new),
      onPressed: () {
        _debounce?.cancel();
        close(context, null);
      },
    );
  }

  //////////////////////////////////////////////////////////////////////////////
  @override
  Widget buildSuggestions(BuildContext context) {
    // Only trigger search if query changed
    if (query.isNotEmpty && query != _lastQuery) {
      _lastQuery = query;
      _onQueryChanged(context);
    }

    final provider = context.watch<EventProvider>();
    final events = provider.eventsBySearch;

    // Show previous results while loading
    if (events.isEmpty && provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (events.isEmpty && query.isNotEmpty && !provider.isLoading) {
      return const Center(child: Text("No results found"));
    }

    return Column(
      children: [
        // Map card...
        Expanded(
          child: ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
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
      ],
    );
  }

  //////////////////////////////////////////////////////////////////////////////
@override
Widget buildResults(BuildContext context) {
  final provider = context.watch<EventProvider>();
  final results = provider.eventsBySearch;

  // Show previous results if loading
  if (provider.isLoading && results.isNotEmpty) {
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final event = results[index];
        return SearchCards(
          eventModel: event,
          onTap: () {
            _debounce?.cancel();
            close(context, event);
            Navigator.pushNamed(
              context,
              "/details",
              arguments: EventDetailsPage(event: event),
            );
          },
        );
      },
    );
  }

  // Show loader only if no results yet
  if (provider.isLoading && results.isEmpty) {
    return const Center(child: CircularProgressIndicator());
  }

  // Show empty state
  if (results.isEmpty) {
    return Center(child: Text('No results found for "$query"'));
  }

  // Normal results
  return ListView.builder(
    itemCount: results.length,
    itemBuilder: (context, index) {
      final event = results[index];
      return SearchCards(
        eventModel: event,
        onTap: () {
          _debounce?.cancel();
          close(context, event);
          Navigator.pushNamed(
            context,
            "/details",
            arguments: EventDetailsPage(event: event),
          );
        },
      );
    },
  );
}

  //////////////////////////////////////////////////////////////////////////////
  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);

    return theme.copyWith(
      appBarTheme: const AppBarTheme(elevation: 0),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        hintStyle: const TextStyle(fontSize: 15),
      ),
    );
  }

  //////////////////////////////////////////////////////////////////////////////
  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
