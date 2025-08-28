import 'package:flutter/material.dart';
import 'package:ui_components/chips/tag_chip.dart';
import 'package:ui_components/avatar/avatar.dart';
import 'control_mock.dart';
class ControlCard extends StatelessWidget {
  final String id;
  final String name;
  final String description;
  final String status;
  final String priority;
  final String category;
  final double progress;       // 0.0–1.0
  final String ownerInitials;
  final String ownerName;
  final String updated;

  const ControlCard({
    super.key,
    required this.id,
    required this.name,
    required this.description,
    required this.status,
    required this.priority,
    required this.category,
    required this.progress,
    required this.ownerInitials,
    required this.ownerName,
    required this.updated,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: theme.colorScheme.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: icon, ID, menu
            Row(
              children: [
                Icon(Icons.shield_outlined, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(id, style: theme.textTheme.titleSmall),
                const Spacer(),
                Icon(Icons.more_horiz, size: 20, color: theme.colorScheme.onSurfaceVariant),
              ],
            ),
            const SizedBox(height: 8),

            // Title + description
            Text(name, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              description,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),

            // Status / Priority / Category row
            Row(
              children: [
                TagChip(label: status),        // you can override colors in TagChip
                const SizedBox(width: 8),
                TagChip(label: priority),
                const Spacer(),
                TagChip(label: category),
              ],
            ),
            const SizedBox(height: 12),

            // Implementation bar
            Text('Implementation: ${(progress * 100).round()}%',
                style: theme.textTheme.bodySmall),
            const SizedBox(height: 4),
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 12),

            // Footer: avatar + name + updated
            Row(
              children: [
                Avatar(initials: ownerInitials),
                const SizedBox(width: 8),
                Text(ownerName, style: theme.textTheme.bodySmall),
                const Spacer(),
                Text('Updated $updated', style: theme.textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
