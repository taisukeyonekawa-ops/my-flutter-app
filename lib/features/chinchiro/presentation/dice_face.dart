import 'package:material_ui/material_ui.dart';

import '../../../app/theme.dart';

/// サイコロ1個分の見た目（1〜6の目）。
class DiceFace extends StatelessWidget {
  const DiceFace({super.key, required this.value, this.size = 110});

  final int value;
  final double size;

  static const _pips = <int, List<int>>{
    1: [4],
    2: [0, 8],
    3: [0, 4, 8],
    4: [0, 2, 6, 8],
    5: [0, 2, 4, 6, 8],
    6: [0, 2, 3, 5, 6, 8],
  };

  @override
  Widget build(BuildContext context) {
    final on = _pips[value]!;
    final pipSize = size * 0.19;
    return Semantics(
      label: 'サイコロ $value',
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(size * 0.12),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(size * 0.18),
          boxShadow: const [
            BoxShadow(color: Colors.black54, blurRadius: 10, offset: Offset(0, 5)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var r = 0; r < 3; r++)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (var c = 0; c < 3; c++)
                    SizedBox(
                      width: pipSize,
                      height: pipSize,
                      child: on.contains(r * 3 + c)
                          ? DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                // 1の目は赤（日本のサイコロ風）
                                color: value == 1
                                    ? AppColors.lantern
                                    : const Color(0xFF222222),
                              ),
                            )
                          : null,
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
