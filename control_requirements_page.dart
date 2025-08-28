import 'package:flutter/material.dart';
import 'package:core/theme.dart';
import 'package:ui_components/tabs/toggle_tab.dart';
import 'package:ui_components/buttons/secondary_button.dart';
import 'control_mock.dart';

class ControlRequirementsPage extends StatefulWidget {
  final String controlId;
  const ControlRequirementsPage({Key? key, required this.controlId}) : super(key: key);

  @override
  _ControlRequirementsPageState createState() => _ControlRequirementsPageState();
}

class _ControlRequirementsPageState extends State<ControlRequirementsPage> {
  String _search = '';
  String _status = 'All';
  String _category = 'All';

  List<Map<String, String>> get _all => mockControlRequirements;
  List<Map<String, String>> get _filtered => _all.where((r) {
    final matchSearch = r['id']!.toLowerCase().contains(_search.toLowerCase()) ||
        r['title']!.toLowerCase().contains(_search.toLowerCase());
    final matchStatus = _status == 'All' || r['status'] == _status;
    final matchCat = _category == 'All' || r['category'] == _category;
    return matchSearch && matchStatus && matchCat;
  }).toList();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Filters row
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search requirements…',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onChanged: (v) => setState(() => _search = v),
                ),
              ),
              const SizedBox(width: 12),
              DropdownButton<String>(
                value: _status,
                items: ['All', 'Implemented', 'Pending', 'Failed']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s, style: text.bodyMedium)))
                    .toList(),
                onChanged: (v) => setState(() => _status = v!),
              ),
              const SizedBox(width: 12),
              DropdownButton<String>(
                value: _category,
                items: ['All', 'Security', 'Operations', 'Compliance']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c, style: text.bodyMedium)))
                    .toList(),
                onChanged: (v) => setState(() => _category = v!),
              ),
              const Spacer(),
              SecondaryButton(label: 'Export', onPressed: () {/* TODO */}),
              const SizedBox(width: 8),
              SecondaryButton(label: '+ Add Req', onPressed: () {/* TODO */}),
            ],
          ),
          const SizedBox(height: 16),
          // List
          Expanded(
            child: ListView.separated(
              itemCount: _filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (ctx, i) {
                final r = _filtered[i];
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${r['id']}: ${r['title']}',
                            style: text.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(r['description']!, style: text.bodySmall),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Chip(label: Text(r['status']!, style: const TextStyle(fontSize: 10))),
                            const SizedBox(width: 8),
                            Chip(label: Text(r['category']!, style: const TextStyle(fontSize: 10))),
                            const Spacer(),
                            Text('Assignee: ${r['assignee']}', style: text.bodySmall),
                          ],
                        ),
                      ],
                    ),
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
