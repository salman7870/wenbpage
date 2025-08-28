import 'package:flutter/material.dart';
import 'package:ui_components/buttons/secondary_button.dart';
import 'control_mock.dart';
class ControlsFilters extends StatelessWidget {
  const ControlsFilters({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outline),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Heading
          Text(
            'Filters',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Fields row
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              // Search field
              SizedBox(
                width: 200,
                child: TextField(
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    hintText: 'Search controls…',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    filled: true,
                    fillColor: theme.colorScheme.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // Status dropdown
              SizedBox(
                width: 200,
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    filled: true,
                    fillColor: theme.colorScheme.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  hint: const Text('All statuses'),
                  items: const [
                    DropdownMenuItem(value: 'Implemented', child: Text('Implemented')),
                    DropdownMenuItem(value: 'In Progress', child: Text('In Progress')),
                    DropdownMenuItem(value: 'Not Implemented', child: Text('Not Implemented')),
                  ],
                  onChanged: (_) {},
                ),
              ),

              // Category dropdown
              SizedBox(
                width: 200,
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    filled: true,
                    fillColor: theme.colorScheme.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  hint: const Text('All categories'),
                  items: const [
                    DropdownMenuItem(value: 'Access Control', child: Text('Access Control')),
                    DropdownMenuItem(value: 'Data Protection', child: Text('Data Protection')),
                    DropdownMenuItem(value: 'Incident Response', child: Text('Incident Response')),
                  ],
                  onChanged: (_) {},
                ),
              ),

              // Priority dropdown
              SizedBox(
                width: 160,
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    filled: true,
                    fillColor: theme.colorScheme.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  hint: const Text('All priorities'),
                  items: const [
                    DropdownMenuItem(value: 'High', child: Text('High')),
                    DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                    DropdownMenuItem(value: 'Low', child: Text('Low')),
                  ],
                  onChanged: (_) {},
                ),
              ),

              // Framework dropdown
              SizedBox(
                width: 180,
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    filled: true,
                    fillColor: theme.colorScheme.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  hint: const Text('All frameworks'),
                  items: const [
                    DropdownMenuItem(value: 'GDPR', child: Text('GDPR')),
                    DropdownMenuItem(value: 'ISO 27001', child: Text('ISO 27001')),
                    DropdownMenuItem(value: 'HIPAA', child: Text('HIPAA')),
                  ],
                  onChanged: (_) {},
                ),
              ),

              // Owner dropdown
              SizedBox(
                width: 180,
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    filled: true,
                    fillColor: theme.colorScheme.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  hint: const Text('All owners'),
                  items: const [
                    DropdownMenuItem(value: 'JS', child: Text('John Smith')),
                    DropdownMenuItem(value: 'SJ', child: Text('Sarah Johnson')),
                    DropdownMenuItem(value: 'MB', child: Text('Michael Brown')),
                  ],
                  onChanged: (_) {},
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Apply button aligned to bottom right
          Align(
            alignment: Alignment.centerRight,
            child: SecondaryButton(
              icon: Icons.check,
              label: 'Apply Filters',
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
