import 'package:flutter/material.dart';
import 'package:link/src/widgets/carousel_cards.dart';
import 'package:link/src/widgets/categories.dart';
import 'package:link/src/widgets/listview_cards.dart';
import 'package:link/src/widgets/search_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final size = media.size;
    final bottomPadding = media.padding.bottom;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(bottom: bottomPadding + 50),
        child: SafeArea(
          bottom: false,
          top: false,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      height: size.height * 0.60,

                      child: Column(
                        children: [
                          Container(
                            height: size.height * 0.40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(40),
                                bottomRight: Radius.circular(40),
                              ),
                              color: Colors.amber,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Column(
                                children: [
                                  SizedBox(height: 5),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 5,
                                          vertical: 5,
                                        ),
                                        child: FloatingActionButton(
                                          mini: true,
                                          shape: ShapeBorder.lerp(
                                            RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            1,
                                          ),
                                          child: Icon(
                                            Icons.notifications_outlined,
                                          ),
                                          onPressed: () {
                                            Navigator.pushNamed(
                                              context,
                                              "/reminder",
                                             
                                              
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 5),
                                  SizedBox(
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
                                  SizedBox(height: 10),
                                  SearchBar(
                                    hintText: "Search for events...",
                                    leading: Icon(Icons.search),
                                    onTap: () {
                                      showSearch(
                                        context: context,
                                        delegate: SearchBarDelegate(),
                                      );
                                    },
                                  ),
                                  SizedBox(height: 10),
                                  Categories(),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned(bottom: 20, child: CarouselCards()),
                  ],
                ),

                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Row(
                    children: [
                      Text(
                        'Upcoming events',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(height: size.height, child: ListviewCards()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void navigateTo(String route, BuildContext context) {
  Navigator.pushNamed(context, route);
}
