import 'package:material_ui/material_ui.dart';

import '../../../app/theme.dart';

/// 赤ちょうちん。タイトルなどの飾りに使う。
class Lantern extends StatelessWidget {
  const Lantern({super.key, required this.text, this.width = 170});

  final String text;
  final double width;

  @override
  Widget build(BuildContext context) {
    Widget cap() => Container(
          width: width * 0.62,
          height: 14,
          decoration: BoxDecoration(
            color: const Color(0xFF111111),
            borderRadius: BorderRadius.circular(3),
          ),
        );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 3, height: 28, color: AppColors.gold),
        cap(),
        Container(
          width: width,
          padding: const EdgeInsets.symmetric(vertical: 26),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width / 2.4),
            gradient: const RadialGradient(
              colors: [Color(0xFFE53935), AppColors.lantern, AppColors.lanternDark],
              stops: [0.0, 0.6, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.lantern.withValues(alpha: 0.55),
                blurRadius: 36,
                spreadRadius: 4,
              ),
            ],
          ),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.cream,
                fontSize: 34,
                fontWeight: FontWeight.w900,
                letterSpacing: 4,
              ),
            ),
          ),
        ),
        cap(),
      ],
    );
  }
}
