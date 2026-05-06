import 'package:flutter/material.dart';

class AppColors {
  static const brand = Color(0xFF00875A);
  static const brandDark = Color(0xFF006A47);
  static const brandLight = Color(0xFFE6F4EE);
  static const alert = Color(0xFFE31837);
  static const alertDark = Color(0xFFB81127);
  static const alertLight = Color(0xFFFDEAEC);
  static const ink900 = Color(0xFF0F1A2A);
  static const ink700 = Color(0xFF3A4A5E);
  static const ink500 = Color(0xFF6B7A8F);
  static const ink300 = Color(0xFFC5CDD8);
  static const bgApp = Color(0xFFF5F7FA);
  static const bgCard = Color(0xFFFFFFFF);

  static const grad1Start = Color(0xFFFFB347);
  static const grad1End = Color(0xFFFF6961);
  static const grad2Start = Color(0xFF00875A);
  static const grad2End = Color(0xFF6BCB77);
  static const grad3Start = Color(0xFF4D96FF);
  static const grad3End = Color(0xFF6BCB77);
  static const grad4Start = Color(0xFFFF6B6B);
  static const grad4End = Color(0xFFFFD93D);
  static const grad5Start = Color(0xFF845EC2);
  static const grad5End = Color(0xFFFF6F91);
  static const grad6Start = Color(0xFF2C73D2);
  static const grad6End = Color(0xFF00C9A7);
  static const grad7Start = Color(0xFFC34A36);
  static const grad7End = Color(0xFFFF8066);
  static const grad8Start = Color(0xFF4B4453);
  static const grad8End = Color(0xFFB0A8B9);
  static const grad9Start = Color(0xFFE31837);
  static const grad9End = Color(0xFFFF8066);
  static const grad10Start = Color(0xFF006A47);
  static const grad10End = Color(0xFF00C9A7);

  static List<Color> gradientColors(int index) {
    final gradients = [
      [grad1Start, grad1End],
      [grad2Start, grad2End],
      [grad3Start, grad3End],
      [grad4Start, grad4End],
      [grad5Start, grad5End],
      [grad6Start, grad6End],
      [grad7Start, grad7End],
      [grad8Start, grad8End],
      [grad9Start, grad9End],
      [grad10Start, grad10End],
    ];
    return gradients[index % gradients.length];
  }
}
