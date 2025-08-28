// lib/features/compliance/control/control_detail_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:core/theme.dart';
import 'package:ui_components/tabs/toggle_tab.dart';
import 'package:ui_components/buttons/secondary_button.dart';
import 'package:ui_components/avatar/avatar.dart';
import 'package:ui_components/chips/tag_chip.dart';

import 'control_overview_page.dart';
import 'control_requirements_page.dart';
import 'control_evidence_page.dart';
import 'control_history_page.dart';
import 'control_settings_page.dart';

/// TODO: Replace with real API lookup by controlId
final Map<String, dynamic> _controlMock = {
  'id': 'CTRL-001',
  'name': 'Access Control Policy',
  'description': 'Ensures proper access control measures are in place and maintained.',
  'status': 'Implemented',
  'progress': 1.0,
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

class ControlDetailPage extends StatefulWidget {
  final String controlId;
  const ControlDetailPage({Key? key, required this.controlId}) : super(key: key);

  @override
  State<ControlDetailPage> createState() => _ControlDetailPageState();
}

class _ControlDetailPageState extends State<ControlDetailPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    // Always start on the Overview tab
    _tabs = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = _controlMock; // TODO: fetch real data
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    if (ctrl.isEmpty) {
      return const Scaffold(body: Center(child: Text('Control not found')));
    }

    // Build the deep-link base and tab paths
    final base = '/compliance/controls/${widget.controlId}';
    final tabPaths = [
      base,
      '$base/requirements',
      '$base/evidence',
      '$base/history',
      '$base/settings',
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: Text(ctrl['name'] as String),
        actions: [
          SecondaryButton(label: 'Report', onPressed: () {}),
          const SizedBox(width: 8),
          SecondaryButton(label: 'Edit', onPressed: () {}),
          const SizedBox(width: 8),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: cs.error),
              foregroundColor: cs.error,
            ),
            onPressed: () {},
            child: const Text('Delete'),
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: ToggleTab(
            tabs: const ['Overview', 'Requirements', 'Evidence', 'History', 'Settings'],
            selectedIndex: _tabs.index,
            onTap: (i) {
              _tabs.animateTo(i);
              context.go(tabPaths[i]);
            },
          ),
        ),
      ),
      body: Column(
        children: [
          // (Optional) Hero / Info section here...

          Expanded(
            child: TabBarView(
              controller: _tabs,
              children: [
                ControlOverviewPage(controlId: widget.controlId),
                ControlRequirementsPage(controlId: widget.controlId),
                ControlEvidencePage(controlId: widget.controlId),
                ControlHistoryPage(controlId: widget.controlId),
                ControlSettingsPage(controlId: widget.controlId),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
