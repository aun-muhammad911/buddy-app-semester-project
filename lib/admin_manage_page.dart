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
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(20),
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
        boxShadow: const [
          BoxShadow(
            color: Color(0x10F84527),
            blurRadius: 20,
            offset: Offset(0, 6),
          ),
        ],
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        border: Border.all(color: color.withAlpha(80)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(label, style: const TextStyle(color: AppColors.muted)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget sampleLabel() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'SAMPLE DATA',
        style: TextStyle(
          color: AppColors.primary,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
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
        sampleLabel(),
        const SizedBox(height: 16),
        if (widget.reports.isEmpty)
          const Text(
            'No reports submitted yet.',
            style: TextStyle(color: AppColors.muted),
          ),
        for (final report in widget.reports)
          sampleCard([
            Row(
              children: [
                const Icon(Icons.report_outlined, color: AppColors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    report['type']!,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text(
                  'Priority',
                  style: TextStyle(color: AppColors.muted),
                ),
                statusBadge(report['priority']!),
              ],
            ),
            const Divider(height: 24),
            Text(
              'Reported by ${report['reporter']} about ${report['team']}',
              style: const TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 8),
            Text(report['description']!),
            const SizedBox(height: 16),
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
      sampleLabel(),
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
            Row(
              children: [
                const Icon(
                  Icons.person_outline,
                  color: AppColors.primary,
                  size: 28,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user['name']!,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        user['email']!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            detailRow('Role', user['role']!),
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text('Status', style: TextStyle(color: AppColors.muted)),
                statusBadge(user['status']!),
              ],
            ),
            const Divider(height: 24),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: () => widget.onBlock(user),
                  icon: const Icon(Icons.block_outlined, size: 18),
                  label: Text(
                    user['status'] == 'Blocked' ? 'Unblock' : 'Block',
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => widget.onRemoveUser(user),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFB42318),
                    side: const BorderSide(color: Color(0xFFF0C9C5)),
                  ),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Remove'),
                ),
              ],
            ),
          ]),
        )
      else
        ...widget.teams.map(
          (team) => sampleCard([
            Row(
              children: [
                const Icon(
                  Icons.flag_outlined,
                  color: AppColors.primary,
                  size: 28,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        team['name']!,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        team['sport']!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            detailRow('Captain', team['captain']!),
            detailRow('Players', team['players']!),
            detailRow('Area', team['area']!),
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text('Status', style: TextStyle(color: AppColors.muted)),
                statusBadge(team['status']!),
              ],
            ),
            const Divider(height: 24),
            OutlinedButton.icon(
              onPressed: () => widget.onDeleteTeam(team),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFB42318),
                side: const BorderSide(color: Color(0xFFF0C9C5)),
              ),
              icon: const Icon(Icons.delete_outline, size: 18),
              label: const Text('Delete team'),
            ),
          ]),
        ),
    ]);
  }
}
