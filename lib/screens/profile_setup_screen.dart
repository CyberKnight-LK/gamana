import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gamana_logo.dart';
import 'main_shell_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _nameController = TextEditingController(text: 'Minidu Pasan');
  final _phoneController = TextEditingController(text: '+94 77 123 4567');
  final _homeController = TextEditingController(text: 'Kadawatha');
  String _selectedLang = 'English';

  final List<String> _languages = ['English', 'සිංහල', 'தமிழ்'];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _homeController.dispose();
    super.dispose();
  }

  void _startExploring() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => MainShellScreen(
          userName: _nameController.text.trim().isEmpty ? 'Minidu Pasan' : _nameController.text.trim(),
          homeTown: _homeController.text.trim().isEmpty ? 'Kadawatha' : _homeController.text.trim(),
          preferredLanguage: _selectedLang,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(child: GamanaLogo(scale: 1.0, showSubtitle: true)),
              const SizedBox(height: 20),
              const Text('Step 1 of 1', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: const LinearProgressIndicator(
                        value: 1.0,
                        minHeight: 8,
                        backgroundColor: AppColors.emeraldSoft,
                        valueColor: AlwaysStoppedAnimation(AppColors.emerald),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(Icons.check_circle_rounded, color: AppColors.emerald, size: 22),
                ],
              ),
              const SizedBox(height: 24),
              const Center(
                child: Column(
                  children: [
                    Text(
                      'Complete Your Profile',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.navy),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Help us personalize your daily commute.',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const _FieldLabel(icon: Icons.person_outline_rounded, label: 'Full Name'),
              const SizedBox(height: 8),
              TextField(controller: _nameController),
              const SizedBox(height: 18),
              const _FieldLabel(icon: Icons.phone_outlined, label: 'Mobile Number'),
              const SizedBox(height: 8),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(left: 14, right: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('🇱🇰', style: TextStyle(fontSize: 18)),
                        Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: AppColors.textMuted),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const _FieldLabel(icon: Icons.translate_rounded, label: 'Preferred Language'),
              const SizedBox(height: 10),
              Row(
                children: _languages.map((lang) {
                  final selected = _selectedLang == lang;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: InkWell(
                        onTap: () => setState(() => _selectedLang = lang),
                        borderRadius: BorderRadius.circular(14),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: selected ? AppColors.emerald : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: selected ? AppColors.emerald : AppColors.border,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (selected) ...[
                                const Icon(Icons.check_rounded, color: Colors.white, size: 16),
                                const SizedBox(width: 4),
                              ],
                              Text(
                                lang,
                                style: TextStyle(
                                  color: selected ? Colors.white : AppColors.navy,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),
              const _FieldLabel(icon: Icons.location_on_outlined, label: 'Home Town / Frequent Stop'),
              const SizedBox(height: 8),
              TextField(
                controller: _homeController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.location_on_outlined, color: AppColors.navy),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _startExploring,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.emerald,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Start Exploring', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_rounded, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FieldLabel({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.navy),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
      ],
    );
  }
}
