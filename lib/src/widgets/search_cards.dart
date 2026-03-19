import 'package:flutter/material.dart';
import 'package:link/src/models/enent_model.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:provider/provider.dart';

class SearchCards extends StatefulWidget {
  final EventModel eventModel;
  final VoidCallback onTap;
  const SearchCards({super.key, required this.eventModel, required this.onTap});

  @override
  State<SearchCards> createState() => _SearchCardsState();
}

class _SearchCardsState extends State<SearchCards> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventProvider>().fetchEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<EventProvider>(
      builder: (context, provider, child) {
        if (provider.isloading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.events.isEmpty) {
          return const Center(child: Text("No events available"));
        }
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 20,
                  ),
                  child: ListTile(
                    leading: Container(
                      height: 100,
                      width: 100,
                      child: widget.eventModel.imageUrl != null
                          ? Image.asset(widget.eventModel.imageUrl!)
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
                        Text(widget.eventModel.startDateTime),
                      ],
                    ),
                    trailing: Text(
                      '\$ ${widget.eventModel.price ?? 0.0}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),

                    onTap: widget.onTap,
                  ),
                ),
              ),

              Divider(),
            ],
          ),
        );
      },
    );
  }
}
