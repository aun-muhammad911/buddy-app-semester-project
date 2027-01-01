import 'package:flutter/material.dart';
import 'app_colors.dart';

class AdminManagePage extends StatefulWidget {
  final String section;

  const AdminManagePage({super.key, required this.section});

  @override
  State<AdminManagePage> createState() => _AdminManagePageState();
}

class _AdminManagePageState extends State<AdminManagePage> {
  final searchController = TextEditingController();
  String reportStatus = 'Open';

  final users = const [
    {
      'name': 'Sample Player',
      'email': 'player@example.com',
      'role': 'player',
      'status': 'Active',
    },
    {
      'name': 'Sample Captain',
      'email': 'captain@example.com',
      'role': 'player',
      'status': 'Active',
    },
  ];
  final teams = const [
    {
      'name': 'Sample Cricket XI',
      'sport': 'Cricket',
      'captain': 'Sample Captain',
      'players': '2/5',
      'area': 'Gulberg',
      'status': 'Open',
    },
    {
      'name': 'Sample Football Squad',
      'sport': 'Football',
      'captain': 'Sample Player',
      'players': '3/5',
      'area': 'Clifton',
      'status': 'Open',
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void showPreviewMessage() {
    // shortcut: sample records par actions sirf preview hain; real data aur changes backend ke sath aayenge.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sample preview only. No real data was changed.'),
      ),
    );
  }

  Widget sampleCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.section == 'Reports & Complaints') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Reports & Complaints',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Sample preview',
            style: TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 16),
          sampleCard([
            const Text(
              'Team report',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Reported by Sample Player about Sample Cricket XI',
              style: TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 8),
            const Text('Sample report description.'),
            const SizedBox(height: 12),
            const Text(
              'Priority: Normal',
              style: TextStyle(color: AppColors.primary),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: reportStatus,
              decoration: const InputDecoration(labelText: 'Status'),
              items: ['Open', 'Reviewing', 'Resolved']
                  .map(
                    (status) =>
                        DropdownMenuItem(value: status, child: Text(status)),
                  )
                  .toList(),
              onChanged: (value) =>
                  setState(() => reportStatus = value ?? 'Open'),
            ),
          ]),
        ],
      );
    }

    final isUsers = widget.section == 'Manage Users';
    final query = searchController.text.trim().toLowerCase();
    final visibleUsers = users.where((user) {
      return user['name']!.toLowerCase().contains(query) ||
          user['email']!.toLowerCase().contains(query);
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isUsers ? 'Community Members' : 'Team Requests',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text('Sample preview', style: TextStyle(color: AppColors.muted)),
        const SizedBox(height: 16),
        if (isUsers) ...[
          TextField(
            controller: searchController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Search users',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 16),
        if (isUsers && visibleUsers.isEmpty)
          const Text(
            'No users found.',
            style: TextStyle(color: AppColors.muted),
          ),
        if (!isUsers && teams.isEmpty)
          const Text(
            'No teams found.',
            style: TextStyle(color: AppColors.muted),
          ),
        if (isUsers)
          ...visibleUsers.map(
            (user) => sampleCard([
              Text(
                user['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                user['email']!,
                style: const TextStyle(color: AppColors.muted),
              ),
              const SizedBox(height: 8),
              Text('Role: ${user['role']}'),
              Text('Status: ${user['status']}'),
              Row(
                children: [
                  TextButton(
                    onPressed: showPreviewMessage,
                    child: const Text('Block'),
                  ),
                  TextButton(
                    onPressed: showPreviewMessage,
                    child: const Text('Remove'),
                  ),
                ],
              ),
            ]),
          )
        else
          ...teams.map(
            (team) => sampleCard([
              Text(
                team['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Sport: ${team['sport']}'),
              Text('Captain: ${team['captain']}'),
              Text('Players: ${team['players']}'),
              Text('Area: ${team['area']}'),
              Text('Status: ${team['status']}'),
              TextButton(
                onPressed: showPreviewMessage,
                child: const Text('Delete team'),
              ),
            ]),
          ),
      ],
    );
  }
}
