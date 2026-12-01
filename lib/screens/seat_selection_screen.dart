import 'package:flutter/material.dart';
import '../models/bus_models.dart';
import '../theme/app_theme.dart';
import '../widgets/gamana_logo.dart';
import 'checkout_screen.dart';

class SeatSelectionScreen extends StatefulWidget {
  final BusTrip trip;
  final String travelDate;
  final String passengerName;
  final ValueChanged<BookingRecord> onBookingCreated;
  final VoidCallback onOpenLiveTab;

  const SeatSelectionScreen({
    super.key,
    required this.trip,
    required this.travelDate,
    required this.passengerName,
    required this.onBookingCreated,
    required this.onOpenLiveTab,
  });

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  final Set<String> _selectedSeats = {'C1', 'C2'};
  late String _currentDate;

  final List<List<String>> _rows = const [
    ['A1', 'A2', 'B1', 'B2'],
    ['A3', 'A4', 'B3', 'B4'],
    ['C1', 'C2', 'C3', 'C4'],
    ['D1', 'D2', 'D3', 'D4'],
    ['E1', 'E2', 'E3', 'E4'],
    ['F1', 'F2', 'F3', 'F4'],
    ['G1', 'G2', 'G3', 'G4'],
    ['H1', 'H2', 'H3', 'H4'],
  ];

  @override
  void initState() {
    super.initState();
    _currentDate = widget.travelDate;
    _selectedSeats.removeWhere((s) => widget.trip.bookedSeats.contains(s));
  }

  void _toggleSeat(String seat) {
    if (widget.trip.bookedSeats.contains(seat)) return;
    setState(() {
      if (_selectedSeats.contains(seat)) {
        _selectedSeats.remove(seat);
      } else {
        _selectedSeats.add(seat);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalFare = _selectedSeats.length * widget.trip.fareLkr;
    final sortedSeats = _selectedSeats.toList()..sort();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      CircleBackButton(),
                      Expanded(child: Center(child: GamanaLogo(scale: 0.88))),
                      SizedBox(width: 42),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Select Your Seat',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.navy),
                      ),
                      InkWell(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2026, 12, 1),
                            firstDate: DateTime(2026, 12, 1),
                            lastDate: DateTime(2027, 6, 30),
                          );
                          if (picked != null && mounted) {
                            setState(() => _currentDate = '${picked.day}/${picked.month}/${picked.year}');
                          }
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.emeraldSoft,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.calendar_month_rounded, size: 15, color: AppColors.emerald),
                              SizedBox(width: 5),
                              Text(
                                'Change Date',
                                style: TextStyle(color: AppColors.emerald, fontWeight: FontWeight.w700, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.trip.routeCode} • ${widget.trip.badgeLabel} • $_currentDate • ${widget.trip.pickupTime}',
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _LegendItem(color: Colors.white, borderColor: AppColors.navy, label: 'Available'),
                        _LegendItem(color: AppColors.emerald, borderColor: AppColors.emerald, label: 'Selected'),
                        _LegendItem(color: AppColors.seatBooked, borderColor: AppColors.seatBooked, label: 'Booked'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: AppColors.navy, width: 2.2),
                  ),
                  child: Column(
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: 28),
                          Text(
                            'Front (Driver)',
                            style: TextStyle(color: AppColors.textMuted, fontWeight: FontWeight.w600, fontSize: 12.5),
                          ),
                          Icon(Icons.donut_large_rounded, color: AppColors.navy, size: 28),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ...List.generate(_rows.length, (rowIndex) {
                        final row = _rows[rowIndex];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 18,
                                child: Text(
                                  '${rowIndex + 1}',
                                  style: const TextStyle(color: AppColors.textMuted, fontWeight: FontWeight.w600),
                                ),
                              ),
                              Expanded(child: _SeatTile(code: row[0], booked: widget.trip.bookedSeats.contains(row[0]), selected: _selectedSeats.contains(row[0]), onTap: () => _toggleSeat(row[0]))),
                              const SizedBox(width: 8),
                              Expanded(child: _SeatTile(code: row[1], booked: widget.trip.bookedSeats.contains(row[1]), selected: _selectedSeats.contains(row[1]), onTap: () => _toggleSeat(row[1]))),
                              const SizedBox(width: 26),
                              Expanded(child: _SeatTile(code: row[2], booked: widget.trip.bookedSeats.contains(row[2]), selected: _selectedSeats.contains(row[2]), onTap: () => _toggleSeat(row[2]))),
                              const SizedBox(width: 8),
                              Expanded(child: _SeatTile(code: row[3], booked: widget.trip.bookedSeats.contains(row[3]), selected: _selectedSeats.contains(row[3]), onTap: () => _toggleSeat(row[3]))),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sortedSeats.isEmpty ? 'No seats selected' : 'Seats: ${sortedSeats.join(', ')}',
                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppColors.navy),
                        ),
                        Text(
                          '(${sortedSeats.length} Passenger${sortedSeats.length == 1 ? '' : 's'})',
                          style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Total: Rs. $totalFare',
                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: AppColors.navy),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: sortedSeats.isEmpty
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => CheckoutScreen(
                                  trip: widget.trip,
                                  travelDate: _currentDate,
                                  selectedSeats: sortedSeats,
                                  passengerName: widget.passengerName,
                                  onBookingCreated: widget.onBookingCreated,
                                  onOpenLiveTab: widget.onOpenLiveTab,
                                ),
                              ),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.navy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: const Row(
                      children: [
                        Text('Confirm & Pay', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                        SizedBox(width: 6),
                        Icon(Icons.arrow_forward_rounded, size: 18),
                      ],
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
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final Color borderColor;
  final String label;
  const _LegendItem({required this.color, required this.borderColor, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: borderColor),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _SeatTile extends StatelessWidget {
  final String code;
  final bool booked;
  final bool selected;
  final VoidCallback onTap;

  const _SeatTile({
    required this.code,
    required this.booked,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = booked
        ? AppColors.seatBooked
        : selected
            ? AppColors.emerald
            : Colors.white;
    final fg = selected ? Colors.white : AppColors.navy;

    return InkWell(
      onTap: booked ? null : onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: booked
                ? AppColors.seatBooked
                : selected
                    ? AppColors.emerald
                    : AppColors.navy.withValues(alpha: 0.45),
          ),
        ),
        child: Text(
          code,
          style: TextStyle(
            color: booked ? AppColors.textMuted : fg,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
