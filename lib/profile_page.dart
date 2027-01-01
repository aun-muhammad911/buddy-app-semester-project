import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'app_colors.dart';
import 'lahore_areas.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  final String name;
  final String email;

  const ProfilePage({super.key, required this.name, required this.email});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // shortcut: edits stay on this tab only, add storage when backend is ready.
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final bioController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  DateTime? dateOfBirth;
  String? gender;
  String? area;
  String? skill;
  String privacy = 'public';
  final selectedSports = <String>{};
  Uint8List? photo;

  final sports = const [
    'Cricket',
    'Football',
    'Padel',
    'Snooker',
    'Tennis',
    'Badminton',
    'Basketball',
    'Hockey',
  ];

  @override
  void initState() {
    super.initState();
    nameController.text = widget.name;
    emailController.text = widget.email;
    usernameController.text = widget.email.isEmpty
        ? ''
        : widget.email
              .split('@')
              .first
              .toLowerCase()
              .replaceAll(RegExp(r'[^a-z0-9_]'), '');
  }

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    bioController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> choosePhoto() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image == null) return;
      final bytes = await image.readAsBytes();
      if (mounted) setState(() => photo = bytes);
    } catch (_) {
      if (mounted) showMessage('Photo select nahi ho saki. Dobara try karein.');
    }
  }

  Future<void> chooseDate() async {
    final today = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: dateOfBirth ?? DateTime(today.year - 18),
      firstDate: DateTime(today.year - 80),
      lastDate: DateTime(today.year - 13, today.month, today.day),
    );
    if (date != null) setState(() => dateOfBirth = date);
  }

  void saveProfile() {
    final textFieldsValid = formKey.currentState!.validate();
    if (!textFieldsValid) return;
    if (photo == null) {
      showMessage('Profile picture select karein.');
      return;
    }
    if (dateOfBirth == null ||
        gender == null ||
        area == null ||
        selectedSports.isEmpty ||
        skill == null) {
      showMessage(
        'Date of birth, gender, area, sport aur skill level select karein.',
      );
      return;
    }
    showMessage('Profile preview updated. Backend ke baghair save nahi hoga.');
  }

  Widget section(String title, IconData icon, List<Widget> children) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.foreground,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }

  Widget label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.foreground,
        ),
      ),
    );
  }

  Widget field(
    String title,
    TextEditingController controller, {
    String? hint,
    int lines = 1,
    TextInputType? keyboard,
    int? maxLength,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          label(title),
          TextFormField(
            controller: controller,
            onChanged: (_) {
              if (controller == nameController ||
                  controller == usernameController) {
                setState(() {});
              }
            },
            maxLines: lines,
            maxLength: maxLength,
            keyboardType: keyboard,
            decoration: InputDecoration(hintText: hint),
            validator: validator,
          ),
        ],
      ),
    );
  }

  Widget dropdown(
    String title,
    String? value,
    List<String> options,
    void Function(String?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          label(title),
          DropdownButtonFormField<String>(
            initialValue: value,
            isExpanded: true,
            hint: Text('Select $title'),
            items: options
                .map(
                  (option) =>
                      DropdownMenuItem(value: option, child: Text(option)),
                )
                .toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget privacyOption(String value, String title, String description) {
    final selected = privacy == value;
    return InkWell(
      onTap: () => setState(() => privacy = value),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? AppColors.secondary : AppColors.card,
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? AppColors.primary : AppColors.muted,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    description,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              margin: const EdgeInsets.only(bottom: 18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.secondary, AppColors.background],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: AppColors.primary,
                        backgroundImage: photo == null
                            ? null
                            : MemoryImage(photo!),
                        child: photo == null
                            ? const Icon(
                                Icons.person,
                                size: 48,
                                color: Colors.white,
                              )
                            : null,
                      ),
                      IconButton.filled(
                        tooltip: 'Choose profile photo',
                        onPressed: choosePhoto,
                        icon: const Icon(Icons.camera_alt, size: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'YOUR PROFILE',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    nameController.text.isEmpty
                        ? 'Your name here'
                        : nameController.text,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.foreground,
                    ),
                  ),
                  if (usernameController.text.isNotEmpty)
                    Text(
                      '@${usernameController.text}',
                      style: const TextStyle(color: AppColors.muted),
                    ),
                ],
              ),
            ),
            section('About you', Icons.person_outline, [
              field(
                'Full Name',
                nameController,
                hint: 'e.g. Ali Raza',
                validator: (value) => (value?.trim().length ?? 0) < 2
                    ? 'Enter your full name.'
                    : null,
              ),
              field(
                'Username',
                usernameController,
                hint: 'ali_raza',
                validator: (value) =>
                    RegExp(r'^[a-z0-9_]+$').hasMatch(value ?? '')
                    ? null
                    : 'Use lowercase letters, numbers or underscores.',
              ),
              field(
                'Bio / About Me',
                bioController,
                hint: 'Always up for a match.',
                lines: 3,
                maxLength: 200,
                validator: (value) => (value?.trim().isEmpty ?? true)
                    ? 'Enter a short bio.'
                    : null,
              ),
              label('Date of birth'),
              OutlinedButton.icon(
                onPressed: chooseDate,
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text(
                  dateOfBirth == null
                      ? 'Select date of birth'
                      : '${dateOfBirth!.day}/${dateOfBirth!.month}/${dateOfBirth!.year}',
                ),
              ),
              const SizedBox(height: 16),
              dropdown('Gender', gender, [
                'Male',
                'Female',
                'Other',
                'Prefer not to say',
              ], (value) => setState(() => gender = value)),
            ]),
            section('Location', Icons.location_on_outlined, [
              label('City'),
              const Text(
                'Lahore',
                style: TextStyle(fontSize: 16, color: AppColors.foreground),
              ),
              const SizedBox(height: 16),
              dropdown(
                'Area',
                area,
                lahoreAreas.map((place) => place.name).toList(),
                (value) => setState(() => area = value),
              ),
            ]),
            section('Sports profile', Icons.emoji_events_outlined, [
              label('Preferred Sport'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: sports
                    .map(
                      (sport) => FilterChip(
                        label: Text(sport),
                        selected: selectedSports.contains(sport),
                        selectedColor: AppColors.secondary,
                        checkmarkColor: AppColors.primary,
                        onSelected: (selected) => setState(() {
                          if (selected) {
                            selectedSports.add(sport);
                          } else {
                            selectedSports.remove(sport);
                          }
                        }),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 18),
              dropdown('Skill Level', skill, [
                'Beginner',
                'Intermediate',
                'Advanced',
                'Pro',
              ], (value) => setState(() => skill = value)),
            ]),
            section('Privacy settings', Icons.shield_outlined, [
              privacyOption(
                'public',
                'Public Profile',
                'Anyone on GameBuddy can find you, view your stats and invite you to teams.',
              ),
              privacyOption(
                'private',
                'Private Profile',
                'Only your teammates and people you approve can see your full profile.',
              ),
            ]),
            section('Contact info', Icons.contact_mail_outlined, [
              field(
                'Phone number',
                phoneController,
                hint: '03XX-XXXXXXX',
                keyboard: TextInputType.phone,
                validator: (value) {
                  final phone = (value ?? '').replaceAll(RegExp(r'[^0-9]'), '');
                  return RegExp(r'^03[0-9]{9}$').hasMatch(phone)
                      ? null
                      : 'Enter a valid Pakistani phone number.';
                },
              ),
              field(
                'Email address',
                emailController,
                hint: 'you@example.com',
                keyboard: TextInputType.emailAddress,
                validator: (value) =>
                    value != null &&
                        RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value)
                    ? null
                    : 'Enter a valid email address.',
              ),
            ]),
            FilledButton.icon(
              onPressed: saveProfile,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Save profile'),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              ),
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
