import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GamanaLogo extends StatelessWidget {
  final double scale;
  final bool lightText;
  final bool showSubtitle;

  const GamanaLogo({
    super.key,
    this.scale = 1.0,
    this.lightText = false,
    this.showSubtitle = false,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = lightText ? Colors.white : AppColors.navy;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(6 * scale),
              decoration: BoxDecoration(
                color: lightText ? Colors.white.withValues(alpha: 0.14) : AppColors.emeraldSoft,
                borderRadius: BorderRadius.circular(12 * scale),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.directions_bus_rounded,
                    color: lightText ? Colors.white : AppColors.navy,
                    size: 24 * scale,
                  ),
                  Icon(
                    Icons.location_on_rounded,
                    color: AppColors.emeraldBright,
                    size: 18 * scale,
                  ),
                ],
              ),
            ),
            SizedBox(width: 8 * scale),
            Text(
              'Gamana',
              style: TextStyle(
                fontSize: 24 * scale,
                fontWeight: FontWeight.w800,
                fontStyle: FontStyle.italic,
                letterSpacing: -0.6,
                color: textColor,
              ),
            ),
          ],
        ),
        if (showSubtitle) ...[
          SizedBox(height: 4 * scale),
          Text(
            'Smart Bus Travel Across Sri Lanka',
            style: TextStyle(
              fontSize: 12 * scale,
              color: lightText ? Colors.white70 : AppColors.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}

class CircleBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  const CircleBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () => Navigator.of(context).maybePop(),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(Icons.arrow_back_rounded, size: 20, color: AppColors.navy),
      ),
    );
  }
}
