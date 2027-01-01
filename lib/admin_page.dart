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
    const tabNames = [
      'Dashboard Overview',
      'Manage Users',
      'Manage Teams',
      'Reports & Complaints',
    ];
    const tabIcons = [
      Icons.dashboard_outlined,
      Icons.people_outline,
      Icons.flag_outlined,
      Icons.report_outlined,
    ];
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = screenWidth >= 380
        ? (screenWidth - 52) / 2
        : screenWidth - 40;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryLight],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.shield_outlined,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ADMIN WORKSPACE',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    section,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout_outlined),
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const AdminLoginPage()),
              (route) => false,
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(74),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                for (var i = 0; i < tabNames.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      showCheckmark: false,
                      selectedColor: AppColors.primary,
                      backgroundColor: AppColors.card,
                      side: const BorderSide(color: AppColors.border),
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            tabIcons[i],
                            size: 16,
                            color: section == tabNames[i]
                                ? Colors.white
                                : AppColors.muted,
                          ),
                          const SizedBox(width: 6),
                          Text(tabNames[i]),
                        ],
                      ),
                      labelStyle: TextStyle(
                        color: section == tabNames[i]
                            ? Colors.white
                            : AppColors.muted,
                        fontWeight: FontWeight.w600,
                      ),
                      selected: section == tabNames[i],
                      onSelected: (_) {
                        setState(() => section = tabNames[i]);
                        if (scrollController.hasClients) {
                          scrollController.jumpTo(0);
                        }
                      },
                    ),
                  ),
              ],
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
            Container(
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
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                SizedBox(
                  width: cardWidth,
                  child: AdminCard(
                    title: 'Users',
                    icon: Icons.people_outline,
                    value: '${users.length}',
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: AdminCard(
                    title: 'Teams',
                    icon: Icons.flag_outlined,
                    value: '${teams.length}',
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: AdminCard(
                    title: 'Open reports',
                    icon: Icons.report_outlined,
                    value:
                        '${reports.where((report) => report['status'] == 'Open').length}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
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
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.history,
                              color: AppColors.primary,
                              size: 28,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'No activity yet.',
                              style: TextStyle(color: AppColors.muted),
                            ),
                          ],
                        ),
                      ),
                    ),
                  for (final action in activity)
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.history,
                            color: AppColors.primary,
                            size: 18,
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(action)),
                        ],
                      ),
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
      height: 165,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12F84527),
            blurRadius: 20,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          Text(
            title,
            style: const TextStyle(color: AppColors.muted, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
