import 'package:flutter/material.dart';
import 'package:ui_components/buttons/primary_button.dart' as ui_buttons;
import 'package:ui_components/buttons/secondary_button.dart';
import 'package:ui_components/tabs/toggle_tab.dart';
import 'controls_list.dart';
import 'controls_grid.dart';
import 'controls_filters.dart';
import 'new_control_dialog.dart';

class ControlsPage extends StatefulWidget {
  const ControlsPage({Key? key}) : super(key: key);

  @override
  State<ControlsPage> createState() => _ControlsPageState();
}

class _ControlsPageState extends State<ControlsPage> {
  bool _isGrid = false;
  bool _showFilters = false;

  void _toggleView(int idx) => setState(() => _isGrid = idx == 1);
  void _toggleFilters() => setState(() => _showFilters = !_showFilters);
  void _openNewControl() => showDialog(
    context: context,
    builder: (_) => NewControlDialog(
      open: true,
      onOpenChange: (bool value) {
        Navigator.of(context).pop();
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: title/subtitle + filter/new buttons
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Controls',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onBackground,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Manage and monitor all your compliance controls across frameworks.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onBackground.withOpacity(
                              0.7,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Action buttons
                  Row(
                    children: [
                      SecondaryButton(
                        icon: Icons.filter_list,
                        label: 'Filters',
                        onPressed: _toggleFilters,
                      ),
                      const SizedBox(width: 12),
                      ui_buttons.PrimaryButton(
                        icon: Icons.add,
                        label: 'New Control',
                        onPressed: _openNewControl,
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // List / Grid toggle
              ToggleTab(
                tabs: const ['List', 'Grid'],
                selectedIndex: _isGrid ? 1 : 0,
                onTap: _toggleView,
              ),

              const SizedBox(height: 12),

              // Filters panel
              if (_showFilters) const ControlsFilters(),

              const SizedBox(height: 8),

              // Main content (list or grid)
              Expanded(
                child: _isGrid ? const ControlsGrid() : const ControlsList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
