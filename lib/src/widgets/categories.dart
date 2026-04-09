import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
  final String selectedLabel;
  final Function(String) onCategorySelected;

  const Categories({
    super.key,
    required this.selectedLabel,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> categories = ["All", "Technology", "Entertainment", "Business", "Art", "Sports", "Food & Drink", "Health", "Fitness", "Travel", "Gaming"];
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: size.width,
        height: size.height / 25,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          separatorBuilder: (context, index) => const SizedBox(width: 15),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final data = categories[index];
            final isSelected = selectedLabel == data;

            return GestureDetector(
              onTap: () {
                onCategorySelected(data);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: isSelected ? Colors.cyan : Colors.grey,
                ),
                child: Text(
                  data,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ('Music'),
// ('Sports'),
// ('Food & Drink'),
// ('Art'),
// ('Business'),
// ('Health & Fitness'),
// ('Education'),
// ('Networking'),
// ('Nightlife'),
// ('Travel'),
// ('Fashion'),
// ('Gaming'),
// ('Family'),
// ('Charity');