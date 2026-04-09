import 'package:flutter/material.dart';
import 'package:link/src/models/event_search_model.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/widgets/carousel_cards.dart';
import 'package:link/src/widgets/categories.dart';
import 'package:link/src/widgets/listview_cards.dart';
import 'package:link/src/widgets/search_bar.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = "All";

  // Color Palette from the Design
  final Color colorPrimary = const Color(0xFF5C5A8B);
  final Color colorSurface = const Color(0xFFFCF8FE);
  final Color colorOnPrimary = const Color(0xFFFBF7FF);
  final Color colorOnSurface = const Color(0xFF32313B);
  final Color colorSurfaceContainer = const Color(0xFFF0ECF6);


  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final size = media.size;
    final bottomPadding = media.padding.bottom;

    return Scaffold(
      backgroundColor: colorSurface,

      appBar: AppBar(
        backgroundColor: colorSurface.withOpacity(0.4),
        elevation: 0,
        scrolledUnderElevation: 2,
        centerTitle: false,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_outlined, color: colorPrimary),
            onPressed: () => Navigator.pushNamed(context, "/reminder"),
          ),
          const SizedBox(width: 8),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.only(
                    top: media.padding.top + 70,
                    left: 20,
                    right: 20,
                    bottom: 160,
                  ),
                  decoration: BoxDecoration(
                    color: colorPrimary,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Visit events based\non your interest',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: colorOnPrimary,
                          fontFamily: 'Plus Jakarta Sans',
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 24),
                      // The Search Bar Widget
                      SearchBar(
                        hintText: "Search for events, concerts...",
                        leading: Icon(
                          Icons.search,
                          color: colorPrimary.withOpacity(0.6),
                        ),
                        onTap: () {
                          showSearch(
                            context: context,
                            delegate: SearchBarDelegate(
                              filters: EventSearchFilters(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Categories(
                          selectedLabel: selectedCategory,
                          onCategorySelected: (category) {
                            setState(() => selectedCategory = category);
                            Provider.of<EventProvider>(
                              context,
                              listen: false,
                            ).fetchEvents(category: selectedCategory);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                // Overlapping Carousel
                Positioned(
                  bottom: -80, // Pulls the carousel down to overlap
                  left: 0,
                  right: 0,
                  child: CarouselCards(selectedCategory: selectedCategory),
                ),
              ],
            ),

            const SizedBox(height: 80),

            // Upcoming Events Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Upcoming events',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: colorOnSurface,
                      fontFamily: 'Plus Jakarta Sans',
                    ),
                  ),
                  
                ],
              ),
            ),

            // List View Section
            Padding(
              padding: EdgeInsets.only(bottom: bottomPadding + 50),
              child: const ListviewCards(),
            ),
          ],
        ),
      ),
    );
  }
}
