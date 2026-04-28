import 'package:flutter/material.dart';
import '../models/category.dart';
import 'details_widget.dart';

class ContentWidget extends StatelessWidget {
  final Category category;
  final bool isDesktop;
  const ContentWidget({
    super.key,
    required this.category,
    required this.isDesktop,
  });
  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: isDesktop
            ? null
            : () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => Scaffold(
                      body: Center(child: DetailsWidget(category: category)),
                    ),
                  ),
                );
              },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder, size: 64, color: Colors.teal),
            const SizedBox(height: 16),
            Text(
              category.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
    );
  }
}
