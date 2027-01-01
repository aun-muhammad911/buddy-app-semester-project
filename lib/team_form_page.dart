import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'app_colors.dart';
import 'lahore_areas.dart';
import 'requests_page.dart';

class TeamFormPage extends StatefulWidget {
  final String sport;
  final IconData sportIcon;

  const TeamFormPage({super.key, required this.sport, required this.sportIcon});

  @override
  State<TeamFormPage> createState() => _TeamFormPageState();
}

class _TeamFormPageState extends State<TeamFormPage> {
  final teamNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final venueController = TextEditingController();
  final playersController = TextEditingController();
  final contactNameController = TextEditingController();
  final phoneController = TextEditingController();

  String playStyle = 'Casual';
  String area = '';
  String matchSize = '2 Player Match';
  String skillLevel = 'Intermediate';
  String ageGroup = 'Open to All';
  String gender = 'Any';
  String equipment = 'Have Equipments';
  DateTime? matchDate;
  TimeOfDay startTime = const TimeOfDay(hour: 9, minute: 0);
  Position? groundLocation;
  String locationMessage =
      'Stand at the ground or venue and allow location access.';

  bool get hasMatchSize =>
      ['Tennis', 'Badminton', 'Snooker'].contains(widget.sport);
  int get maxPlayers =>
      hasMatchSize ? (matchSize == '4 Player Match' ? 3 : 1) : 10;

  @override
  void initState() {
    super.initState();
    playersController.text = hasMatchSize ? '1' : '10';
  }

  @override
  void dispose() {
    teamNameController.dispose();
    descriptionController.dispose();
    venueController.dispose();
    playersController.dispose();
    contactNameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void resetForm() {
    setState(() {
      teamNameController.clear();
      descriptionController.clear();
      venueController.clear();
      playersController.text = hasMatchSize ? '1' : '10';
      contactNameController.clear();
      phoneController.clear();
      playStyle = 'Casual';
      area = '';
      matchSize = '2 Player Match';
      skillLevel = 'Intermediate';
      ageGroup = 'Open to All';
      gender = 'Any';
      equipment = 'Have Equipments';
      matchDate = null;
      startTime = const TimeOfDay(hour: 9, minute: 0);
      groundLocation = null;
      locationMessage =
          'Stand at the ground or venue and allow location access.';
    });
  }

  Future<void> chooseDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: matchDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (date != null) setState(() => matchDate = date);
  }

  Future<void> chooseTime() async {
    final time = await showTimePicker(context: context, initialTime: startTime);
    if (time != null) setState(() => startTime = time);
  }

  Future<void> detectLocation() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        showMessage('Please turn on location services.');
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        showMessage('Please allow location access to pin the ground.');
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 12),
        ),
      );
      if (!mounted) return;

      LahoreArea? nearest;
      double nearestDistance = double.infinity;
      for (final item in lahoreAreas) {
        final distance = Geolocator.distanceBetween(
          position.latitude,
          position.longitude,
          item.latitude,
          item.longitude,
        );
        if (distance < nearestDistance) {
          nearest = item;
          nearestDistance = distance;
        }
      }

      setState(() {
        groundLocation = position;
        if (area.isEmpty && nearest != null) {
          area = nearest.name;
        }
        locationMessage = 'Ground pinned near ${nearest?.name ?? 'Lahore'}';
      });
    } catch (_) {
      if (mounted) {
        showMessage('Could not get your location. Please try again.');
      }
    }
  }

  void submitForm() {
    final teamName = teamNameController.text.trim();
    final venue = venueController.text.trim();
    final players = int.tryParse(playersController.text);
    final contactName = contactNameController.text.trim();
    final phone = phoneController.text.trim();
    final phonePattern = RegExp(r'^[0-9+\-\s()]{7,20}$');

    if (teamName.length < 2 || teamName.length > 60) {
      showMessage('Team name must be 2 to 60 characters.');
    } else if (area.isEmpty) {
      showMessage('Choose a Lahore area.');
    } else if (venue.length < 2) {
      showMessage('Enter the home venue.');
    } else if (groundLocation == null) {
      showMessage('Add the playing ground location.');
    } else if (players == null || players < 1 || players > maxPlayers) {
      showMessage('Players needed must be between 1 and $maxPlayers.');
    } else if (matchDate == null) {
      showMessage('Pick a match date.');
    } else if (contactName.length < 2) {
      showMessage('Enter the contact name.');
    } else if (!phonePattern.hasMatch(phone)) {
      showMessage('Enter a valid phone number.');
    } else {
      showMessage('Team details are complete, but they are not saved yet.');
    }
  }

  Widget section(
    IconData icon,
    String title,
    String subtitle,
    List<Widget> fields,
  ) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryLight],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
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
          const SizedBox(height: 22),
          for (final field in fields) ...[field, const SizedBox(height: 18)],
        ],
      ),
    );
  }

  Widget inputField(
    String label,
    TextEditingController controller,
    String hint, {
    int maxLines = 1,
    int? maxLength,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 7),
        TextField(
          controller: controller,
          maxLines: maxLines,
          maxLength: maxLength,
          keyboardType: keyboardType,
          decoration: InputDecoration(hintText: hint),
        ),
      ],
    );
  }

  Widget dropdownField(
    String label,
    String value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 7),
        DropdownButtonFormField<String>(
          key: ValueKey('$label-$value'),
          initialValue: value,
          isExpanded: true,
          items: [
            for (final option in options)
              DropdownMenuItem(
                value: option,
                child: Text(option.isEmpty ? 'Choose Lahore area' : option),
              ),
          ],
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget choices(
    String label,
    List<String> options,
    String selected,
    ValueChanged<String> onPick,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in options)
              ChoiceChip(
                label: Text(option),
                selected: selected == option,
                onSelected: (_) => onPick(option),
                selectedColor: AppColors.secondary,
                side: BorderSide(
                  color: selected == option
                      ? AppColors.primary
                      : AppColors.border,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget equipmentChoices() {
    final options = ['Have Equipments', 'Need equipments'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Equipment availability *',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        for (final option in options) ...[
          InkWell(
            onTap: () => setState(() => equipment = option),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: equipment == option
                    ? AppColors.secondary
                    : AppColors.card,
                border: Border.all(
                  color: equipment == option
                      ? AppColors.primary
                      : AppColors.border,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.inventory_2_outlined,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          option,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          option == 'Have Equipments'
                              ? 'Players can join without bringing gear.'
                              : 'Players should bring or arrange gear.',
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
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateText = matchDate == null
        ? 'Pick a match date'
        : '${matchDate!.day}/${matchDate!.month}/${matchDate!.year}';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('GameBuddy'),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RequestsPage()),
            ),
            icon: const Icon(Icons.inbox_outlined),
            label: const Text('Requests'),
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(24, 30, 24, 32),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.secondary, AppColors.background],
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.primaryLight],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(widget.sportIcon, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CREATE A TEAM',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: '${widget.sport} '),
                            const TextSpan(
                              text: 'squad',
                              style: TextStyle(color: AppColors.primary),
                            ),
                          ],
                        ),
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Tell us your requirements. Players nearby can find and join your team.',
                        style: TextStyle(fontSize: 13, color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                section(
                  Icons.shield_outlined,
                  'Team identity',
                  'The basics players will see first.',
                  [
                    inputField(
                      'Team name *',
                      teamNameController,
                      'e.g. Northside Warriors',
                      maxLength: 60,
                    ),
                    dropdownField(
                      'Play style *',
                      playStyle,
                      ['Casual', 'Friendly', 'Competitive', 'Training'],
                      (value) => setState(() => playStyle = value ?? playStyle),
                    ),
                    inputField(
                      'Short description',
                      descriptionController,
                      "What's the vibe? Competitive league? Casual weekend pickups?",
                      maxLines: 3,
                      maxLength: 500,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                section(
                  Icons.location_on_outlined,
                  'Location',
                  'Where you train and play.',
                  [
                    dropdownField('City *', 'Lahore', ['Lahore'], (_) {}),
                    dropdownField('Area *', area, [
                      '',
                      ...lahoreAreas.map((item) => item.name),
                    ], (value) => setState(() => area = value ?? '')),
                    inputField(
                      'Home venue *',
                      venueController,
                      'Ground, court, or club name',
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Playing ground location *',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: detectLocation,
                          icon: const Icon(Icons.my_location),
                          label: Text(
                            groundLocation == null
                                ? 'Use current location for playing ground'
                                : 'Ground location added',
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          locationMessage,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                section(
                  Icons.groups_outlined,
                  'Squad requirements',
                  "Who you're looking for.",
                  [
                    if (hasMatchSize)
                      choices(
                        'Match size *',
                        ['2 Player Match', '4 Player Match'],
                        matchSize,
                        (value) {
                          setState(() {
                            matchSize = value;
                            final current =
                                int.tryParse(playersController.text) ?? 1;
                            if (current > maxPlayers) {
                              playersController.text = '$maxPlayers';
                            }
                          });
                        },
                      ),
                    inputField(
                      'Players needed (min 1, max $maxPlayers) *',
                      playersController,
                      'How many players?',
                      keyboardType: TextInputType.number,
                    ),
                    dropdownField(
                      'Skill level *',
                      skillLevel,
                      ['Beginner', 'Intermediate', 'Advanced', 'Pro / Open'],
                      (value) =>
                          setState(() => skillLevel = value ?? skillLevel),
                    ),
                    dropdownField(
                      'Age group *',
                      ageGroup,
                      ['Under 18', '18-25', '26-35', '36+', 'Open to All'],
                      (value) => setState(() => ageGroup = value ?? ageGroup),
                    ),
                    choices(
                      'Gender',
                      ['Any', 'Men', 'Women', 'Mixed'],
                      gender,
                      (value) => setState(() => gender = value),
                    ),
                    equipmentChoices(),
                  ],
                ),
                const SizedBox(height: 20),
                section(
                  Icons.calendar_month_outlined,
                  'Schedule',
                  'When the match takes place.',
                  [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Match date *',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: chooseDate,
                          icon: const Icon(Icons.calendar_today_outlined),
                          label: Text(dateText),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Start time *',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: chooseTime,
                          icon: const Icon(Icons.access_time),
                          label: Text(startTime.format(context)),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                section(
                  Icons.description_outlined,
                  'Contact',
                  'How interested players reach you.',
                  [
                    inputField(
                      'Contact name *',
                      contactNameController,
                      'Captain / manager',
                    ),
                    inputField(
                      'Phone *',
                      phoneController,
                      '+92 300 0000000',
                      keyboardType: TextInputType.phone,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: submitForm,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Create team'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(onPressed: resetForm, child: const Text('Reset')),
                const Text(
                  'By creating, you agree to keep player info respectful and accurate.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppColors.muted),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
