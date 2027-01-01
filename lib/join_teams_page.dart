import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'app_colors.dart';
import 'lahore_areas.dart';

class JoinTeamsPage extends StatefulWidget {
  final String sport;
  final IconData sportIcon;

  const JoinTeamsPage({
    super.key,
    required this.sport,
    required this.sportIcon,
  });

  @override
  State<JoinTeamsPage> createState() => _JoinTeamsPageState();
}

class _JoinTeamsPageState extends State<JoinTeamsPage> {
  String selectedArea = '';
  String search = '';
  String locationMessage = '';

  // Sample cards only show the frontend layout until teams come from the backend.
  final sampleTeams = const [
    {
      'sport': 'Cricket',
      'area': 'Gulberg / Liberty',
      'name': 'Gulberg Cricket Club',
      'style': 'Friendly',
      'description': 'Ready for the next match.',
      'venue': 'Liberty Ground',
      'players': '5',
      'date': '18/12/2026',
      'time': '09:00 AM',
      'skill': 'Intermediate',
      'equipment': 'Have Equipments',
    },
    {
      'sport': 'Football',
      'area': 'DHA / Bedian Side',
      'name': 'DHA Football Squad',
      'style': 'Casual',
      'description': 'Ready for the next match.',
      'venue': 'DHA Sports Ground',
      'players': '4',
      'date': '19/12/2026',
      'time': '05:00 PM',
      'skill': 'Beginner',
      'equipment': 'Need equipments',
    },
  ];

  Future<void> detectArea() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        setState(
          () => locationMessage =
              'Turn on location or choose your area manually.',
        );
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(
          () =>
              locationMessage = 'Allow location or choose your area manually.',
        );
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 12),
        ),
      );
      if (!mounted) return;

      var nearest = lahoreAreas.first;
      var shortestDistance = double.infinity;
      for (final area in lahoreAreas) {
        final distance = Geolocator.distanceBetween(
          position.latitude,
          position.longitude,
          area.latitude,
          area.longitude,
        );
        if (distance < shortestDistance) {
          shortestDistance = distance;
          nearest = area;
        }
      }

      setState(() {
        selectedArea = nearest.name;
        locationMessage = 'Showing requests in ${nearest.name}';
      });
    } catch (_) {
      if (mounted) {
        setState(
          () => locationMessage =
              'Could not detect your area. Choose it manually.',
        );
      }
    }
  }

  Widget info(IconData icon, String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: AppColors.muted),
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: AppColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  void showTeamDetails(Map<String, String> team) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.9,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.secondary, AppColors.background],
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          team['sport']!,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          team['name']!,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: AppColors.foreground,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${team['venue']}, ${team['area']}',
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
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  info(
                    Icons.calendar_today_outlined,
                    'MATCH DATE',
                    team['date']!,
                  ),
                  const SizedBox(height: 9),
                  info(Icons.access_time, 'START TIME', team['time']!),
                  const SizedBox(height: 9),
                  info(
                    Icons.groups_outlined,
                    'SLOTS',
                    '${team['players']} open - 0/${team['players']} joined',
                  ),
                  const SizedBox(height: 9),
                  info(
                    Icons.star_outline,
                    'LEVEL',
                    '${team['skill']} - ${team['style']}',
                  ),
                  const SizedBox(height: 9),
                  info(Icons.rule_outlined, 'RULES', 'Open match - Any'),
                  const SizedBox(height: 9),
                  info(
                    Icons.inventory_2_outlined,
                    'EQUIPMENT',
                    team['equipment']!,
                  ),
                  const SizedBox(height: 9),
                  info(Icons.person_outline, 'CAPTAIN', 'GameBuddy captain'),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'DESCRIPTION',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(team['description']!),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Joined Players',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '1 member',
                    style: TextStyle(color: AppColors.muted),
                  ),
                  const SizedBox(height: 10),
                  info(Icons.person_outline, 'CAPTAIN', 'GameBuddy captain'),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      'Ground location is not available for this request.',
                      style: TextStyle(color: AppColors.muted),
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Join requests will work when the backend is connected.',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.group_add_outlined),
                      label: const Text('Request to Join'),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget teamCard(Map<String, String> team) {
    return InkWell(
      onTap: () => showTeamDetails(team),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.card,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SAMPLE TEAM',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              team['name']!,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              team['description']!,
              style: const TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 14),
            Text(
              team['style']!,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            info(
              Icons.location_on_outlined,
              'VENUE',
              '${team['venue']}, ${team['area']}',
            ),
            const SizedBox(height: 8),
            info(Icons.groups_outlined, 'PLAYERS NEEDED', team['players']!),
            const SizedBox(height: 8),
            info(Icons.calendar_today_outlined, 'DATE', team['date']!),
            const SizedBox(height: 8),
            info(Icons.access_time, 'START', team['time']!),
            const SizedBox(height: 8),
            info(Icons.star_outline, 'SKILL', team['skill']!),
            const SizedBox(height: 8),
            info(Icons.inventory_2_outlined, 'EQUIPMENT', team['equipment']!),
            const SizedBox(height: 18),
            const Text(
              'Tap for details',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleTeams = sampleTeams.where((team) {
      if (team['sport'] != widget.sport || team['area'] != selectedArea) {
        return false;
      }
      final words =
          '${team['name']} ${team['venue']} ${team['style']} ${team['area']}'
              .toLowerCase();
      return words.contains(search.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('GameBuddy'),
      ),
      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.secondary, AppColors.background],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Join a team',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Icon(widget.sportIcon, size: 42, color: AppColors.primary),
                const SizedBox(height: 12),
                Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(text: 'Open '),
                      TextSpan(
                        text: widget.sport,
                        style: const TextStyle(color: AppColors.primary),
                      ),
                      const TextSpan(text: ' requests'),
                    ],
                  ),
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Team requests are filtered by your Lahore area. Detect your location or choose an area to see nearby matches.',
                  style: TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Available teams',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  selectedArea.isEmpty
                      ? 'Choose or detect your area to search'
                      : '${visibleTeams.length} requests in $selectedArea',
                  style: const TextStyle(color: AppColors.muted),
                ),
                const SizedBox(height: 18),
                DropdownButtonFormField<String>(
                  key: ValueKey(selectedArea),
                  initialValue: selectedArea,
                  isExpanded: true,
                  items: [
                    const DropdownMenuItem(
                      value: '',
                      child: Text('Choose your Lahore area'),
                    ),
                    for (final area in lahoreAreas)
                      DropdownMenuItem(
                        value: area.name,
                        child: Text(area.name),
                      ),
                  ],
                  onChanged: (value) =>
                      setState(() => selectedArea = value ?? ''),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: detectArea,
                  icon: const Icon(Icons.my_location),
                  label: const Text('Detect'),
                ),
                if (locationMessage.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    locationMessage,
                    style: const TextStyle(color: AppColors.muted),
                  ),
                ],
                const SizedBox(height: 16),
                TextField(
                  onChanged: (value) => setState(() => search = value),
                  decoration: const InputDecoration(
                    hintText: 'Search by team, venue, style',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 22),
                if (selectedArea.isEmpty || visibleTeams.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.search,
                          size: 48,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          'No ${widget.sport} teams found',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          selectedArea.isEmpty
                              ? 'Choose or detect your area to search for nearby teams.'
                              : 'No team requests are available in this area yet.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: AppColors.muted),
                        ),
                      ],
                    ),
                  )
                else
                  for (final team in visibleTeams) teamCard(team),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
