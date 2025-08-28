import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_components/chips/tag_chip.dart';
import 'package:ui_components/avatar/avatar.dart';

import 'control_mock.dart';

class ControlsList extends StatefulWidget {
  const ControlsList({Key? key}) : super(key: key);

  @override
  State<ControlsList> createState() => _ControlsListState();
}

class _ControlsListState extends State<ControlsList> {
  final List<String> _selectedIds = [];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rows = mockControls;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: DataTable(
            onSelectAll: (all) {
              setState(() {
                if (all == true) {
                  _selectedIds
                    ..clear()
                    ..addAll(rows.map((r) => r['id'] as String));
                } else {
                  _selectedIds.clear();
                }
              });
            },
            showCheckboxColumn: true,
            headingRowHeight: 56,
            dataRowHeight: 60,
            columnSpacing: 56,
            horizontalMargin: 12,
            dividerThickness: 0.5,
            headingTextStyle: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
            dataTextStyle: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
            columns: const [
              DataColumn(label: Text('ID')),
              DataColumn(label: Text('Name')),
              DataColumn(label: Text('Category')),
              DataColumn(label: Text('Status')),
              DataColumn(label: Text('Priority')),
              DataColumn(label: Text('Progress')),
              DataColumn(label: Text('Owner')),
              DataColumn(label: Text('Frameworks')),
              DataColumn(label: Text('Last Updated')),
              DataColumn(label: SizedBox()), // “more” button
            ],
            rows: rows.map((r) {
              final id         = r['id']         as String;
              final name       = r['name']       as String;
              final category   = r['category']   as String;
              final status     = r['status']     as String;
              final priority   = r['priority']   as String;
              final progress   = r['progress']   as double;
              final owner      = r['owner']      as String;
              final ownerName  = r['ownerName']  as String;
              final frameworks = r['frameworks'] as List<String>;
              final updated    = r['updated']    as String;

              final selected = _selectedIds.contains(id);

              return DataRow(
                selected: selected,
                onSelectChanged: (yes) {
                  setState(() {
                    if (yes == true) {
                      _selectedIds.add(id);
                    } else {
                      _selectedIds.remove(id);
                    }
                  });
                },
                cells: [
                  // ID cell with GoRouter navigation
                  DataCell(
                    Text(id),
                    onTap: () => context.go('/compliance/controls/$id'),
                  ),

                  DataCell(Text(name)),
                  DataCell(Text(category)),
                  DataCell(_buildStatusChip(status, theme)),
                  DataCell(_buildPriorityChip(priority, theme)),
                  DataCell(Row(
                    children: [
                      Expanded(child: LinearProgressIndicator(value: progress)),
                      const SizedBox(width: 8),
                      Text('${(progress * 100).round()}%'),
                    ],
                  )),
                  DataCell(Row(
                    children: [
                      Avatar(initials: owner),
                      const SizedBox(width: 8),
                      Text(ownerName),
                    ],
                  )),
                  DataCell(Wrap(
                    spacing: 4,
                    children: frameworks.map((f) => TagChip(label: f)).toList(),
                  )),
                  DataCell(Text(updated)),

                  // “More” button also navigates
                  DataCell(
                    IconButton(
                      icon: Icon(Icons.more_horiz,
                          color: theme.colorScheme.onSurfaceVariant),
                      onPressed: () => context.go('/compliance/controls/$id'),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status, ThemeData theme) {
    Color bg;
    switch (status) {
      case 'Implemented':
        bg = Colors.green.shade100;
        break;
      case 'In Progress':
        bg = Colors.blue.shade100;
        break;
      case 'Not Implemented':
        bg = Colors.orange.shade100;
        break;
      case 'Not Applicable':
        bg = theme.colorScheme.surfaceVariant;
        break;
      default:
        bg = theme.colorScheme.surfaceVariant;
    }
    return Chip(
      label: Text(status),
      backgroundColor: bg,
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    );
  }

  Widget _buildPriorityChip(String priority, ThemeData theme) {
    Color bg;
    switch (priority) {
      case 'High':
        bg = Colors.red.shade100;
        break;
      case 'Medium':
        bg = Colors.yellow.shade100;
        break;
      case 'Low':
        bg = Colors.green.shade100;
        break;
      default:
        bg = theme.colorScheme.surfaceVariant;
    }
    return Chip(
      label: Text(priority),
      backgroundColor: bg,
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    );
  }
}
