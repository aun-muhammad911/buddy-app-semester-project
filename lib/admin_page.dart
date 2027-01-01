import 'package:flutter/material.dart';
import 'admin_login_page.dart';
import 'admin_manage_page.dart';
import 'app_colors.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  String section = 'Dashboard Overview';
  final scrollController = ScrollController();
  final users = <Map<String, String>>[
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
  final teams = <Map<String, String>>[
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
  final reports = <Map<String, String>>[
    {
      'type': 'Team report',
      'reporter': 'Sample Player',
      'team': 'Sample Cricket XI',
      'description': 'Sample report description.',
      'priority': 'Normal',
      'status': 'Open',
    },
  ];
  final activity = <String>[];

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void toggleBlock(Map<String, String> user) {
    setState(() {
      user['status'] = user['status'] == 'Blocked' ? 'Active' : 'Blocked';
      activity.insert(
        0,
        '${user['status'] == 'Blocked' ? 'Blocked' : 'Unblocked'} ${user['name']}',
      );
    });
  }

  void removeUser(Map<String, String> user) {
    setState(() {
      users.remove(user);
      activity.insert(0, 'Removed ${user['name']}');
    });
  }

  void deleteTeam(Map<String, String> team) {
    setState(() {
      teams.remove(team);
      activity.insert(0, 'Deleted ${team['name']}');
    });
  }

  void updateReport(Map<String, String> report, String status) {
    setState(() {
      report['status'] = status;
      activity.insert(0, 'Marked ${report['type']} as $status');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ADMIN WORKSPACE',
              style: TextStyle(fontSize: 11, color: AppColors.primary),
            ),
            Text(
              section,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const AdminLoginPage()),
              (route) => false,
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(58),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children:
                  [
                        'Dashboard Overview',
                        'Manage Users',
                        'Manage Teams',
                        'Reports & Complaints',
                      ]
                      .map(
                        (name) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(name),
                            selected: section == name,
                            onSelected: (_) {
                              setState(() => section = name);
                              if (scrollController.hasClients) {
                                scrollController.jumpTo(0);
                              }
                            },
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),
        ),
      ),
      body: ListView(
        controller: scrollController,
        padding: const EdgeInsets.all(20),
        children: [
          if (section == 'Dashboard Overview') ...[
            const Text(
              'Dashboard Overview',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Sample preview',
              style: TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 20),
            AdminCard(
              title: 'Users',
              icon: Icons.people_outline,
              value: '${users.length}',
            ),
            AdminCard(
              title: 'Teams',
              icon: Icons.flag_outlined,
              value: '${teams.length}',
            ),
            AdminCard(
              title: 'Open reports',
              icon: Icons.report_outlined,
              value:
                  '${reports.where((report) => report['status'] == 'Open').length}',
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.card,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recent Activity',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Divider(height: 24),
                  if (activity.isEmpty)
                    const Text(
                      'No activity yet.',
                      style: TextStyle(color: AppColors.muted),
                    ),
                  for (final action in activity)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(action),
                    ),
                ],
              ),
            ),
          ] else
            AdminManagePage(
              key: ValueKey(section),
              section: section,
              users: users,
              teams: teams,
              reports: reports,
              onBlock: toggleBlock,
              onRemoveUser: removeUser,
              onDeleteTeam: deleteTeam,
              onReportStatus: updateReport,
            ),
        ],
      ),
    );
  }
}

class AdminCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;

  const AdminCard({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          Text(title, style: const TextStyle(color: AppColors.muted)),
        ],
      ),
    );
  }
}
