import 'package:flutter/material.dart';

import '../challenges/pair_challenge_2_1.dart';
import '../challenges/pair_challenge_2_2.dart';
import '../challenges/pair_challenge_2_3.dart';
import '../challenges/pair_challenge_2_4.dart';
import 'capstone_screen.dart';
import 'form_lab_screen.dart';
import 'grid_lab_screen.dart';
import 'layout_lab_screen.dart';
import 'responsive_lab_screen.dart';
import 'widget_fundamentals_screen.dart';


class LabsHome extends StatefulWidget {
  const LabsHome({super.key});

  static const labs = <(String, Widget)>[
    ('2.1 Widget', WidgetFundamentalsScreen()),
    ('2.1 Challenge', PairChallenge21()),
    ('2.2 Layout', LayoutLabScreen()),
    ('2.2 Grid', GridLabScreen()),
    ('2.2 Challenge', PairChallenge22()),
    ('2.3 Responsive', ResponsiveLabScreen()),
    ('2.3 Challenge', PairChallenge23()),
    ('2.4 Form', FormLabScreen()),
    ('2.4 Challenge', PairChallenge24()),
    ('Capstone', CapstoneScreen()),
  ];

  @override
  State<LabsHome> createState() => _LabsHomeState();
}

class _LabsHomeState extends State<LabsHome> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Day 2 Labs')),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                for (var i = 0; i < LabsHome.labs.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text(LabsHome.labs[i].$1),
                    selected: selectedIndex == i,
                    onSelected: (_) {
                      setState(() {
                        selectedIndex = i;
                      });
                    },
                  ),
                ],
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(child: LabsHome.labs[selectedIndex].$2),
        ],
      ),
    );
  }
}
