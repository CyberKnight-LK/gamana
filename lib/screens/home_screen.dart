import 'package:flutter/material.dart';
import '../models/bus_models.dart';
import '../theme/app_theme.dart';
import '../widgets/gamana_logo.dart';
import 'smart_search_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final String homeTown;
  final ValueChanged<BookingRecord> onBookingCreated;
  final VoidCallback onOpenLiveTab;

  const HomeScreen({
    super.key,
    required this.userName,
    required this.homeTown,
    required this.onBookingCreated,
    required this.onOpenLiveTab,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedService = 'Normal Route';
  String _selectedCategory = 'All';

  final List<Map<String, dynamic>> _categories = [
    {'label': 'All', 'icon': null},
    {'label': 'A/C', 'icon': Icons.ac_unit_rounded},
    {'label': 'Semi-Luxury', 'icon': Icons.airline_seat_recline_normal_rounded},
    {'label': 'Normal', 'icon': Icons.directions_bus_outlined},
  ];

  void _openSmartSearch({String? presetDestination}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SmartSearchScreen(
          pickupHalt: '${widget.homeTown} Bus Stand',
          initialDestination: presetDestination ?? 'Kandy City Centre',
          selectedService: _selectedService,
          selectedCategory: _selectedCategory,
          passengerName: widget.userName,
          onBookingCreated: widget.onBookingCreated,
          onOpenLiveTab: widget.onOpenLiveTab,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              child: Row(
                children: [
                  const GamanaLogo(scale: 0.85),
                  const SizedBox(width: 10),
                  Container(width: 1, height: 26, color: AppColors.border),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Smart Bus Travel\nAcross Sri Lanka',
                      style: TextStyle(fontSize: 11, color: AppColors.textMuted, height: 1.2),
                    ),
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Icon(Icons.notifications_none_rounded, color: AppColors.navy),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.emeraldBright,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 44,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: _SriLankaMapPainter()),
                  ),
                  Positioned(
                    top: 14,
                    left: 20,
                    right: 20,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: AppColors.emerald, width: 1.4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircleAvatar(
                              radius: 14,
                              backgroundColor: AppColors.emerald,
                              child: Icon(Icons.directions_bus_rounded, color: Colors.white, size: 15),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Nearest Halt: ${widget.homeTown} Bus Stand',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12.5,
                                    color: AppColors.navy,
                                  ),
                                ),
                                const Text(
                                  '• 120m walk  •  Auto-detected GPS',
                                  style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 36),
                        const Icon(Icons.location_on_rounded, color: AppColors.emerald, size: 38),
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2563EB),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF2563EB).withValues(alpha: 0.35),
                                blurRadius: 14,
                                spreadRadius: 6,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 16,
                    bottom: 18,
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.my_location_rounded, color: AppColors.emerald),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Centered on ${widget.homeTown} Bus Stand')),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 56,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
                  boxShadow: [
                    BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, -4)),
                  ],
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.border,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      InkWell(
                        onTap: () => _openSmartSearch(),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.search_rounded, color: AppColors.navy, size: 22),
                              SizedBox(width: 12),
                              Text(
                                'Where are you going?',
                                style: TextStyle(color: AppColors.textMuted, fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _QuickPlaceChip(
                              icon: Icons.work_outline_rounded,
                              label: 'Work (Colombo)',
                              onTap: () => _openSmartSearch(presetDestination: 'Colombo Fort'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _QuickPlaceChip(
                              icon: Icons.home_outlined,
                              label: 'Kandy City',
                              onTap: () => _openSmartSearch(presetDestination: 'Kandy City Centre'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Choose Your Service',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.navy),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _ServiceCard(
                              title: 'Highway Express',
                              badge: '⚡ Fastest',
                              icon: Icons.airport_shuttle_rounded,
                              selected: _selectedService == 'Highway Express',
                              onTap: () => setState(() => _selectedService = 'Highway Express'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _ServiceCard(
                              title: 'Normal Route',
                              icon: Icons.directions_bus_filled_rounded,
                              selected: _selectedService == 'Normal Route',
                              onTap: () => setState(() => _selectedService = 'Normal Route'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      if (_selectedService == 'Normal Route')
                        SizedBox(
                          height: 40,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _categories.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 8),
                            itemBuilder: (_, i) {
                              final item = _categories[i];
                              final label = item['label'] as String;
                              final icon = item['icon'] as IconData?;
                              final active = _selectedCategory == label;
                              return InkWell(
                                onTap: () => setState(() => _selectedCategory = label),
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 14),
                                  decoration: BoxDecoration(
                                    color: active ? AppColors.emerald : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: active ? AppColors.emerald : AppColors.border,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      if (icon != null) ...[
                                        Icon(icon, size: 15, color: active ? Colors.white : AppColors.navy),
                                        const SizedBox(width: 5),
                                      ],
                                      Text(
                                        label,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                          color: active ? Colors.white : AppColors.navy,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickPlaceChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QuickPlaceChip({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 17, color: AppColors.navy),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String title;
  final String? badge;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.title,
    this.badge,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? AppColors.emeraldSoft : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.emerald : AppColors.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (badge != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.amber,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      badge!,
                      style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w700),
                    ),
                  )
                else
                  const SizedBox(height: 18),
                if (selected)
                  const Icon(Icons.check_circle_rounded, color: AppColors.emerald, size: 20),
              ],
            ),
            const SizedBox(height: 10),
            Center(
              child: Icon(icon, size: 46, color: selected ? AppColors.emerald : AppColors.navy),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5, color: AppColors.navy),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.navy),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SriLankaMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFFEEF6F2);
    canvas.drawRect(Offset.zero & size, bg);

    final park = Paint()..color = const Color(0xFFD1F2DF);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.08, size.height * 0.16, 90, 60), const Radius.circular(18)),
      park,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.65, size.height * 0.55, 110, 75), const Radius.circular(22)),
      park,
    );

    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final highway = Paint()
      ..color = const Color(0xFFFCD34D)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path1 = Path()
      ..moveTo(0, size.height * 0.32)
      ..quadraticBezierTo(size.width * 0.45, size.height * 0.62, size.width, size.height * 0.14);

    final path2 = Path()
      ..moveTo(size.width * 0.25, size.height)
      ..quadraticBezierTo(size.width * 0.5, size.height * 0.5, size.width * 0.85, 0);

    canvas.drawPath(path2, road);
    canvas.drawPath(path1, road);
    canvas.drawPath(path1, highway);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
