import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../models/bus_models.dart';
import '../theme/app_theme.dart';
import '../widgets/gamana_logo.dart';

class TicketScreen extends StatefulWidget {
  final BookingRecord booking;
  final VoidCallback onTrackLive;

  const TicketScreen({
    super.key,
    required this.booking,
    required this.onTrackLive,
  });

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  final GlobalKey _ticketRepaintKey = GlobalKey();
  bool _exporting = false;

  Future<void> _shareAsImage() async {
    setState(() => _exporting = true);
    try {
      final boundary = _ticketRepaintKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/gamana_ticket_${widget.booking.bookingId}.png');
      await file.writeAsBytes(byteData.buffer.asUint8List());
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Gamana Bus Ticket (${widget.booking.bookingId})',
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ticket image prepared for sharing.')),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _shareAsPdf() async {
    setState(() => _exporting = true);
    try {
      final b = widget.booking;
      final doc = pw.Document();
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a5,
          build: (_) => pw.Container(
            padding: const pw.EdgeInsets.all(20),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey400),
              borderRadius: pw.BorderRadius.circular(12),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text('GAMANA BUS E-TICKET', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 6),
                pw.Text('Booking ID: ${b.bookingId}'),
                pw.Divider(),
                pw.Text('${b.trip.pickupHalt}  ->  ${b.trip.dropoffCity}', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 8),
                pw.Text('Date: ${b.travelDate}'),
                pw.Text('Pickup: ${b.trip.pickupTime}  |  Est. Drop-off: ${b.trip.dropoffTime}'),
                pw.Text('Bus No: ${b.trip.busNumber} (${b.trip.badgeLabel})'),
                pw.Text('Seats: ${b.seats.join(', ')}'),
                pw.Text('Total Paid: Rs. ${b.totalPaidLkr}'),
                pw.SizedBox(height: 18),
                pw.Center(
                  child: pw.BarcodeWidget(
                    barcode: pw.Barcode.qrCode(),
                    data: 'GAMANA|${b.bookingId}|${b.trip.busNumber}|${b.seats.join(',')}',
                    width: 140,
                    height: 140,
                  ),
                ),
                pw.SizedBox(height: 10),
                pw.Center(child: pw.Text('Show this QR code to the conductor')),
              ],
            ),
          ),
        ),
      );
      await Printing.sharePdf(
        bytes: await doc.save(),
        filename: 'gamana_ticket_${b.bookingId}.pdf',
      );
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    final qrPayload = 'GAMANA|${b.bookingId}|${b.trip.busNumber}|${b.seats.join(',')}|${b.travelDate}';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Column(
            children: [
              const Row(
                children: [
                  CircleBackButton(),
                  Expanded(child: Center(child: GamanaLogo(scale: 0.88))),
                  SizedBox(width: 42),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.emerald,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.check_rounded, color: AppColors.emerald, size: 26),
                    ),
                    SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Booking Confirmed!',
                          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800),
                        ),
                        Text(
                          'Your bus ticket is ready.',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              RepaintBoundary(
                key: _ticketRepaintKey,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.border),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 14, offset: const Offset(0, 5)),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: const BoxDecoration(
                          color: AppColors.navy,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(21)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const GamanaLogo(scale: 0.72, lightText: true),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.emerald,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${b.trip.badgeLabel.toUpperCase()} • ${b.trip.routeCode.toUpperCase()}',
                                style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      b.trip.pickupHalt.toUpperCase(),
                                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.navy),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: AppColors.emeraldSoft,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        b.trip.pickupTime,
                                        style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.emerald, fontSize: 12),
                                      ),
                                    ),
                                  ],
                                ),
                                const Icon(Icons.directions_bus_rounded, color: AppColors.emerald, size: 28),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      b.trip.dropoffCity.toUpperCase(),
                                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.navy),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF1F5F9),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        'Est. ${b.trip.dropoffTime}',
                                        style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.navy, fontSize: 12),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Row(
                              children: [
                                Expanded(child: _TicketMeta(icon: Icons.calendar_today_rounded, label: 'Date', value: b.travelDate)),
                                Expanded(child: _TicketMeta(icon: Icons.directions_bus_outlined, label: 'Bus No', value: b.trip.busNumber)),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(child: _TicketMeta(icon: Icons.event_seat_rounded, label: 'Seats', value: b.seats.join(', '))),
                                Expanded(child: _TicketMeta(icon: Icons.account_balance_wallet_outlined, label: 'Paid', value: 'Rs. ${b.totalPaidLkr}')),
                              ],
                            ),
                            const SizedBox(height: 18),
                            const Divider(color: AppColors.border, thickness: 1.2),
                            const SizedBox(height: 16),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                QrImageView(
                                  data: qrPayload,
                                  version: QrVersions.auto,
                                  size: 190,
                                  errorCorrectionLevel: QrErrorCorrectLevel.H,
                                  eyeStyle: const QrEyeStyle(
                                    eyeShape: QrEyeShape.square,
                                    color: AppColors.navy,
                                  ),
                                  dataModuleStyle: const QrDataModuleStyle(
                                    dataModuleShape: QrDataModuleShape.square,
                                    color: AppColors.navy,
                                  ),
                                ),
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColors.emerald, width: 2.2),
                                  ),
                                  child: const Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.directions_bus_rounded, size: 18, color: AppColors.navy),
                                      Text(
                                        'Gamana',
                                        style: TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w900,
                                          fontStyle: FontStyle.italic,
                                          color: AppColors.navy,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Show this QR code to the conductor',
                              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _exporting ? null : _shareAsImage,
                      icon: const Icon(Icons.image_outlined, size: 19),
                      label: const Text('Share JPG', style: TextStyle(fontWeight: FontWeight.w700)),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.navy,
                        side: const BorderSide(color: AppColors.navy, width: 1.3),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _exporting ? null : _shareAsPdf,
                      icon: const Icon(Icons.picture_as_pdf_outlined, size: 19),
                      label: const Text('Save / Share PDF', style: TextStyle(fontWeight: FontWeight.w700)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.emerald,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextButton.icon(
                onPressed: widget.onTrackLive,
                icon: const Text(
                  'Track Live Bus',
                  style: TextStyle(color: AppColors.emerald, fontWeight: FontWeight.w800, fontSize: 15),
                ),
                label: const Icon(Icons.arrow_forward_rounded, color: AppColors.emerald, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TicketMeta extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _TicketMeta({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.navy),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted)),
            Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.navy)),
          ],
        ),
      ],
    );
  }
}
