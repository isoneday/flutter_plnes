import 'package:flutter/material.dart';

import '../widgets/info_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isActive = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 650;
                    final colors = Theme.of(context).colorScheme;
        
                    final avatar = CircleAvatar(
                      radius: 42,
                      backgroundColor: colors.primaryContainer,
                      child: Icon(
                        Icons.person,
                        size: 48,
                        color: colors.onPrimaryContainer,
                      ),
                    );
        
                    final info = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Iswandi Saputra',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text('Mobile Application Developer'),
                        const SizedBox(height: 8),
              
                        Row(
                          children: [
                            Chip(label: Text(isActive ? 'ACTIVE' : 'INACTIVE')),
                            const SizedBox(width: 12),
                            Switch(
                              value: isActive,
                              onChanged: (value) {
                                setState(() {
                                  isActive = value;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    );
        
                    if (isWide) {
                      return Row(
                        children: [
                          avatar,
                          const SizedBox(width: 24),
                          Expanded(child: info),
                        ],
                      );
                    }
        
                    return Column(
                      children: [
                        avatar,
                        const SizedBox(height: 16),
                        Align(alignment: Alignment.centerLeft, child: info),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                const items = [
                  InfoTile(
                    icon: Icons.email,
                    label: 'Email',
                    value: 'iswandi.saputra11@gmail.com',
                  ),
                  InfoTile(
                    icon: Icons.apartment,
                    label: 'Department',
                    value: 'IT Development',
                  ),
                  InfoTile(
                    icon: Icons.location_on,
                    label: 'Location',
                    value: 'Jakarta',
                  ),
                  InfoTile(
                    icon: Icons.badge,
                    label: 'Employee ID',
                    value: 'EMP-001',
                  ),
                ];
        
                if (constraints.maxWidth < 700) {
                  return Column(
                    children: [
                      for (var i = 0; i < items.length; i++) ...[
                        items[i],
                        if (i < items.length - 1) const SizedBox(height: 12),
                      ],
                    ],
                  );
                }
        
                return GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 3.6,
                  children: items,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
