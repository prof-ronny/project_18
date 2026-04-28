import 'package:flutter/material.dart';
import '../models/category.dart';

class MenuWidget extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const MenuWidget({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return ListTile(
          selected: index == selectedIndex,
          title: Text(categories[index].title),
          onTap: () => onSelected(index),
        );
      },
    );
  }
}
