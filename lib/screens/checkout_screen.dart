import 'dart:async';
import 'package:flutter/material.dart';
import '../models/bus_models.dart';
import '../theme/app_theme.dart';
import '../widgets/gamana_logo.dart';
import 'ticket_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final BusTrip trip;
  final String travelDate;
  final List<String> selectedSeats;
  final String passengerName;
  final ValueChanged<BookingRecord> onBookingCreated;
  final VoidCallback onOpenLiveTab;

  const CheckoutScreen({
    super.key,
    required this.trip,
    required this.travelDate,
    required this.selectedSeats,
    required this.passengerName,
    required this.onBookingCreated,
    required this.onOpenLiveTab,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _secondsLeft = 282; // 04:42
  Timer? _timer;
  String _selectedMethod = 'Visa / MasterCard (PayHere)';

  final List<Map<String, String>> _methods = const [
    {'title': 'Visa / MasterCard (PayHere)', 'subtitle': 'Pay securely with your card', 'tag': 'VISA / MC'},
    {'title': 'LankaQR / Bank App', 'subtitle': 'Pay using your banking app', 'tag': 'LANKAQR'},
    {'title': 'FriMi / Genie Wallet', 'subtitle': 'Pay with FriMi or Genie', 'tag': 'FriMi / Genie'},
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft > 0 && mounted) {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formattedTimer {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final baseFare = widget.selectedSeats.length * widget.trip.fareLkr;
    const bookingFee = 50;
    final totalPayable = baseFare + bookingFee;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Confirm & Pay',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.navy),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.amberSoft,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.amber),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.timer_outlined, size: 15, color: Color(0xFFB45309)),
                        const SizedBox(width: 5),
                        Text(
                          'Seats held for $_formattedTimer',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF92400E),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        color: AppColors.emeraldSoft,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.directions_bus_rounded, color: AppColors.navy, size: 38),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.trip.pickupHalt}  →  ${widget.trip.dropoffCity}',
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5, color: AppColors.navy),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${widget.travelDate} • ${widget.trip.pickupTime} → ${widget.trip.dropoffTime}',
                            style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Seats ${widget.selectedSeats.join(', ')} • ${widget.trip.badgeLabel}',
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.navy),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text('Payment Method', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              const Text(
                'Choose your preferred way to pay',
                style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
              const SizedBox(height: 12),
              ..._methods.map((m) {
                final selected = _selectedMethod == m['title'];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: () => setState(() => _selectedMethod = m['title']!),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.emeraldSoft.withValues(alpha: 0.6) : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected ? AppColors.emerald : AppColors.border,
                          width: selected ? 1.8 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            selected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                            color: selected ? AppColors.emerald : AppColors.textMuted,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(m['title']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                                Text(m['subtitle']!, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Text(
                              m['tag']!,
                              style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: AppColors.navy),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Fare Breakdown', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Bus Fare (x${widget.selectedSeats.length})', style: const TextStyle(color: AppColors.textMuted)),
                        Text('Rs. $baseFare', style: const TextStyle(fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Booking Fee', style: TextStyle(color: AppColors.textMuted)),
                        Text('Rs. $bookingFee', style: TextStyle(fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.emeraldSoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Payable', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                          Text(
                            'Rs. $totalPayable',
                            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: AppColors.navy),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final record = BookingRecord(
                      bookingId: 'GMN-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
                      trip: widget.trip,
                      travelDate: widget.travelDate,
                      seats: widget.selectedSeats,
                      bookingFeeLkr: bookingFee,
                      totalPaidLkr: totalPayable,
                      paymentMethod: _selectedMethod,
                      passengerName: widget.passengerName,
                    );
                    widget.onBookingCreated(record);
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => TicketScreen(
                          booking: record,
                          onTrackLive: () {
                            Navigator.of(context).popUntil((route) => route.isFirst);
                            widget.onOpenLiveTab();
                          },
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.emerald,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock_outline_rounded, size: 18),
                      const SizedBox(width: 8),
                      Text('Pay Rs. $totalPayable', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded, size: 18),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.verified_user_outlined, size: 16, color: AppColors.emerald),
                    SizedBox(width: 6),
                    Text('Secured by PayHere (Demo Sandbox)', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
