import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: cardItem(
                      HugeIcons.strokeRoundedTiktok,
                      "location",
                      Colors.white,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: cardItem(
                      HugeIcons.strokeRoundedNotification01,
                      "activity",
                      Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: cardItem(
                      HugeIcons.strokeRoundedListTodo,
                      "To-do",
                      Colors.white,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: cardItem(HugeIcons.strokeRoundedSetting06, "settings", Colors.white),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: cardItem(
                      HugeIcons.strokeRoundedLocation01,
                      "location",
                      Colors.white,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: cardItem(
                      HugeIcons.strokeRoundedActivity01,
                      "activity",
                      Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget cardItem(List<List<dynamic>> icon, String tittle, Color colorIcon) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Color.fromARGB(82, 172, 143, 178).withValues(alpha: 0.1),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          HugeIcon(
            icon: icon,
            color: colorIcon,
            size: 40.0,
          ),
          // Icon(icon, color: colorIcon, size: 60),
          Text(tittle, style: TextStyle(color: colorIcon, fontSize: 20)),
        ],
      ),
    );
  }
}
