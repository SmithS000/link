import 'package:flutter/material.dart';
import 'package:link/src/widgets/settingSections.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Column(
        children: [
          Settingsections(
            title: "Notifications", 
            children: [
               Settingsections(
                title: "Event notications", 
                children: [
                  // SwitchListTile(
                  //   title: Text("Show notifications"),
                  //   value: , 
                  //   onChanged: (value){

                  //   }
                  // ),
                  // SwitchListTile(
                  //   title: Text("Reminder"),
                  //   value: , 
                  //   onChanged: (value){

                  //   }
                  // )
                ]
                )
            ]
          )
        ],
      ),
    ));
  }
}