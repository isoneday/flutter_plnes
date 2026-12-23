import 'package:flutter/material.dart';

import 'dashboard_screen.dart';
import 'data_entry_screen.dart';
import 'login_screen.dart';
import 'profile_screen.dart';

class UiScreen extends StatefulWidget {
  const UiScreen({super.key});

  @override
  State<UiScreen> createState() => _UiScreenState();
}

class _UiScreenState extends State<UiScreen> {
  int selectedIndex = 0;

  static final screens = <Widget>[
    const LoginScreen(),
    DashboardScreen(),
    const ProfileScreen(),
    const DataEntryScreen(),
  ];

  static const labels = ['Login', 'Dashboard', 'Profile', 'Data Entry'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Day 2 UI Preview')),
      body: Column(
        children: [
          SizedBox(
            height: 58,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: labels.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                return ChoiceChip(
                  label: Text(labels[index]),
                  selected: selectedIndex == index,
                  onSelected: (value) {
                    if (!value) {
                      return;
                    }

                    setState(() {
                      selectedIndex = index;
                    });
                  },
                );
              },
            ),
          ),
          const Divider(height: 1),
          // IndexedStack menjaga state setiap screen saat berpindah tab
          Expanded(
            child: IndexedStack(index: selectedIndex, children: screens),
          ),
        ],
      ),
    );
  }
}
