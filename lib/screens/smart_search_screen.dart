import 'package:flutter/material.dart';
import '../models/bus_models.dart';
import '../theme/app_theme.dart';
import '../widgets/gamana_logo.dart';
import 'bus_results_screen.dart';

class SmartSearchScreen extends StatefulWidget {
  final String pickupHalt;
  final String initialDestination;
  final String selectedService;
  final String selectedCategory;
  final String passengerName;
  final ValueChanged<BookingRecord> onBookingCreated;
  final VoidCallback onOpenLiveTab;

  const SmartSearchScreen({
    super.key,
    required this.pickupHalt,
    required this.initialDestination,
    required this.selectedService,
    required this.selectedCategory,
    required this.passengerName,
    required this.onBookingCreated,
    required this.onOpenLiveTab,
  });

  @override
  State<SmartSearchScreen> createState() => _SmartSearchScreenState();
}

class _SmartSearchScreenState extends State<SmartSearchScreen> {
  late TextEditingController _destController;
  String _matchedHalt = 'Goods Shed Bus Stand, Kandy';
  String _matchedDistance = '250m from Kandy City Centre';

  @override
  void initState() {
    super.initState();
    _destController = TextEditingController(text: widget.initialDestination);
    _updateAutoHalt(widget.initialDestination);
  }

  void _updateAutoHalt(String query) {
    final lower = query.toLowerCase();
    setState(() {
      if (lower.contains('galle')) {
        _matchedHalt = 'Galle Central Bus Stand';
        _matchedDistance = '180m from Galle Fort';
      } else if (lower.contains('colombo') || lower.contains('fort')) {
        _matchedHalt = 'Colombo Fort Central Bus Stand';
        _matchedDistance = '140m from Colombo Fort';
      } else if (lower.contains('peradeniya')) {
        _matchedHalt = 'Peradeniya Main Bus Halt';
        _matchedDistance = '90m from Peradeniya Junction';
      } else {
        _matchedHalt = 'Goods Shed Bus Stand, Kandy';
        _matchedDistance = '250m from ${query.isEmpty ? 'Kandy City Centre' : query}';
      }
    });
  }

  @override
  void dispose() {
    _destController.dispose();
    super.dispose();
  }

  void _findBuses() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BusResultsScreen(
          originLabel: widget.pickupHalt.replaceAll(' Bus Stand', ''),
          destinationLabel: _destController.text.contains('Galle')
              ? 'Galle'
              : _destController.text.contains('Colombo')
                  ? 'Colombo'
                  : 'Kandy',
          initialCategory: widget.selectedCategory,
          passengerName: widget.passengerName,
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  CircleBackButton(),
                  Expanded(child: Center(child: GamanaLogo(scale: 0.9))),
                  SizedBox(width: 42),
                ],
              ),
              const SizedBox(height: 18),
              const Center(
                child: Column(
                  children: [
                    Text(
                      'Smart Route & Auto-Halt Search',
                      style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: AppColors.navy),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Find the best buses and closest halt for your trip',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(color: AppColors.emerald, shape: BoxShape.circle),
                        ),
                        Container(width: 2, height: 34, color: AppColors.border),
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: AppColors.navy,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(fontSize: 14.5, color: AppColors.navy),
                              children: [
                                TextSpan(
                                  text: widget.pickupHalt,
                                  style: const TextStyle(fontWeight: FontWeight.w700),
                                ),
                                const TextSpan(
                                  text: ' (Auto-detected)',
                                  style: TextStyle(color: AppColors.textMuted),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _destController,
                            onChanged: _updateAutoHalt,
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                            decoration: InputDecoration(
                              isDense: true,
                              fillColor: Colors.white,
                              hintText: 'Enter destination place or town',
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.emeraldSoft,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.emeraldBright.withValues(alpha: 0.4)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.auto_awesome_rounded, color: AppColors.emerald, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Nearest Route Halt Auto-Selected',
                            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5, color: AppColors.navy),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$_matchedHalt\n($_matchedDistance)',
                            style: const TextStyle(fontSize: 12, color: AppColors.textMuted, height: 1.3),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Tap any suggested stop below to change halt.')),
                        );
                      },
                      child: const Text(
                        'Change Halt',
                        style: TextStyle(color: AppColors.emerald, fontWeight: FontWeight.w700, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Suggested Stops & Recent Routes',
                style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, color: AppColors.navy),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.separated(
                  itemCount: MockData.suggestedStops.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, index) {
                    final stop = MockData.suggestedStops[index];
                    return InkWell(
                      onTap: () {
                        _destController.text = stop['title']!;
                        _updateAutoHalt(stop['title']!);
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.location_on_outlined, color: AppColors.navy),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    stop['title']!,
                                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF1F5F9),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      stop['distance']!,
                                      style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _findBuses,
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
                      Text('Find Available Buses', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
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
