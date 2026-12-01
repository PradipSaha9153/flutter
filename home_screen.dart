import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isGrid = false; // false = ListView, true = GridView

  final List<String> items = const [
    'Java',
    'Dart',
    'Flutter',
    'Python',
    'Kotlin',
    'C++',
  ];

  // One card used by both ListView and GridView
  Widget item(int i) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.book),
        title: Text(items[i]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          child: Text(isGrid ? 'Show List' : 'Show Grid'),
          onPressed: () {
            setState(() {
              isGrid = !isGrid;
            });
          },
        ),
        Expanded(
          child: isGrid
              ? GridView.count(
                  crossAxisCount: 2,
                  children: List.generate(
                    items.length,
                    item,
                  ),
                )
              : ListView(
                  children: List.generate(
                    items.length,
                    item,
                  ),
                ),
        ),
      ],
    );
  }
}
