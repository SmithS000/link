import 'package:flutter/material.dart';
import 'package:link/src/models/enent_model.dart';

class SearchCards extends StatelessWidget {
  final EventModel eventModel;
  final VoidCallback onTap;
  const SearchCards({super.key, required this.eventModel, required this.onTap});

  @override
  Widget build(BuildContext context) {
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
                  child: eventModel.imageUrl != null
                      ? Image.asset(eventModel.imageUrl!)
                      : Icon(Icons.image_not_supported_rounded),
                ),
                title: Text(eventModel.eventTitle, style: TextStyle(fontWeight: FontWeight.bold), ),
                subtitle: Row(
                  children: [
                    Icon(Icons.calendar_month, size: 20),
                    SizedBox(width: 10,),
                    Text(eventModel.date),
                  ],
                ),
                trailing: Text('\$ ${eventModel.cost ?? 0.0}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), ),

                onTap: onTap,
              ),
            ),
          ),

          Divider(),
        ],
      ),
    );
  }
}
