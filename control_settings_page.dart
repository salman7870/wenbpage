import 'package:flutter/material.dart';
import 'package:core/theme.dart';
import 'package:ui_components/buttons/secondary_button.dart';
import 'control_mock.dart';
class ControlSettingsPage extends StatefulWidget {
  final String controlId;
  const ControlSettingsPage({Key? key, required this.controlId}) : super(key: key);

  @override
  _ControlSettingsPageState createState() => _ControlSettingsPageState();
}

class _ControlSettingsPageState extends State<ControlSettingsPage> {
  final _name = TextEditingController(text: 'Access Control Policy');
  final _desc = TextEditingController(text: '…description…');
  String _status = 'Implemented';
  String _priority = 'High';
  bool _autoReview = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          Text('Settings for ${widget.controlId}',
              style: text.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),

          // Name
          TextField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Control Name', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),

          // Description
          TextField(
            controller: _desc,
            decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
            maxLines: 3,
          ),
          const SizedBox(height: 12),

          // Status & Priority
          DropdownButtonFormField<String>(
            value: _status,
            decoration: const InputDecoration(labelText: 'Status', border: OutlineInputBorder()),
            items: ['Implemented','Pending','Not Implemented']
                .map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (v) => setState(() => _status = v!),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _priority,
            decoration: const InputDecoration(labelText: 'Priority', border: OutlineInputBorder()),
            items: ['High','Medium','Low']
                .map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
            onChanged: (v) => setState(() => _priority = v!),
          ),
          const SizedBox(height: 12),

          // Automation toggle
          SwitchListTile(
            title: const Text('Automatic Reviews'),
            subtitle: const Text('Schedule automatic review reminders'),
            value: _autoReview,
            onChanged: (v) => setState(() => _autoReview = v),
          ),
          const SizedBox(height: 24),

          // Actions
          Row(
            children: [
              Expanded(
                child: SecondaryButton(
                  label: 'Save Changes',
                  onPressed: () {/* TODO */},
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: () {/* TODO */},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: cs.error),
                  foregroundColor: cs.error,
                ),
                child: const Text('Delete Control'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
