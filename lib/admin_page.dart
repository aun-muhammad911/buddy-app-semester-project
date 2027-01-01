import 'package:flutter/material.dart';
import 'admin_login_page.dart';
import 'app_colors.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ADMIN WORKSPACE',
              style: TextStyle(fontSize: 11, color: AppColors.primary),
            ),
            Text(
              'Dashboard Overview',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text(
            'Dashboard Overview',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 6),
          Text(
            'GameBuddy admin panel',
            style: TextStyle(color: AppColors.muted),
          ),
          SizedBox(height: 20),
          AdminCard(title: 'Users', icon: Icons.people_outline),
          AdminCard(title: 'Teams', icon: Icons.flag_outlined),
          AdminCard(title: 'Open reports', icon: Icons.report_outlined),
          AdminCard(title: 'Rate limit buckets', icon: Icons.shield_outlined),
          SizedBox(height: 16),
          Text(
            'Community Health',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Active users   —     Blocked users   —',
            style: TextStyle(color: AppColors.muted),
          ),
          SizedBox(height: 24),
          Text(
            'Match Pipeline',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Open teams   —     Full teams   —',
            style: TextStyle(color: AppColors.muted),
          ),
          SizedBox(height: 24),
          Text(
            'Revenue & Founders',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Pending payments   —     City founders   —',
            style: TextStyle(color: AppColors.muted),
          ),
          SizedBox(height: 24),
          Text(
            'No dashboard data yet.',
            style: TextStyle(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

class AdminCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const AdminCard({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const Text('—', style: TextStyle(color: AppColors.muted)),
        ],
      ),
    );
  }
}
