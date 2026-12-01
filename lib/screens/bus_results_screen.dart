import 'package:flutter/material.dart';
import '../models/bus_models.dart';
import '../theme/app_theme.dart';
import '../widgets/gamana_logo.dart';
import 'seat_selection_screen.dart';

class BusResultsScreen extends StatefulWidget {
  final String originLabel;
  final String destinationLabel;
  final String initialCategory;
  final String passengerName;
  final ValueChanged<BookingRecord> onBookingCreated;
  final VoidCallback onOpenLiveTab;

  const BusResultsScreen({
    super.key,
    required this.originLabel,
    required this.destinationLabel,
    required this.initialCategory,
    required this.passengerName,
    required this.onBookingCreated,
    required this.onOpenLiveTab,
  });

  @override
  State<BusResultsScreen> createState() => _BusResultsScreenState();
}

class _BusResultsScreenState extends State<BusResultsScreen> {
  final List<String> _dates = ['Today, 1 Dec', 'Tue, 2 Dec', 'Wed, 3 Dec', 'Thu, 4 Dec'];
  int _selectedDateIndex = 0;
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  List<BusTrip> get _filteredTrips {
    if (_selectedCategory == 'All') return MockData.trips;
    return MockData.trips.where((t) => t.category == _selectedCategory).toList();
  }

  Future<void> _pickCustomDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 12, 1),
      firstDate: DateTime(2026, 12, 1),
      lastDate: DateTime(2027, 6, 30),
    );
    if (picked != null && mounted) {
      final label = '${picked.day}/${picked.month}/${picked.year}';
      setState(() {
        if (!_dates.contains(label)) {
          _dates.add(label);
        }
        _selectedDateIndex = _dates.indexOf(label);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final trips = _filteredTrips;
    final categories = ['All', 'A/C', 'Semi-Luxury', 'Normal'];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
              child: Column(
                children: [
                  const Row(
                    children: [
                      CircleBackButton(),
                      Expanded(child: Center(child: GamanaLogo(scale: 0.88))),
                      SizedBox(width: 42),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 18, color: AppColors.navy),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${widget.originLabel}  →  ${widget.destinationLabel}',
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppColors.navy),
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.of(context).pop(),
                          child: const Row(
                            children: [
                              Icon(Icons.edit_outlined, size: 16, color: AppColors.emerald),
                              SizedBox(width: 4),
                              Text('Edit', style: TextStyle(color: AppColors.emerald, fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 38,
                    child: Row(
                      children: [
                        Expanded(
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _dates.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 8),
                            itemBuilder: (_, i) {
                              final active = i == _selectedDateIndex;
                              return InkWell(
                                onTap: () => setState(() => _selectedDateIndex = i),
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 14),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: active ? AppColors.navy : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: active ? AppColors.navy : AppColors.border),
                                  ),
                                  child: Text(
                                    _dates[i],
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: active ? Colors.white : AppColors.navy,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: _pickCustomDate,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Icon(Icons.calendar_today_rounded, size: 17, color: AppColors.navy),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (_, i) {
                        final cat = categories[i];
                        final active = _selectedCategory == cat;
                        return InkWell(
                          onTap: () => setState(() => _selectedCategory = cat),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: active ? AppColors.emerald : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: active ? AppColors.emerald : AppColors.border),
                            ),
                            child: Text(
                              cat,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: active ? Colors.white : AppColors.navy,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(18),
                itemCount: trips.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (_, i) {
                  final trip = trips[i];
                  return _BusTripCard(
                    trip: trip,
                    onSelect: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => SeatSelectionScreen(
                            trip: trip,
                            travelDate: _dates[_selectedDateIndex],
                            passengerName: widget.passengerName,
                            onBookingCreated: widget.onBookingCreated,
                            onOpenLiveTab: widget.onOpenLiveTab,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BusTripCard extends StatelessWidget {
  final BusTrip trip;
  final VoidCallback onSelect;
  const _BusTripCard({required this.trip, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.emeraldSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.directions_bus_filled_rounded, color: AppColors.navy, size: 34),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.amber,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        trip.badgeLabel,
                        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      trip.routeCode,
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.navy),
                    ),
                    Text(
                      '(${trip.routeTitle})',
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              Text(
                'Rs. ${trip.fareLkr}',
                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 19, color: AppColors.navy),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _TimelinePoint(
                title: 'Starts:',
                place: trip.startCity,
                time: trip.startTime,
                highlighted: false,
              ),
              Expanded(child: Container(height: 2, color: AppColors.emeraldBright)),
              _TimelinePoint(
                title: 'Est. Pickup',
                place: '(${trip.pickupHalt})',
                time: trip.pickupTime,
                highlighted: true,
              ),
              Expanded(child: Container(height: 2, color: AppColors.emeraldBright)),
              _TimelinePoint(
                title: 'Est. Drop-off',
                place: '(${trip.dropoffCity})',
                time: trip.dropoffTime,
                highlighted: false,
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.access_time_rounded, size: 16, color: AppColors.navy),
                  const SizedBox(width: 5),
                  Text(
                    trip.estTravelDuration,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                  ),
                ],
              ),
              Text(
                '${trip.seatsLeft} Seats Left',
                style: const TextStyle(color: AppColors.emerald, fontWeight: FontWeight.w700, fontSize: 13),
              ),
              Row(
                children: [
                  const Icon(Icons.star_rounded, color: AppColors.amber, size: 18),
                  const SizedBox(width: 3),
                  Text('${trip.rating}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSelect,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.emerald,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Select & Confirm', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  SizedBox(width: 6),
                  Icon(Icons.arrow_forward_rounded, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelinePoint extends StatelessWidget {
  final String title;
  final String place;
  final String time;
  final bool highlighted;

  const _TimelinePoint({
    required this.title,
    required this.place,
    required this.time,
    required this.highlighted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: highlighted ? AppColors.emerald : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: highlighted ? AppColors.emerald : AppColors.navy, width: 2),
          ),
        ),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(fontSize: 10.5, color: AppColors.textMuted)),
        Text(place, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.navy)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: highlighted ? AppColors.emeraldSoft : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            time,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: highlighted ? AppColors.emerald : AppColors.navy,
            ),
          ),
        ),
      ],
    );
  }
}
