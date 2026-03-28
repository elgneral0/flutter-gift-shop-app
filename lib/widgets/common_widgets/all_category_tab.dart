import 'package:flutter/material.dart';

class AllCategoryTab extends StatelessWidget {
  const AllCategoryTab({
    super.key,
    required this.categories,
    required this.selectedCategory,
    this.onSelected,
  });

  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String>? onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (BuildContext context, int index) {
          final String category = categories[index];

          return ChoiceChip(
            label: Text(category),
            selected: category == selectedCategory,
            onSelected: (_) => onSelected?.call(category),
          );
        },
      ),
    );
  }
}
