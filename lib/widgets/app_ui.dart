import 'package:flutter/material.dart';
import 'package:sakina/constants/colors.dart';

const Color kGold = Color(0xFFE6B84C);
const LinearGradient kEmerald = LinearGradient(
  colors: [Color(0xFF1F6152), Color(0xFF0F2F28)],
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
);

class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool highlight;
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: AppColors.isDark ? 0.28 : 0.06,
            ),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: highlight
            ? Color.alphaBlend(
                AppColors.accent.withValues(alpha: 0.14),
                AppColors.cardBackground,
              )
            : AppColors.cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(
            color: highlight ? AppColors.accent : AppColors.border,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: const EdgeInsets.all(16), child: child),
        ),
      ),
    );
  }
}

class CrescentBadge extends StatelessWidget {
  final Widget child;
  const CrescentBadge({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: CrescentPainter(AppColors.accent),
      child: SizedBox.square(
        dimension: 48,
        child: Center(
          child: DefaultTextStyle.merge(
            style: TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class CrescentPainter extends CustomPainter {
  final Color color;
  const CrescentPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final outer = Path()
      ..addOval(Rect.fromCircle(center: Offset(r, r), radius: r));
    final inner = Path()
      ..addOval(
        Rect.fromCircle(center: Offset(r * 1.22, r * 0.86), radius: r * 0.82),
      );
    canvas.drawPath(
      Path.combine(PathOperation.difference, outer, inner),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(CrescentPainter old) => old.color != color;
}

class HadithCard extends StatelessWidget {
  final String title;
  final String body;
  final String? footer;
  const HadithCard({
    super.key,
    required this.title,
    required this.body,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            body,
            textAlign: TextAlign.justify,
            style: TextStyle(
              fontSize: 18,
              height: 1.8,
              color: AppColors.textPrimary,
            ),
          ),
          if (footer != null) ...[
            const SizedBox(height: 10),
            Text(
              footer!,
              textAlign: TextAlign.end,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ],
      ),
    );
  }
}
