import 'package:flutter/material.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  String selectedLabel = "All";
  List<String> categories = ["All", "Tech", "Music", "Sport", "Art"];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: size.width,
        height: size.height / 25,
        child: ListView.separated(
          separatorBuilder: (context, index) => SizedBox(width: 10),
          itemCount: categories.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final data = categories[index];
            final isSelected = selectedLabel == data;

            return GestureDetector(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: isSelected ? Colors.amber : Colors.grey,
                ),
                child: Text(
                  data,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
              onTap: () {
                setState(() {
                  selectedLabel = data;
                }); 
              },
            );
          },
        ),
      ),
    );
  }
}
