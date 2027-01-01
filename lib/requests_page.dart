import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'buddy_preview.dart';
import 'match_page.dart';
import 'sample_request_card.dart';
import 'sent_request_card.dart';

class RequestsPage extends StatefulWidget {
  const RequestsPage({super.key});

  @override
  State<RequestsPage> createState() => _RequestsPageState();
}

class _RequestsPageState extends State<RequestsPage> {
  int selectedTab = 0;

  // shortcut: these cards are previews until teams come from the backend.
  final sampleTeam = const <String, String>{
    'name': 'Lahore Weekend XI',
    'sport': 'Cricket',
    'venue': 'Liberty Ground',
    'area': 'Gulberg / Liberty',
    'date': '24/12/2026',
    'time': '09:00 AM',
    'roster': '0/5 joined',
    'occupied': '0/5',
    'setup': 'Friendly',
    'slots': '5 slots open',
    'captain': 'Sample Captain',
    'description': 'A friendly cricket match in Gulberg.',
  };
  final sampleJoinedTeam = const <String, String>{
    'name': 'DHA Football Squad',
    'sport': 'Football',
    'venue': 'DHA Sports Ground',
    'area': 'DHA / Bedian Side',
    'date': '27/12/2026',
    'time': '05:00 PM',
    'roster': '2/5',
    'occupied': '2/5',
    'captain': 'Sample Captain',
    'player': 'Sample Player',
    'description': 'A friendly football match for the weekend.',
  };
  final sampleInviteTeam = const <String, String>{
    'name': 'Gulberg Badminton Club',
    'sport': 'Badminton',
    'venue': 'Gulberg Sports Hall',
    'area': 'Gulberg / Liberty',
    'date': '29/12/2026',
    'time': '07:00 PM',
    'slots': '1 slot open',
  };
  final sampleSentTeam = const <String, String>{
    'name': 'Model Town Cricket XI',
    'sport': 'Cricket',
    'venue': 'Model Town Ground',
    'area': 'Model Town / Faisal Town',
    'date': '30/12/2026',
    'time': '10:00 AM',
    'slots': '3 slots open',
  };
  final sampleBuddy = const <String, String>{
    'name': 'Sample Buddy',
    'meta': 'Intermediate · Gulberg / Liberty',
    'skill': 'Intermediate',
    'team': 'Gulberg Weekend Cricket',
    'sport': 'Cricket',
    'venue': 'Liberty Ground',
    'area': 'Gulberg / Liberty',
    'date': '12/08/2026',
    'time': '09:00 AM',
    'roster': '5/10 joined',
    'matches': '1 match together',
  };

  final tabNames = const [
    'Manage',
    'Created',
    'Joined',
    'Invites',
    'Sent',
    'Buddies',
  ];
  final emptyTitles = const [
    'No team requests',
    'No created teams',
    'No joined teams',
    'No invites',
    'No sent requests',
    'No buddies yet',
  ];
  final emptyMessages = const [
    'Player requests for your created teams will appear here.',
    'Your upcoming created teams will appear here.',
    'Teams you join as a player will appear here.',
    'Captain invites you receive will appear here.',
    'Requests and team invites you send will appear here.',
    'Accepted teammates and captains will appear here as your GameBuddies.',
  ];
  final tabIcons = const [
    Icons.inbox_outlined,
    Icons.workspace_premium_outlined,
    Icons.emoji_events_outlined,
    Icons.person_add_outlined,
    Icons.send_outlined,
    Icons.person_outline,
  ];

  void showSampleMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'This is a sample team. This action is not available yet.',
        ),
      ),
    );
  }

  void showBuddyMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'This is a sample GameBuddy. This action is not available yet.',
        ),
      ),
    );
  }

  void showBuddyDetails() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => BuddyDetailsSheet(
        buddy: sampleBuddy,
        onUnavailable: showBuddyMessage,
      ),
    );
  }

  void showRequestMessage(String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sample request only. No player was $action.')),
    );
  }

  void showInviteMessage(String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sample invite only. No invitation was $action.')),
    );
  }

  void confirmDeclineInvite() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Decline invite?'),
        content: Text(
          'Decline Sample Captain\'s invite to join ${sampleInviteTeam['name']}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Keep invite'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              showInviteMessage('declined');
            },
            child: const Text('Decline'),
          ),
        ],
      ),
    );
  }

  void confirmCancelSent() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel request?'),
        content: Text(
          'Are you sure you want to cancel your request to join ${sampleSentTeam['name']}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Keep request'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Sample sent request only. Nothing was cancelled.',
                  ),
                ),
              );
            },
            child: const Text('Cancel request'),
          ),
        ],
      ),
    );
  }

  void confirmReject() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reject request?'),
        content: Text(
          'Are you sure you want to reject Sample Player\'s request to join ${sampleTeam['name']}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              showRequestMessage('rejected');
            },
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }

  Widget detailTile(IconData icon, String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.secondary,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 15, color: AppColors.primary),
                const SizedBox(width: 5),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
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
    );
  }

  void showCreatedDetails() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.75,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'SAMPLE CREATED TEAM',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        sampleTeam['name']!,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${sampleTeam['venue']}, ${sampleTeam['area']}',
                        style: const TextStyle(color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Close team details',
                  onPressed: () => Navigator.pop(sheetContext),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                detailTile(
                  Icons.groups_outlined,
                  'ROSTER',
                  sampleTeam['roster']!,
                ),
                const SizedBox(width: 10),
                detailTile(
                  Icons.inventory_2_outlined,
                  'SETUP',
                  sampleTeam['setup']!,
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'JOINED PLAYERS',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'No joined players yet.',
                style: TextStyle(color: AppColors.muted),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: showSampleMessage,
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('Team Chat'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: showSampleMessage,
              icon: const Icon(Icons.cancel_outlined),
              label: const Text('Cancel Team'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(sheetContext);
                openMatch(sampleTeam);
              },
              icon: const Icon(Icons.shield_outlined),
              label: const Text('Match Page'),
            ),
          ],
        ),
      ),
    );
  }

  Widget createdTeamCard() {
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
          const Text(
            'SAMPLE TEAM',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.sports_cricket,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sampleTeam['name']!,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${sampleTeam['venue']}, ${sampleTeam['area']}',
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
              const SizedBox(width: 8),
              const Text(
                'Created',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            '${sampleTeam['date']} · ${sampleTeam['time']}',
            style: const TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 5),
          Text(
            sampleTeam['roster']!,
            style: const TextStyle(color: AppColors.muted),
          ),
          const Divider(height: 26, color: AppColors.border),
          const Text(
            'No joined players yet.',
            style: TextStyle(fontSize: 12, color: AppColors.muted),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: showCreatedDetails,
                  child: const Text('Details', style: TextStyle(fontSize: 12)),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: FilledButton(
                  onPressed: showSampleMessage,
                  child: const Text(
                    'Team Chat',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: OutlinedButton(
                  onPressed: showSampleMessage,
                  child: const Text('Cancel', style: TextStyle(fontSize: 12)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void openMatch(Map<String, String> team) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MatchPage(team: team)),
    );
  }

  void openJoinedDetails() => openMatch(sampleJoinedTeam);

  Widget joinedTeamCard() {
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
          const Text(
            'SAMPLE TEAM',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: openJoinedDetails,
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.sports_soccer,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sampleJoinedTeam['name']!,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${sampleJoinedTeam['venue']}, ${sampleJoinedTeam['area']}',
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
                const SizedBox(width: 8),
                const Text(
                  'Joined',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '${sampleJoinedTeam['date']} · ${sampleJoinedTeam['time']}',
            style: const TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 5),
          Text(
            '${sampleJoinedTeam['roster']} joined',
            style: const TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 10),
          Text(
            'Captain: ${sampleJoinedTeam['captain']}',
            style: const TextStyle(color: AppColors.muted),
          ),
          const Divider(height: 26, color: AppColors.border),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(label: Text(sampleJoinedTeam['captain']!)),
              Chip(label: Text(sampleJoinedTeam['player']!)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: openJoinedDetails,
                  child: const Text('Details', style: TextStyle(fontSize: 12)),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: FilledButton(
                  onPressed: showSampleMessage,
                  child: const Text(
                    'Team Chat',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: OutlinedButton(
                  onPressed: showSampleMessage,
                  child: const Text('Leave', style: TextStyle(fontSize: 12)),
                ),
              ),
            ],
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
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.secondary, AppColors.background],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TEAM MANAGEMENT',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Manage your teams and requests.',
                  style: TextStyle(
                    color: AppColors.foreground,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisExtent: 64,
                          crossAxisSpacing: 6,
                          mainAxisSpacing: 6,
                        ),
                    itemCount: tabNames.length,
                    itemBuilder: (context, index) {
                      final active = selectedTab == index;
                      return InkWell(
                        onTap: () => setState(() => selectedTab = index),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          decoration: BoxDecoration(
                            color: active ? AppColors.card : Colors.transparent,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    tabIcons[index],
                                    size: 17,
                                    color: active
                                        ? AppColors.primary
                                        : AppColors.muted,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    '1',
                                    style: TextStyle(
                                      color: active
                                          ? AppColors.primary
                                          : AppColors.muted,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                tabNames[index],
                                style: TextStyle(
                                  color: active
                                      ? AppColors.primary
                                      : AppColors.muted,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 18),
                if (selectedTab == 0)
                  SampleRequestCard(
                    team: sampleTeam,
                    onAccept: () => showRequestMessage('approved'),
                    onDecline: confirmReject,
                  )
                else if (selectedTab == 1)
                  createdTeamCard()
                else if (selectedTab == 2)
                  joinedTeamCard()
                else if (selectedTab == 3)
                  SampleRequestCard(
                    team: sampleInviteTeam,
                    isInvite: true,
                    onAccept: () => showInviteMessage('accepted'),
                    onDecline: confirmDeclineInvite,
                  )
                else if (selectedTab == 4)
                  SentRequestCard(
                    team: sampleSentTeam,
                    onCancel: confirmCancelSent,
                  )
                else if (selectedTab == 5)
                  BuddyCard(
                    buddy: sampleBuddy,
                    onDetails: showBuddyDetails,
                    onUnavailable: showBuddyMessage,
                  )
                else
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.primary,
                                AppColors.primaryLight,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            tabIcons[selectedTab],
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          emptyTitles[selectedTab],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: AppColors.foreground,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          emptyMessages[selectedTab],
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: AppColors.muted),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
