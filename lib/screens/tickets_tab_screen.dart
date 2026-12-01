import 'package:flutter/material.dart';
import '../models/bus_models.dart';
import '../theme/app_theme.dart';
import 'ticket_screen.dart';

class TicketsTabScreen extends StatelessWidget {
  final List<BookingRecord> bookings;
  final VoidCallback onTrackLive;

  const TicketsTabScreen({
    super.key,
    required this.bookings,
    required this.onTrackLive,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('My Tickets', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.navy)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(18),
        itemCount: bookings.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final b = bookings[i];
          return InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TicketScreen(
                    booking: b,
                    onTrackLive: () {
                      Navigator.of(context).pop();
                      onTrackLive();
                    },
                  ),
                ),
              );
            },
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.emeraldSoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.qr_code_2_rounded, color: AppColors.emerald, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${b.trip.pickupHalt} → ${b.trip.dropoffCity}',
                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppColors.navy),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${b.travelDate} • ${b.trip.pickupTime} • Seats ${b.seats.join(', ')}',
                          style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Rs. ${b.totalPaidLkr}',
                    style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.emerald),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
