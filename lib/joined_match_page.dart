import 'package:flutter/material.dart';

import 'app_colors.dart';

class JoinedMatchPage extends StatelessWidget {
  final Map<String, String> team;

  const JoinedMatchPage({super.key, required this.team});

  Widget matchInfo(IconData icon, String label, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 12, color: AppColors.muted),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.foreground,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('GameBuddy'),
      ),
      body: ListView(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.secondary, AppColors.background],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SAMPLE ${team['sport']!.toUpperCase()} MATCH',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  team['name']!,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  team['description']!,
                  style: const TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                matchInfo(
                  Icons.location_on_outlined,
                  'Venue',
                  '${team['venue']}, ${team['area']}',
                ),
                matchInfo(Icons.calendar_today_outlined, 'Date', team['date']!),
                matchInfo(Icons.access_time, 'Start', team['time']!),
                matchInfo(
                  Icons.groups_outlined,
                  'Slots',
                  '${team['roster']} occupied',
                ),
                const SizedBox(height: 12),
                const Text(
                  'Team Members',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 12),
                matchInfo(Icons.person_outline, 'Captain', team['captain']!),
                matchInfo(Icons.person_outline, 'Player', team['player']!),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
