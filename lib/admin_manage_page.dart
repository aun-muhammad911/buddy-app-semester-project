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
  String city = 'All';
  String premium = 'All';
  String reportStatus = 'Open';

  final users = const [
    {
      'name': 'Sample Player',
      'email': 'player@example.com',
      'role': 'player',
      'premium': 'Normal',
      'status': 'Active',
      'city': 'Lahore',
    },
    {
      'name': 'Sample Captain',
      'email': 'captain@example.com',
      'role': 'player',
      'premium': 'Premium',
      'status': 'Active',
      'city': 'Karachi',
    },
  ];
  final teams = const [
    {
      'name': 'Sample Cricket XI',
      'sport': 'Cricket',
      'captain': 'Sample Captain',
      'players': '2/5',
      'city': 'Lahore',
      'area': 'Gulberg',
      'status': 'Open',
    },
    {
      'name': 'Sample Football Squad',
      'sport': 'Football',
      'captain': 'Sample Player',
      'players': '3/5',
      'city': 'Karachi',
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
      return (user['name']!.toLowerCase().contains(query) ||
              user['email']!.toLowerCase().contains(query)) &&
          (city == 'All' || user['city'] == city) &&
          (premium == 'All' || user['premium'] == premium);
    }).toList();
    final visibleTeams = teams.where((team) {
      return team['name']!.toLowerCase().contains(query) &&
          (city == 'All' || team['city'] == city);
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
        TextField(
          controller: searchController,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: isUsers ? 'Search users' : 'Search teams',
            prefixIcon: const Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: city,
          decoration: const InputDecoration(labelText: 'City'),
          items: ['All', 'Lahore', 'Karachi']
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: (value) => setState(() => city = value ?? 'All'),
        ),
        if (isUsers) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: ['All', 'Premium', 'Normal']
                .map(
                  (item) => ChoiceChip(
                    label: Text(item == 'All' ? 'All users' : '$item users'),
                    selected: premium == item,
                    onSelected: (_) => setState(() => premium = item),
                  ),
                )
                .toList(),
          ),
        ],
        const SizedBox(height: 16),
        if (isUsers && visibleUsers.isEmpty)
          const Text(
            'No users found.',
            style: TextStyle(color: AppColors.muted),
          ),
        if (!isUsers && visibleTeams.isEmpty)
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
              Text('Premium: ${user['premium']}'),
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
          ...visibleTeams.map(
            (team) => sampleCard([
              Text(
                team['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Sport: ${team['sport']}'),
              Text('Captain: ${team['captain']}'),
              Text('Players: ${team['players']}'),
              Text('City: ${team['city']}'),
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
