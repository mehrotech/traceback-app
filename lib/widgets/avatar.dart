import 'package:flutter/material.dart';
import '../theme/colors.dart';

class AvatarWidget extends StatelessWidget {
  final int gradIndex;
  final String initials;
  final double size;
  const AvatarWidget({super.key, required this.gradIndex, required this.initials, this.size = 44});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.gradientColors(gradIndex);
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(initials, style: TextStyle(
          color: Colors.white, fontWeight: FontWeight.w600,
          fontSize: (size * 0.36).roundToDouble(),
        )),
      ),
    );
  }
}
