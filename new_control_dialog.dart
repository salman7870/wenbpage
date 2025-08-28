import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:ui_components/buttons/primary_button.dart';
import 'control_mock.dart';
// Ensure that control_mock.dart defines ControlMockData and is in the correct path.

// Define the form data structure
class ControlFormData {
  String name = '';
  String description = '';
  String? category;
  String status = 'not-implemented'; // Default value
  String priority = 'medium'; // Default value
  String? owner;
  List<String> frameworks = [];
  List<String> tags = [];
}

class NewControlDialog extends StatefulWidget {
  final bool open;
  final ValueChanged<bool> onOpenChange;

  const NewControlDialog({
    Key? key,
    required this.open,
    required this.onOpenChange,
  }) : super(key: key);

  @override
  State<NewControlDialog> createState() => _NewControlDialogState();
}

class _NewControlDialogState extends State<NewControlDialog> {
  final _formKey = GlobalKey<FormState>(); // Key for form validation
  final ControlFormData _formData = ControlFormData();
  final TextEditingController _tagNameController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _tagNameController.dispose();
    super.dispose();
  }

  // Helper to show a SnackBar (Flutter's equivalent of a toast)
  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _handleAddTag() {
    final tag = _tagNameController.text.trim();
    if (tag.isNotEmpty && !_formData.tags.contains(tag)) {
      setState(() {
        _formData.tags.add(tag);
        _tagNameController.clear();
      });
    }
  }

  void _handleRemoveTag(String tagToRemove) {
    setState(() {
      _formData.tags.remove(tagToRemove);
    });
  }

  void _handleAddFramework(String framework) {
    setState(() {
      if (!_formData.frameworks.contains(framework)) {
        _formData.frameworks.add(framework);
      }
    });
  }

  void _handleRemoveFramework(String frameworkToRemove) {
    setState(() {
      _formData.frameworks.remove(frameworkToRemove);
    });
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save(); // Save form fields to _formData

      // Basic validation for frameworks, as DropdownButtonFormField handles others
      if (_formData.frameworks.isEmpty) {
        _showSnackBar("At least one framework is required.", isError: true);
        return;
      }

      setState(() {
        _isSubmitting = true;
      });

      try {
        // Simulate API call
        await Future.delayed(const Duration(milliseconds: 1500));

        // Construct the new control object
        final newControl = {
          "controlId":
              "CTRL-${(DateTime.now().millisecondsSinceEpoch % 1000).toString().padLeft(3, '0')}",
          "name": _formData.name,
          "description": _formData.description,
          "category": _formData.category,
          "status": _formData.status,
          "priority": _formData.priority,
          "owner":
              ControlMockData.owners[_formData.owner], // Use ControlMockData
          "frameworks": _formData.frameworks,
          "lastUpdated": DateTime.now().toIso8601String(),
          "nextReview": DateTime.now()
              .add(const Duration(days: 90))
              .toIso8601String(),
          "implementationPercentage": _formData.status == "implemented"
              ? 100
              : _formData.status == "in-progress"
              ? 50
              : 0,
          "tags": _formData.tags,
        };

        // In a real app, you would call your addControl logic here
        print("New Control Created: $newControl"); // For demonstration

        _showSnackBar("Control created successfully!");
        _resetForm();
        widget.onOpenChange(false); // Close the dialog
      } catch (e) {
        _showSnackBar(
          "Failed to create control. Please try again.",
          isError: true,
        );
        print("Error creating control: $e");
      } finally {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    setState(() {
      _formData.name = '';
      _formData.description = '';
      _formData.category = null;
      _formData.status = 'not-implemented';
      _formData.priority = 'medium';
      _formData.owner = null;
      _formData.frameworks = [];
      _formData.tags = [];
      _tagNameController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Show the dialog only when `open` is true
    if (!widget.open) {
      return const SizedBox.shrink(); // Return an empty widget if not open
    }

    return AlertDialog(
      title: const Text('Create New Control'),
      contentPadding: const EdgeInsets.fromLTRB(
        24,
        20,
        24,
        0,
      ), // Adjust padding
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Adjust the radius as needed
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min, // Make column take minimum space
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add a new compliance control to your organization.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              // Control Name
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Control Name',
                  hintText: 'Enter control name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                initialValue: _formData.name,
                onSaved: (value) => _formData.name = value ?? '',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Control name cannot be empty.';
                  }
                  if (value.trim().length < 3) {
                    return 'Control name must be at least 3 characters.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Description
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Describe the purpose and scope of this control',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                initialValue: _formData.description,
                onSaved: (value) => _formData.description = value ?? '',
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Description cannot be empty.';
                  }
                  if (value.trim().length < 10) {
                    return 'Description must be at least 10 characters.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Category
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                value: _formData.category,
                hint: const Text('Select category'),
                // --- Start of changes for dropdown overflow ---
                isExpanded: true, // Crucial for making it take available width
                menuMaxHeight: 250, // Optional: Limit menu height
                items: ControlMockData.categories.map((category) {
                  // Use ControlMockData
                  return DropdownMenuItem(
                    value: category,
                    child: Text(
                      category,
                      overflow: TextOverflow
                          .ellipsis, // Prevent text overflow in item
                    ),
                  );
                }).toList(),
                // --- End of changes for dropdown overflow ---
                onChanged: (value) {
                  setState(() {
                    _formData.category = value;
                  });
                },
                onSaved: (value) => _formData.category = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Category is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Status
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                value: _formData.status,
                hint: const Text('Select status'),
                // --- Start of changes for dropdown overflow ---
                isExpanded: true,
                menuMaxHeight: 250,
                items: ControlMockData.statuses.map((status) {
                  // Use ControlMockData
                  String displayText = status
                      .replaceAll('-', ' ')
                      .toCapitalized();
                  return DropdownMenuItem(
                    value: status,
                    child: Text(displayText, overflow: TextOverflow.ellipsis),
                  );
                }).toList(),
                // --- End of changes for dropdown overflow ---
                onChanged: (value) {
                  setState(() {
                    _formData.status = value!;
                  });
                },
                onSaved: (value) => _formData.status = value!,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Status is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Priority
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Priority',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                value: _formData.priority,
                hint: const Text('Select priority'),
                // --- Start of changes for dropdown overflow ---
                isExpanded: true,
                menuMaxHeight: 250,
                items: ControlMockData.priorities.map((priority) {
                  // Use ControlMockData
                  String displayText = priority.toCapitalized();
                  return DropdownMenuItem(
                    value: priority,
                    child: Text(displayText, overflow: TextOverflow.ellipsis),
                  );
                }).toList(),
                // --- End of changes for dropdown overflow ---
                onChanged: (value) {
                  setState(() {
                    _formData.priority = value!;
                  });
                },
                onSaved: (value) => _formData.priority = value!,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Priority is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Owner
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Owner',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                value: _formData.owner,
                hint: const Text('Select owner'),
                // --- Start of changes for dropdown overflow ---
                isExpanded: true,
                menuMaxHeight: 250,
                items: ControlMockData.owners.entries.map((entry) {
                  // Use ControlMockData
                  return DropdownMenuItem(
                    value: entry.key,
                    child: Text(
                      entry.value['name']!,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
                // --- End of changes for dropdown overflow ---
                onChanged: (value) {
                  setState(() {
                    _formData.owner = value;
                  });
                },
                onSaved: (value) => _formData.owner = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Owner is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              // Frameworks
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Frameworks',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: ControlMockData.availableFrameworks.map((
                      framework,
                    ) {
                      // Use ControlMockData
                      final isSelected = _formData.frameworks.contains(
                        framework,
                      );
                      return ChoiceChip(
                        label: Text(framework),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) {
                            _handleAddFramework(framework);
                          } else {
                            _handleRemoveFramework(framework);
                          }
                        },
                        selectedColor: Theme.of(
                          context,
                        ).colorScheme.primary.withOpacity(0.1),
                        checkmarkColor: Theme.of(context).colorScheme.primary,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.onSurface,
                        ),
                        side: BorderSide(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.outline,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select the frameworks this control applies to.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Tags
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tags', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _tagNameController,
                          decoration: const InputDecoration(
                            hintText: 'Add tags...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(8),
                                bottomLeft: Radius.circular(8),
                              ),
                            ),
                          ),
                          onSubmitted: (_) => _handleAddTag(),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.secondary,
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(8),
                            bottomRight: Radius.circular(8),
                          ),
                        ),
                        child: IconButton(
                          icon: Icon(
                            LucideIcons.plus,
                            color: Theme.of(context).colorScheme.onSecondary,
                          ),
                          onPressed: _handleAddTag,
                          tooltip: 'Add Tag',
                        ),
                      ),
                    ],
                  ),
                  if (_formData.tags.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Wrap(
                        spacing: 8.0,
                        runSpacing: 8.0,
                        children: _formData.tags.map((tag) {
                          return Chip(
                            label: Text(tag),
                            deleteIcon: const Icon(LucideIcons.x, size: 16),
                            onDeleted: () => _handleRemoveTag(tag),
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.secondaryContainer,
                            labelStyle: TextStyle(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSecondaryContainer,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    'Add tags to help categorize and find this control.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.all(24),
      actions: [
        TextButton(
          // If _isSubmitting is true, onPressed will be null, disabling the button.
          // Otherwise, it will be a non-nullable function.
          onPressed: _isSubmitting
              ? null
              : () {
                  widget.onOpenChange(false);
                },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(0, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text('Cancel'),
        ),
        PrimaryButton(
          icon: LucideIcons.check,
          label: 'Create Control',
          // If _isSubmitting is true, onPressed will be null, disabling the button.
          // Otherwise, it will call _submitForm().
          onPressed: _isSubmitting ? null : _submitForm,
        ),
      ],
    );
  }
}

// Extension to capitalize strings for display
extension StringExtension on String {
  String toCapitalized() =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';
}

// --- Main App to demonstrate the dialog ---
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDialogOpen = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Control Dialog Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.red.shade700, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.red.shade700, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          hintStyle: TextStyle(color: Colors.grey.shade500),
          labelStyle: TextStyle(color: Colors.grey.shade700),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Control Dialog Demo'),
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isDialogOpen = true;
                  });
                },
                child: const Text('Open New Control Dialog'),
              ),
              const SizedBox(height: 20),
              const Text(
                'Submitted Controls (check console):',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
      builder: (context, child) {
        return Stack(
          children: [
            child!,
            // Only show the dialog if _isDialogOpen is true
            if (_isDialogOpen)
              NewControlDialog(
                open: _isDialogOpen,
                onOpenChange: (open) {
                  setState(() {
                    _isDialogOpen = open;
                  });
                },
              ),
          ],
        );
      },
    );
  }
}
