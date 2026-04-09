import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:link/src/models/event_model.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/widgets/reminder.dart';
import 'package:provider/provider.dart';

class SearchCards extends StatefulWidget {
  final EventModel eventModel;
  final VoidCallback onTap;
  const SearchCards({super.key, required this.eventModel, required this.onTap});

  @override
  State<SearchCards> createState() => _SearchCardsState();
}

class _SearchCardsState extends State<SearchCards> {
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     context.read<EventProvider>().fetchEvents();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    // return Consumer<EventProvider>(
    //   builder: (context, provider, child) {
    //     if (provider.isLoading) {
    //       return const Center(child: CircularProgressIndicator());
    //     }
    //     if (provider.allEvents.isEmpty) {
    //       return const Center(child: Text("No events available"));
    //     }
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              child: ListTile(
                leading: Container(
                  height: 100,
                  width: 100,
                  child: widget.eventModel.imageUrl != null
                      ? _buildImage(widget.eventModel.imageUrl)
                      : Icon(Icons.image_not_supported_rounded),
                ),
                title: Text(
                  widget.eventModel.title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Row(
                  children: [
                    Icon(Icons.calendar_month, size: 20),
                    SizedBox(width: 10),
                    Expanded(child: Text(formatEventDate(widget.eventModel.startDateTime))),
                  ],
                ),
                trailing:
                Text(
                  
                  '\$ ${widget.eventModel.price ?? 0.0}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),

                onTap: widget.onTap,
              ),
            ),
          ),

          Divider(),
        ],
      ),
    );
  }

}

Widget _buildImage(String? path) {
  if (path == null || path.isEmpty) {
    return Image.asset("assets/party1.webp", fit: BoxFit.cover);
  }
  if (path.startsWith('/')) return Image.file(File(path), fit: BoxFit.cover);
  if (path.startsWith('http')) return Image.network(path, fit: BoxFit.cover);
  return Image.asset(path, fit: BoxFit.cover);
}

String formatEventDate(String? dateStr) {
  final date = safeParse(dateStr);
  if (date == null) return "No date";

  return DateFormat('MMM d, yyyy • h:mm a').format(date);
}

DateTime? safeParse(String? date) {
  if (date == null || date.isEmpty) return null;
  try {
    return DateTime.parse(date);
  } catch (e) {
    return null;
  }
}