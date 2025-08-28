import 'package:flutter/material.dart';
import 'package:core/theme.dart';
import 'package:ui_components/buttons/secondary_button.dart';
import 'package:ui_components/tabs/toggle_tab.dart';
import 'control_mock.dart';

class ControlEvidencePage extends StatefulWidget {
  final String controlId;
  const ControlEvidencePage({Key? key, required this.controlId}) : super(key: key);

  @override
  _ControlEvidencePageState createState() => _ControlEvidencePageState();
}

class _ControlEvidencePageState extends State<ControlEvidencePage> {
  String _search = '';
  String _status = 'All';
  int _subTab = 0;
  List<Map<String, dynamic>> get _all => mockControlEvidence;

  List<Map<String, dynamic>> get _filtered {
    final byTab = _subTab == 0
        ? _all
        : _all.where((e) => e['status'] == ['Approved','Pending','Rejected'][_subTab - 1]).toList();
    return byTab.where((e) {
      final s = e['status'] as String;
      if (_status != 'All' && s != _status) return false;
      final t = e['title'] as String;
      if (_search.isNotEmpty && !t.toLowerCase().contains(_search.toLowerCase())) return false;
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Top filters
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search evidence…',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onChanged: (v) => setState(() => _search = v),
                ),
              ),
              const SizedBox(width: 12),
              DropdownButton<String>(
                value: _status,
                items: ['All','Approved','Pending','Rejected']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s, style: text.bodyMedium)))
                    .toList(),
                onChanged: (v) => setState(() => _status = v!),
              ),
              const Spacer(),
              SecondaryButton(label: 'Export', onPressed: () {/* TODO */}),
              const SizedBox(width: 8),
              SecondaryButton(label: 'Upload', onPressed: () {/* TODO */}),
            ],
          ),

          const SizedBox(height: 16),
          // Sub-tabs
          ToggleTab(
            tabs: const ['All','Approved','Pending','Rejected'],
            selectedIndex: _subTab,
            onTap: (i) => setState(() => _subTab = i),
          ),

          const SizedBox(height: 16),
          // Grid
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, childAspectRatio: 1.2, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: _filtered.length,
              itemBuilder: (_, i) {
                final e = _filtered[i];
                return Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardTheme.color ?? cs.surfaceVariant,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: cs.outline),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(e['type'] == 'link' ? Icons.link : Icons.insert_drive_file, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(e['title'], style: text.titleMedium, overflow: TextOverflow.ellipsis),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(e['id'], style: text.bodySmall),
                      const SizedBox(height: 8),
                      Text(e['description'], style: text.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                      const Spacer(),
                      Text('Submitted: ${e['submitted']}', style: text.labelSmall),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
