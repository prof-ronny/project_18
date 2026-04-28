import 'package:flutter/material.dart';
import '../models/category.dart';
import '../widgets/menu_widget.dart';
import '../widgets/content_widget.dart';
import '../widgets/details_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  void _onSelectItem(BuildContext context, int index) {
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isMobile = width < 600;
        final isDesktop = width >= 1100;
        Widget menu = MenuWidget(
          selectedIndex: selectedIndex,
          onSelected: (i) => _onSelectItem(context, i),
        ); // Mobile: menu inside Drawer,
        // body shows content
        if (isMobile) {
          return Scaffold(
            appBar: AppBar(title: const Text('Adaptive Layout')),
            drawer: Drawer(
              child: SafeArea(
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Menu', style: TextStyle(fontSize: 18)),
                    ),
                    const Divider(height: 0),
                    Expanded(child: menu),
                  ],
                ),
              ),
            ),
            body: ContentWidget(
              category: categories[selectedIndex],
              isDesktop: isDesktop,
            ),
          );
        }
        // Tablet: side menu + content
        if (!isDesktop) {
          return Scaffold(
            appBar: AppBar(title: const Text('Adaptive Layout')),
            body: Row(
              children: [
                SizedBox(width: 260, child: menu),
                Expanded(
                  child: ContentWidget(
                    category: categories[selectedIndex],
                    isDesktop: isDesktop,
                  ),
                ),
              ],
            ),
          );
        }
        // Desktop: menu + content + details simultaneously
        return Scaffold(
          appBar: AppBar(title: const Text('Adaptive Layout')),
          body: Row(
            children: [
              SizedBox(width: 260, child: menu),
              Expanded(
                flex: 3,
                child: ContentWidget(
                  category: categories[selectedIndex],
                  isDesktop: isDesktop,
                ),
              ),
              Expanded(
                child: DetailsWidget(category: categories[selectedIndex]),
              ),
            ],
          ),
        );
      },
    );
  }
}
