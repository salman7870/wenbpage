// lib/features/compliance/control/controls_mock.dart

final List<Map<String, dynamic>> mockControls = List.generate(10, (i) {
  final index = i + 1;
  // rotate through some categories, statuses, priorities, owners, frameworks
  const categories = ['Access Control', 'Data Protection', 'Incident Management', 'Risk Management', 'Vendor Management'];
  const statuses   = ['implemented', 'in-progress', 'not-implemented', 'not-applicable'];
  const priorities = ['high', 'medium', 'low'];
  const ownersMap  = {
    "user1": {"name": "John Smith", "email": "john.smith@example.com"},
    "user2": {"name": "Sarah Johnson", "email": "sarah.johnson@example.com"},
    "user3": {"name": "Michael Brown", "email": "michael.brown@example.com"},
    "user4": {"name": "Emily Davis", "email": "emily.davis@example.com"},
    "user5": {"name": "David Wilson", "email": "david.wilson@example.com"},
  };
  final List<String> ownerKeys = ownersMap.keys.toList();

  const frameworks = [
    ['GDPR'],
    ['ISO 27001'],
    ['GDPR', 'ISO 27001'],
    ['PCI DSS'],
    ['HIPAA'],
    ['CCPA']
  ];
  const updates    = [
    '1 day ago',
    '2 days ago',
    '1 week ago',
    '3 weeks ago',
    '1 month ago'
  ];

  return {
    'id': 'CTRL-${index.toString().padLeft(3, '0')}',
    'name': switch (index % 5) {
      1 => 'Access Control Policy',
      2 => 'Data Encryption Standard',
      3 => 'Audit Logging Procedure',
      4 => 'Incident Response Plan',
      _ => 'User Access Review',
    },
    'category': categories[index % categories.length],
    'status': statuses[index % statuses.length],
    'priority': priorities[index % priorities.length],
    'description': 'This is a sample description for control #$index.',
    'progress': (index % 4) / 4,  // yields 0.0, 0.25, 0.5, 0.75
    'owner': ownerKeys[index % ownerKeys.length],
    'ownerName': ownersMap[ownerKeys[index % ownerKeys.length]]!['name'],
    'frameworks': frameworks[index % frameworks.length],
    'updated': updates[index % updates.length],
  };
});


class ControlMockData {
  static final List<String> categories = [
    "Access Control",
    "Data Protection",
    "Risk Management",
    "Incident Response",
    "Vendor Management",
  ];

  static final List<String> statuses = [
    "implemented",
    "in-progress",
    "not-implemented",
    "not-applicable",
  ];

  static final List<String> priorities = ["high", "medium", "low"];

  static final Map<String, Map<String, String>> owners = {
    "user1": {"name": "John Smith", "email": "john.smith@example.com"},
    "user2": {"name": "Sarah Johnson", "email": "sarah.johnson@example.com"},
    "user3": {"name": "Michael Brown", "email": "michael.brown@example.com"},
    "user4": {"name": "Emily Davis", "email": "emily.davis@example.com"},
    "user5": {"name": "David Wilson", "email": "david.wilson@example.com"},
  };

  static final List<String> availableFrameworks = [
    "GDPR",
    "HIPAA",
    "SOX",
    "ISO 27001",
    "PCI DSS",
    "CCPA",
  ];
}