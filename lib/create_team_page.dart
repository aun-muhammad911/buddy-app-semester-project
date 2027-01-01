import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'team_form_page.dart';
import 'join_teams_page.dart';

class CreateTeamPage extends StatelessWidget {
  final VoidCallback onBack;
  final bool isJoin;

  const CreateTeamPage({super.key, required this.onBack, this.isJoin = false});

  @override
  Widget build(BuildContext context) {
    final sports = <String, IconData>{
      'Cricket': Icons.emoji_events_outlined,
      'Football': Icons.sports_soccer_outlined,
      'Tennis': Icons.sports_tennis_outlined,
      'Badminton': Icons.sports_tennis_outlined,
      'Basketball': Icons.sports_basketball_outlined,
      'Snooker': Icons.sports_outlined,
      'Hockey': Icons.sports_hockey_outlined,
    };
    final blurbs = <String, String>{
      'Cricket': '11-a-side. Bat, ball, glory.',
      'Football': 'The beautiful game.',
      'Tennis': 'Singles or doubles.',
      'Badminton': 'Fast rallies, quick reflexes.',
      'Basketball': 'Hoops and fast breaks.',
      'Snooker': 'Cue sport precision.',
      'Hockey': 'Sticks, speed, teamwork.',
    };

    return ListView(
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.secondary, AppColors.background],
            ),
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: onBack,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Back'),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryLight],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  isJoin ? Icons.group_add_outlined : Icons.groups_outlined,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(height: 18),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: isJoin ? 'Join a ' : 'Create a '),
                    const TextSpan(
                      text: 'Team',
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ],
                ),
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isJoin
                    ? 'Pick a sport and jump into the next match near you.'
                    : 'Pick the sport you want to lead a squad in.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.muted),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'Choose your sport',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${sports.length} available',
                style: const TextStyle(color: AppColors.muted),
              ),
            ],
          ),
        ),
        for (final sport in sports.entries)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => isJoin
                        ? JoinTeamsPage(
                            sport: sport.key,
                            sportIcon: sport.value,
                          )
                        : TeamFormPage(
                            sport: sport.key,
                            sportIcon: sport.value,
                          ),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.primaryLight],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(sport.value, color: Colors.white),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            sport.key,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            blurbs[sport.key] ?? '',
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
                    Text(
                      isJoin ? 'Join' : 'Create',
                      style: const TextStyle(color: AppColors.primary),
                    ),
                    const Icon(
                      Icons.arrow_forward,
                      size: 18,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        const SizedBox(height: 20),
      ],
    );
  }
}
