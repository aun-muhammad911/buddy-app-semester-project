import 'package:flutter/material.dart';

import 'app_colors.dart';

class SampleRequestCard extends StatelessWidget {
  final Map<String, String> team;
  final bool isInvite;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  const SampleRequestCard({
    super.key,
    required this.team,
    this.isInvite = false,
    required this.onAccept,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isInvite ? 'SAMPLE CAPTAIN INVITE' : 'SAMPLE PLAYER REQUEST',
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.secondary,
                child: Icon(Icons.person_outline, color: AppColors.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isInvite ? 'Sample Captain' : 'Sample Player',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      isInvite
                          ? 'Captain invite · Intermediate'
                          : 'Player request · Intermediate',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Pending',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(
                  isInvite ? Icons.sports_tennis : Icons.sports_cricket,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isInvite ? 'INVITED TO MATCH' : 'REQUESTED MATCH',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        team['name']!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${team['sport']} · ${team['venue']}, ${team['area']}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
          ),
          const SizedBox(height: 12),
          Text(
            '${team['date']} · ${team['time']}',
            style: const TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 5),
          Text(team['area']!, style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 5),
          Text(team['slots']!, style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: onAccept,
                  icon: const Icon(Icons.check_circle_outline, size: 18),
                  label: Text(isInvite ? 'Join match' : 'Approve'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onDecline,
                  icon: const Icon(Icons.person_remove_outlined, size: 18),
                  label: Text(isInvite ? 'Decline' : 'Reject'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
