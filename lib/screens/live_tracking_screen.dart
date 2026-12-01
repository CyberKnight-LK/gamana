import 'dart:async';
import 'package:flutter/material.dart';
import '../models/bus_models.dart';
import '../theme/app_theme.dart';
import '../widgets/gamana_logo.dart';

class LiveTrackingScreen extends StatefulWidget {
  final BookingRecord activeBooking;
  final VoidCallback onOpenTicketTab;

  const LiveTrackingScreen({
    super.key,
    required this.activeBooking,
    required this.onOpenTicketTab,
  });

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  double _busProgress = 0.42;
  int _etaMins = 6;
  bool _dropoffAlarmOn = false;
  Timer? _simTimer;

  @override
  void initState() {
    super.initState();
    _simTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      setState(() {
        _busProgress += 0.04;
        if (_busProgress > 0.85) _busProgress = 0.25;
        _etaMins = ((0.9 - _busProgress) * 14).clamp(1, 12).round();
      });
    });
  }

  @override
  void dispose() {
    _simTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final trip = widget.activeBooking.trip;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 8),
              child: Column(
                children: [
                  const Row(
                    children: [
                      SizedBox(width: 42),
                      Expanded(child: Center(child: GamanaLogo(scale: 0.88))),
                      SizedBox(width: 42),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.navy,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: AppColors.emeraldBright,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'Bus ${trip.busNumber} • Arriving at ${trip.pickupHalt} in $_etaMins mins',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final busX = constraints.maxWidth * (0.22 + _busProgress * 0.52);
                  final busY = constraints.maxHeight * (0.72 - _busProgress * 0.45);
                  return Stack(
                    children: [
                      Positioned.fill(child: CustomPaint(painter: _LiveRouteMapPainter())),
                      Positioned(
                        left: constraints.maxWidth * 0.16,
                        top: constraints.maxHeight * 0.68,
                        child: _MapPinLabel(
                          label: '${trip.pickupHalt}\nYour Pickup Halt',
                          color: AppColors.emerald,
                        ),
                      ),
                      Positioned(
                        right: 20,
                        top: 24,
                        child: _MapPinLabel(
                          label: trip.dropoffCity,
                          color: const Color(0xFFEF4444),
                        ),
                      ),
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 900),
                        curve: Curves.easeInOut,
                        left: busX - 24,
                        top: busY - 46,
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.emerald, width: 1.4),
                                boxShadow: [
                                  BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8),
                                ],
                              ),
                              child: Text(
                                '${trip.busNumber} • $_etaMins min',
                                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11.5, color: AppColors.emerald),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const CircleAvatar(
                              radius: 18,
                              backgroundColor: AppColors.navy,
                              child: Icon(Icons.directions_bus_rounded, color: Colors.white, size: 20),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 14, offset: Offset(0, -4))],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      _StepperNode(label: 'Departed\n${trip.startCity}', time: '(${trip.startTime})', done: true, active: false),
                      Expanded(child: Container(height: 3, color: AppColors.emerald)),
                      _StepperNode(label: 'Approaching\n${trip.pickupHalt}', time: '(${trip.pickupTime})', done: false, active: true),
                      Expanded(child: Container(height: 3, color: AppColors.border)),
                      _StepperNode(label: trip.dropoffCity, time: '(${trip.dropoffTime})', done: false, active: false),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _LiveActionTile(
                          icon: Icons.qr_code_2_rounded,
                          label: 'View\nQR Ticket',
                          active: false,
                          onTap: widget.onOpenTicketTab,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _LiveActionTile(
                          icon: _dropoffAlarmOn ? Icons.notifications_active_rounded : Icons.notifications_none_rounded,
                          label: _dropoffAlarmOn ? 'Alarm\nActive' : 'Drop-off\nAlarm',
                          active: _dropoffAlarmOn,
                          onTap: () {
                            setState(() => _dropoffAlarmOn = !_dropoffAlarmOn);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  _dropoffAlarmOn
                                      ? 'Wake-up alarm set 2km before ${trip.dropoffCity}!'
                                      : 'Drop-off alarm turned off.',
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _LiveActionTile(
                          icon: Icons.call_outlined,
                          label: 'Call\nConductor',
                          active: false,
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Calling Conductor (+94 77 999 4582)...')),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _LiveActionTile(
                          icon: Icons.share_outlined,
                          label: 'Share\nLive Trip',
                          active: false,
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Live tracking link copied for family!')),
                            );
                          },
                        ),
                      ),
                    ],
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

class _MapPinLabel extends StatelessWidget {
  final String label;
  final Color color;
  const _MapPinLabel({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.location_on_rounded, color: color, size: 30),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8)],
          ),
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11.5, color: AppColors.navy)),
        ),
      ],
    );
  }
}

class _StepperNode extends StatelessWidget {
  final String label;
  final String time;
  final bool done;
  final bool active;

  const _StepperNode({required this.label, required this.time, required this.done, required this.active});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: done || active ? AppColors.emerald : AppColors.border,
          child: Icon(
            done
                ? Icons.check_rounded
                : active
                    ? Icons.directions_bus_rounded
                    : Icons.circle,
            color: Colors.white,
            size: 15,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.navy),
        ),
        Text(time, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
      ],
    );
  }
}

class _LiveActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _LiveActionTile({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: active ? AppColors.emeraldSoft : AppColors.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: active ? AppColors.emerald : AppColors.border),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.emerald, size: 22),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.navy),
            ),
          ],
        ),
      ),
    );
  }
}

class _LiveRouteMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFFEBF5EF));

    final routeLine = Paint()
      ..color = AppColors.emerald
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.78)
      ..cubicTo(
        size.width * 0.42,
        size.height * 0.62,
        size.width * 0.56,
        size.height * 0.42,
        size.width * 0.82,
        size.height * 0.16,
      );

    canvas.drawPath(path, routeLine);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
