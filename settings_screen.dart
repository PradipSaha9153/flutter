import 'package:flutter/material.dart';

import 'dashboard.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.settings,
            size: 80,
          ),
          ElevatedButton(
            child: const Text('Change Theme'),
            onPressed: () {
              theme.value = theme.value == ThemeMode.light
                  ? ThemeMode.dark
                  : ThemeMode.light;
            },
          ),
        ],
      ),
    );
  }
}
