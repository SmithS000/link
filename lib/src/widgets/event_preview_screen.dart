
import 'dart:io';

import 'package:flutter/material.dart';

class EventPreviewScreen extends StatelessWidget{
  final String title;
  final String description;
  final File? image;
  final DateTime? date;
  final TimeOfDay? time;
  final String? location;

  const EventPreviewScreen({
    super.key,
    required this.title,
    required this.description,
    this.image,
    this.date,
    this.time,
    this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Preview Event")),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 50),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (image != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(image!),
                  ),
                const SizedBox(height: 15),
                Text(
                  title,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(description),
                const SizedBox(height: 10),
                if (date != null)
                  Text("Date: ${date!.day}/${date!.month}/${date!.year}"),
                if (time != null) Text("Time: ${time!.format(context)}"),
                if (location != null) Text("Location: $location"),
                SizedBox(height: 50,),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text("Edit"),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text("Confirm"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
