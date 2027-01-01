import 'package:flutter/material.dart';
import 'app_colors.dart';

class AdminManagePage extends StatefulWidget {
  final String section;
  final List<Map<String, String>> users;
  final List<Map<String, String>> teams;
  final List<Map<String, String>> reports;
  final void Function(Map<String, String>) onBlock;
  final void Function(Map<String, String>) onRemoveUser;
  final void Function(Map<String, String>) onDeleteTeam;
  final void Function(Map<String, String>, String) onReportStatus;

  const AdminManagePage({
    super.key,
    required this.section,
    required this.users,
    required this.teams,
    required this.reports,
    required this.onBlock,
    required this.onRemoveUser,
    required this.onDeleteTeam,
    required this.onReportStatus,
  });

  @override
  State<AdminManagePage> createState() => _AdminManagePageState();
}

class _AdminManagePageState extends State<AdminManagePage> {
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Widget sampleCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget panel(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget statusBadge(String status) {
    Color color = AppColors.primary;
    Color background = AppColors.secondary;
    if (status == 'Active' || status == 'Open' || status == 'Resolved') {
      color = const Color(0xFF15803D);
      background = const Color(0xFFECFDF3);
    } else if (status == 'Blocked' || status == 'High') {
      color = const Color(0xFFB42318);
      background = const Color(0xFFFEF3F2);
    }
    return Chip(
      label: Text(
        status,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
      backgroundColor: background,
      side: BorderSide(color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.section == 'Reports & Complaints') {
      return panel([
        const Text(
          'Reports & Complaints',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text('Sample preview', style: TextStyle(color: AppColors.muted)),
        const SizedBox(height: 16),
        if (widget.reports.isEmpty)
          const Text(
            'No reports submitted yet.',
            style: TextStyle(color: AppColors.muted),
          ),
        for (final report in widget.reports)
          sampleCard([
            Text(
              report['type']!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Reported by ${report['reporter']} about ${report['team']}',
              style: const TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 8),
            Text(report['description']!),
            const SizedBox(height: 12),
            Wrap(
              children: [
                const Text('Priority: '),
                statusBadge(report['priority']!),
              ],
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              key: ValueKey(report['status']),
              initialValue: report['status'],
              decoration: const InputDecoration(labelText: 'Status'),
              items: ['Open', 'Reviewing', 'Resolved']
                  .map(
                    (status) =>
                        DropdownMenuItem(value: status, child: Text(status)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) widget.onReportStatus(report, value);
              },
            ),
          ]),
      ]);
    }

    final isUsers = widget.section == 'Manage Users';
    final query = searchController.text.trim().toLowerCase();
    final visibleUsers = widget.users.where((user) {
      return user['name']!.toLowerCase().contains(query) ||
          user['email']!.toLowerCase().contains(query);
    }).toList();

    return panel([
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
        const Text('No users found.', style: TextStyle(color: AppColors.muted)),
      if (!isUsers && widget.teams.isEmpty)
        const Text('No teams found.', style: TextStyle(color: AppColors.muted)),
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
            Wrap(
              children: [const Text('Status: '), statusBadge(user['status']!)],
            ),
            Wrap(
              children: [
                TextButton(
                  onPressed: () => widget.onBlock(user),
                  child: Text(
                    user['status'] == 'Blocked' ? 'Unblock' : 'Block',
                  ),
                ),
                TextButton(
                  onPressed: () => widget.onRemoveUser(user),
                  child: const Text('Remove'),
                ),
              ],
            ),
          ]),
        )
      else
        ...widget.teams.map(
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
            Wrap(
              children: [const Text('Status: '), statusBadge(team['status']!)],
            ),
            TextButton(
              onPressed: () => widget.onDeleteTeam(team),
              child: const Text('Delete team'),
            ),
          ]),
        ),
    ]);
  }
}
