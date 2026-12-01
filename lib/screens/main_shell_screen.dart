import 'package:flutter/material.dart';
import '../models/bus_models.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'live_tracking_screen.dart';
import 'tickets_tab_screen.dart';
import 'profile_tab_screen.dart';

class MainShellScreen extends StatefulWidget {
  final String userName;
  final String homeTown;
  final String preferredLanguage;

  const MainShellScreen({
    super.key,
    required this.userName,
    required this.homeTown,
    required this.preferredLanguage,
  });

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;
  final List<BookingRecord> _bookings = [
    BookingRecord(
      bookingId: 'GMN-2026-8841',
      trip: MockData.trips.first,
      travelDate: '01 Dec 2026',
      seats: const ['C1', 'C2'],
      bookingFeeLkr: 50,
      totalPaidLkr: 2350,
      paymentMethod: 'Visa / MasterCard (PayHere)',
      passengerName: 'Minidu Pasan',
    ),
  ];

  void _addBooking(BookingRecord record) {
    setState(() {
      _bookings.insert(0, record);
    });
  }

  void _switchToTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        userName: widget.userName,
        homeTown: widget.homeTown,
        onBookingCreated: _addBooking,
        onOpenLiveTab: () => _switchToTab(1),
      ),
      LiveTrackingScreen(
        activeBooking: _bookings.first,
        onOpenTicketTab: () => _switchToTab(2),
      ),
      TicketsTabScreen(
        bookings: _bookings,
        onTrackLive: () => _switchToTab(1),
      ),
      ProfileTabScreen(
        userName: widget.userName,
        homeTown: widget.homeTown,
        preferredLanguage: widget.preferredLanguage,
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: const Border(top: BorderSide(color: AppColors.border)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  active: _currentIndex == 0,
                  onTap: () => _switchToTab(0),
                ),
                _NavItem(
                  icon: Icons.sensors_rounded,
                  label: 'Live',
                  active: _currentIndex == 1,
                  showLiveDot: true,
                  onTap: () => _switchToTab(1),
                ),
                _NavItem(
                  icon: Icons.confirmation_number_outlined,
                  label: 'Tickets',
                  active: _currentIndex == 2,
                  onTap: () => _switchToTab(2),
                ),
                _NavItem(
                  icon: Icons.person_outline_rounded,
                  label: 'Profile',
                  active: _currentIndex == 3,
                  onTap: () => _switchToTab(3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final bool showLiveDot;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    this.showLiveDot = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.emeraldSoft : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, color: active ? AppColors.emerald : AppColors.navy, size: 24),
                if (showLiveDot)
                  Positioned(
                    right: -4,
                    top: -2,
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
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? AppColors.emerald : AppColors.navy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
