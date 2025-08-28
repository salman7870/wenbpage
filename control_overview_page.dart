// lib/features/compliance/control/control_overview_page.dart

import 'package:flutter/material.dart';
import 'package:core/theme.dart';
import 'package:ui_components/avatar/avatar.dart';
import 'package:ui_components/chips/tag_chip.dart';
import 'package:ui_components/buttons/secondary_button.dart';

/// TODO: Replace with real data lookup by controlId
final Map<String, dynamic> _controlMock = {
  'id': 'CTRL-001',
  'name': 'Access Control Policy',
  'description': 'Ensures proper access control measures are in place and maintained.',
  'status': 'Implemented',
  'progress': 0.7,
  'priority': 'High',
  'category': 'Access Control',
  'tags': ['security', 'access'],
  'ownerInitials': 'JS',
  'ownerName': 'John Smith',
  'ownerEmail': 'john.smith@example.com',
  'lastUpdated': 'June 1, 2025',
  'nextReview': 'Sept 1, 2025',
  'frameworks': ['GDPR', 'ISO 27001'],
};

class ControlOverviewPage extends StatelessWidget {
  final String controlId;

  const ControlOverviewPage({Key? key, required this.controlId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // In a real app, fetch by controlId instead of using the mock:
    final ctrl = _controlMock;
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status & Progress
          _infoCard(
            context,
            title: 'Status & Progress',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Chip(label: Text(ctrl['status']), backgroundColor: cs.primaryContainer),
                const SizedBox(height: 12),
                Text('${(ctrl['progress'] * 100).round()}% Complete', style: text.bodyMedium),
                const SizedBox(height: 4),
                LinearProgressIndicator(value: ctrl['progress']),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Priority & Category
          _infoCard(
            context,
            title: 'Priority & Category',
            child: Row(
              children: [
                Text('Priority:', style: text.bodyMedium),
                const SizedBox(width: 8),
                Chip(label: Text(ctrl['priority']), backgroundColor: cs.errorContainer),
                const SizedBox(width: 16),
                Text('Category:', style: text.bodyMedium),
                const SizedBox(width: 8),
                Chip(label: Text(ctrl['category']), backgroundColor: cs.surfaceVariant),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Owner & Dates
          _infoCard(
            context,
            title: 'Owner & Dates',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Avatar(initials: ctrl['ownerInitials']),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ctrl['ownerName'], style: text.bodyMedium),
                        Text(ctrl['ownerEmail'], style: text.bodySmall),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text('Last Updated: ${ctrl['lastUpdated']}', style: text.bodySmall),
                Text('Next Review: ${ctrl['nextReview']}', style: text.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Frameworks & Tags
          _infoCard(
            context,
            title: 'Frameworks & Tags',
            child: Wrap(
              spacing: 8,
              children: [
                ...ctrl['frameworks'].map<Widget>((f) => TagChip(label: f)),
                ...ctrl['tags'].map<Widget>((t) => TagChip(label: t)),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Full Description
          _infoCard(
            context,
            title: 'Description',
            child: Text(ctrl['description'], style: text.bodyMedium),
          ),

          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: SecondaryButton(
              label: 'Edit Control Details',
              onPressed: () {
                // TODO: navigate to edit screen
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(BuildContext context, {required String title, required Widget child}) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
