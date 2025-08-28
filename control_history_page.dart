import 'package:flutter/material.dart';
import 'package:core/theme.dart';
import 'control_mock.dart'; 


class ControlHistoryPage extends StatelessWidget {
  final String controlId;
  const ControlHistoryPage({Key? key, required this.controlId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final entries = mockControlHistory; // List<Map<String,String>>
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView.separated(
        itemCount: entries.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (ctx, i) {
          final h = entries[i];
          return ListTile(
            leading: Icon(Icons.history, color: Theme.of(context).colorScheme.primary),
            title: Text(h['action']!, style: text.bodyMedium),
            subtitle: Text(h['date']!, style: text.bodySmall),
            trailing: Text(h['user']!, style: text.bodySmall),
          );
        },
      ),
    );
  }
}
