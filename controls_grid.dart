import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'control_mock.dart';
import 'controls_card.dart';

class ControlsGrid extends StatelessWidget {
  const ControlsGrid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = mockControls; // List<Map<String,dynamic>> from control_mock.dart

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 12,
        childAspectRatio: 1.4,
      ),
      itemCount: items.length,
      itemBuilder: (context, idx) {
        final c = items[idx];
        return GestureDetector(
          onTap: () {
            // Navigate to the control overview
            context.go('/compliance/controls/${c['id']}');
          },
          child: ControlCard(
            id: c['id'] as String,
            name: c['name'] as String,
            description: c['description'] as String? ?? '',
            status: c['status'] as String? ?? 'Unknown',
            priority: c['priority'] as String? ?? 'N/A',
            category: c['category'] as String? ?? '',
            progress: c['progress'] as double? ?? 0.0,
            ownerInitials: c['owner'] as String? ?? '',
            ownerName: c['ownerName'] as String? ?? '',
            updated: c['updated'] as String? ?? '',
            // Optionally expose an action button or icon inside your ControlCard
            // onAction: () {
            //   // e.g. view details
            //   context.go('/compliance/controls/${c['id']}');
            // },
          ),
        );
      },
    );
  }
}
