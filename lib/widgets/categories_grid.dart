import 'package:flutter/material.dart';
import 'package:mis_lab2/models/category.dart';
import 'package:mis_lab2/widgets/category_card.dart';

class CategoriesGrid extends StatefulWidget {
  final List<Category> categories;

  const CategoriesGrid({super.key, required this.categories});

  @override
  State<CategoriesGrid> createState() => _CategoryGridState();
}

class _CategoryGridState extends State<CategoriesGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: widget.categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        return CategoryCard(category: widget.categories[index]);
      },
    );
  }
}